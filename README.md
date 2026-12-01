# Casing

[![](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fshenghaiyang%2Fswift-casing%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/shenghaiyang/swift-casing)
[![](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fshenghaiyang%2Fswift-casing%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/shenghaiyang/swift-casing)
[![CI](https://github.com/shenghaiyang/swift-casing/actions/workflows/ci.yml/badge.svg)](https://github.com/shenghaiyang/swift-casing/actions/workflows/ci.yml)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)

A Swift library for converting strings between naming conventions.

## Cases

| Method | Result |
| --- | --- |
| `snakeCase()` | `snake_case` |
| `kebabCase()` | `kebab-case` |
| `lowerCamelCase()` | `lowerCamelCase` |
| `upperCamelCase()` | `UpperCamelCase` |
| `titleCase()` | `Title Case` |
| `trainCase()` | `Train-Case` |
| `shoutySnakeCase()` | `SHOUTY_SNAKE_CASE` |
| `shoutyKebabCase()` | `SHOUTY-KEBAB-CASE` |

## Usage

Add the package to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/shenghaiyang/swift-casing.git", from: "0.1.1"),
]
```

Then `import Casing` and call the methods:

```swift
import Casing

"XMLHttpRequest".snakeCase()          // "xml_http_request"
"This is Human case.".kebabCase()     // "this-is-human-case"
"MixedUP CamelCase".lowerCamelCase()  // "mixedUpCamelCase"
"XMLHttpRequest".upperCamelCase()     // "XmlHttpRequest"
"XMLHttpRequest".titleCase()          // "Xml Http Request"
"XMLHttpRequest".trainCase()          // "Xml-Http-Request"
"XMLHttpRequest".shoutySnakeCase()    // "XML_HTTP_REQUEST"
"XMLHttpRequest".shoutyKebabCase()    // "XML-HTTP-REQUEST"
```

## Requirements

Swift 6.0+ on macOS 11+, iOS 14+, tvOS 14+, watchOS 7+, Linux, and Windows.

## License

This project is licensed under the [Apache License, Version 2.0](LICENSE).

Copyright (c) 2026 shenghaiyang.
