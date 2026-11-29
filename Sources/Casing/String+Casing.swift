public extension StringProtocol {
    /// Returns the string converted to `snake_case`.
    ///
    /// ```swift
    /// "We carry a new world here, in our hearts.".snakeCase()
    /// // "we_carry_a_new_world_here_in_our_hearts"
    /// ```
    func snakeCase() -> String {
        WordTransformer.convert(self, separator: UInt8(ascii: "_"), wordCase: .lowercase)
    }

    /// Returns the string converted to `kebab-case`.
    ///
    /// ```swift
    /// "We are going to inherit the earth.".kebabCase()
    /// // "we-are-going-to-inherit-the-earth"
    /// ```
    func kebabCase() -> String {
        WordTransformer.convert(self, separator: UInt8(ascii: "-"), wordCase: .lowercase)
    }

    /// Returns the string converted to `lowerCamelCase`.
    ///
    /// ```swift
    /// "It is we who built these palaces and cities.".lowerCamelCase()
    /// // "itIsWeWhoBuiltThesePalacesAndCities"
    /// ```
    func lowerCamelCase() -> String {
        WordTransformer.convert(self, separator: nil, wordCase: .lowerCamel)
    }

    /// Returns the string converted to `UpperCamelCase`.
    ///
    /// ```swift
    /// "We are not in the least afraid of ruins.".upperCamelCase()
    /// // "WeAreNotInTheLeastAfraidOfRuins"
    /// ```
    func upperCamelCase() -> String {
        WordTransformer.convert(self, separator: nil, wordCase: .capitalized)
    }

    /// Returns the string converted to `Title Case`.
    ///
    /// ```swift
    /// "We have always lived in slums and holes in the wall.".titleCase()
    /// // "We Have Always Lived In Slums And Holes In The Wall"
    /// ```
    func titleCase() -> String {
        WordTransformer.convert(self, separator: UInt8(ascii: " "), wordCase: .capitalized)
    }

    /// Returns the string converted to `SHOUTY_SNAKE_CASE`.
    ///
    /// ```swift
    /// "That world is growing in this minute.".shoutySnakeCase()
    /// // "THAT_WORLD_IS_GROWING_IN_THIS_MINUTE"
    /// ```
    func shoutySnakeCase() -> String {
        WordTransformer.convert(self, separator: UInt8(ascii: "_"), wordCase: .uppercase)
    }

    /// Returns the string converted to `SHOUTY-KEBAB-CASE`.
    ///
    /// ```swift
    /// "We are going to inherit the earth.".shoutyKebabCase()
    /// // "WE-ARE-GOING-TO-INHERIT-THE-EARTH"
    /// ```
    func shoutyKebabCase() -> String {
        WordTransformer.convert(self, separator: UInt8(ascii: "-"), wordCase: .uppercase)
    }

    /// Returns the string converted to `Train-Case`.
    ///
    /// ```swift
    /// "We are going to inherit the earth.".trainCase()
    /// // "We-Are-Going-To-Inherit-The-Earth"
    /// ```
    func trainCase() -> String {
        WordTransformer.convert(self, separator: UInt8(ascii: "-"), wordCase: .capitalized)
    }
}
