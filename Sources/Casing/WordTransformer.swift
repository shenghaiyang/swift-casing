/// Converts the words of a string to a given case.
enum WordTransformer {
    /// The case applied to each word.
    enum WordCase {
        case lowercase
        case uppercase
        case capitalized
        case lowerCamel
    }

    /// Converts `string` word by word, joining words with `separator`.
    ///
    /// Pure ASCII input is converted with a single byte-level pass that writes
    /// directly into the result's storage. Anything else falls back to a
    /// Unicode scalar pass.
    static func convert<S: StringProtocol>(
        _ string: S,
        separator: UInt8?,
        wordCase: WordCase
    ) -> String {
        let ascii = string.utf8.withContiguousStorageIfAvailable { buffer in
            convertASCII(buffer, separator: separator, wordCase: wordCase)
        }

        if let ascii, let converted = ascii {
            return converted
        }

        return convertUnicode(String(string), separator: separator, wordCase: wordCase)
    }

    // MARK: - ASCII

    /// Returns `nil` when the input contains a non-ASCII byte.
    private static func convertASCII(
        _ bytes: UnsafeBufferPointer<UInt8>,
        separator: UInt8?,
        wordCase: WordCase
    ) -> String? {
        if bytes.contains(where: { $0 >= 0x80 }) {
            return nil
        }

        // The output holds every alphanumeric byte plus at most one separator
        // per emitted word, so it never exceeds 1.5x the input length.
        let capacity = separator == nil ? bytes.count + 8 : bytes.count + bytes.count / 2 + 8

        return String(unsafeUninitializedCapacity: capacity) { buffer in
            guard let base = buffer.baseAddress else { return 0 }

            var written = 0
            var isFirstWord = true
            var isLeadingWord = true
            var startsNewWord = true
            var isFirstByteInWord = false
            var mode: UInt8 = 0
            var index = 0
            let count = bytes.count

            while index < count {
                let byte = bytes[index]

                guard isAlphanumericASCII(byte) else {
                    startsNewWord = true
                    mode = 0
                    index += 1
                    continue
                }

                if startsNewWord {
                    if !isFirstWord, let separator {
                        base[written] = separator
                        written += 1
                    }
                    isLeadingWord = isFirstWord
                    isFirstWord = false
                    isFirstByteInWord = true
                    startsNewWord = false
                    mode = 0
                }

                var next: UInt8 = 0
                var hasNextAlphanumeric = false
                if index + 1 < count {
                    next = bytes[index + 1]
                    hasNextAlphanumeric = isAlphanumericASCII(next)
                }

                let nextMode: UInt8 = if isLowercaseASCII(byte) {
                    1
                } else if isUppercaseASCII(byte) {
                    2
                } else {
                    mode
                }

                var splitsBeforeByte = false
                if hasNextAlphanumeric, mode == 2, isUppercaseASCII(byte), isLowercaseASCII(next) {
                    splitsBeforeByte = true
                    if !isFirstWord, let separator {
                        base[written] = separator
                        written += 1
                    }
                    isLeadingWord = isFirstWord
                    isFirstWord = false
                    isFirstByteInWord = true
                    mode = 0
                }

                base[written] = mapASCII(
                    byte,
                    wordCase: wordCase,
                    isFirstByteInWord: isFirstByteInWord,
                    isLeadingWord: isLeadingWord
                )
                written += 1
                isFirstByteInWord = false

                if hasNextAlphanumeric, !splitsBeforeByte {
                    if nextMode == 1, isUppercaseASCII(next) {
                        startsNewWord = true
                        mode = 0
                    } else {
                        mode = nextMode
                    }
                }

                index += 1
            }

            return written
        }
    }

    @inline(__always)
    private static func mapASCII(
        _ byte: UInt8,
        wordCase: WordCase,
        isFirstByteInWord: Bool,
        isLeadingWord: Bool
    ) -> UInt8 {
        switch wordCase {
        case .lowercase:
            return isUppercaseASCII(byte) ? byte &+ 32 : byte
        case .uppercase:
            return isLowercaseASCII(byte) ? byte &- 32 : byte
        case .capitalized:
            if isFirstByteInWord {
                return isLowercaseASCII(byte) ? byte &- 32 : byte
            }
            return isUppercaseASCII(byte) ? byte &+ 32 : byte
        case .lowerCamel:
            if isFirstByteInWord, !isLeadingWord {
                return isLowercaseASCII(byte) ? byte &- 32 : byte
            }
            return isUppercaseASCII(byte) ? byte &+ 32 : byte
        }
    }

    // MARK: - Unicode

    private static func convertUnicode(
        _ string: String,
        separator: UInt8?,
        wordCase: WordCase
    ) -> String {
        var result = ""
        result.reserveCapacity(string.utf8.count + 8)

        var isFirstWord = true
        var isLeadingWord = true

        let scalars = string.unicodeScalars
        var index = scalars.startIndex
        let end = scalars.endIndex

        func flush(_ range: Range<String.Index>) {
            let word = string[range]
            if !isFirstWord, let separator {
                result.unicodeScalars.append(Unicode.Scalar(separator))
            }
            isLeadingWord = isFirstWord
            isFirstWord = false
            result += mapWord(word, wordCase: wordCase, isLeadingWord: isLeadingWord)
        }

        while index < end {
            guard isWordScalar(scalars[index]) else {
                index = scalars.index(after: index)
                continue
            }

            let wordStart = index
            while index < end, isWordScalar(scalars[index]) {
                index = scalars.index(after: index)
            }
            let wordEnd = index

            var start = wordStart
            var mode: UInt8 = 0
            var cursor = wordStart
            while cursor < wordEnd {
                let next = scalars.index(after: cursor)

                if next < wordEnd {
                    let scalar = scalars[cursor]
                    let scalarAfterNext = scalars[next]
                    let nextMode: UInt8 = if isLowercaseScalar(scalar) {
                        1
                    } else if isUppercaseScalar(scalar) {
                        2
                    } else {
                        mode
                    }

                    if nextMode == 1, isUppercaseScalar(scalarAfterNext) {
                        flush(start..<next)
                        start = next
                        mode = 0
                    } else if mode == 2, isUppercaseScalar(scalar), isLowercaseScalar(scalarAfterNext) {
                        flush(start..<cursor)
                        start = cursor
                        mode = 0
                    } else {
                        mode = nextMode
                    }
                } else {
                    flush(start..<wordEnd)
                }

                cursor = next
            }
        }

        return result
    }

    private static func mapWord(
        _ word: Substring,
        wordCase: WordCase,
        isLeadingWord: Bool
    ) -> String {
        switch wordCase {
        case .lowercase:
            lowercasedWord(word)
        case .uppercase:
            word.uppercased()
        case .capitalized:
            capitalizedWord(word)
        case .lowerCamel:
            isLeadingWord ? lowercasedWord(word) : capitalizedWord(word)
        }
    }
}

// MARK: - Shared helpers

@inline(__always) func isUppercaseASCII(_ byte: UInt8) -> Bool {
    byte >= 65 && byte <= 90
}

@inline(__always) func isLowercaseASCII(_ byte: UInt8) -> Bool {
    byte >= 97 && byte <= 122
}

@inline(__always) func isAlphanumericASCII(_ byte: UInt8) -> Bool {
    (byte >= 48 && byte <= 57) || (byte >= 65 && byte <= 90) || (byte >= 97 && byte <= 122)
}

@inline(__always) func isUppercaseScalar(_ scalar: Unicode.Scalar) -> Bool {
    let value = scalar.value
    if value < 0x80 {
        return value >= 65 && value <= 90
    }
    return scalar.properties.isUppercase
}

@inline(__always) func isLowercaseScalar(_ scalar: Unicode.Scalar) -> Bool {
    let value = scalar.value
    if value < 0x80 {
        return value >= 97 && value <= 122
    }
    return scalar.properties.isLowercase
}

@inline(__always) func isWordScalar(_ scalar: Unicode.Scalar) -> Bool {
    let value = scalar.value
    if value < 0x80 {
        return (value >= 48 && value <= 57) || (value >= 65 && value <= 90) || (value >= 97 && value <= 122)
    }

    let properties = scalar.properties
    if properties.isAlphabetic {
        return true
    }

    switch properties.generalCategory {
    case .nonspacingMark, .decimalNumber, .letterNumber, .otherNumber:
        return true
    default:
        return false
    }
}

/// Lowercases `word`, mapping a trailing capital sigma to final sigma.
func lowercasedWord(_ word: Substring) -> String {
    var lowered = word.lowercased()
    if word.unicodeScalars.last == "Σ" {
        lowered.unicodeScalars.removeLast()
        lowered.unicodeScalars.append("ς")
    }
    return lowered
}

func capitalizedWord(_ word: Substring) -> String {
    guard let first = word.first else {
        return ""
    }
    let rest = word.dropFirst()
    return first.uppercased() + (rest.isEmpty ? "" : lowercasedWord(rest))
}
