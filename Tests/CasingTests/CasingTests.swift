import Casing
import Testing

@Suite struct CasingTests {
    @Test(arguments: [
        ("CamelCase", "camel_case"),
        ("This is Human case.", "this_is_human_case"),
        ("MixedUP CamelCase, with some Spaces", "mixed_up_camel_case_with_some_spaces"),
        ("mixed_up_ snake_case with some _spaces", "mixed_up_snake_case_with_some_spaces"),
        ("kebab-case", "kebab_case"),
        ("SHOUTY_SNAKE_CASE", "shouty_snake_case"),
        ("snake_case", "snake_case"),
        ("this-contains_ ALLKinds OfWord_Boundaries", "this_contains_all_kinds_of_word_boundaries"),
        ("XΣXΣ baﬄe", "xσxς_baﬄe"),
        ("XMLHttpRequest", "xml_http_request"),
        ("FIELD_NAME11", "field_name11"),
        ("99BOTTLES", "99bottles"),
        ("FieldNamE11", "field_nam_e11"),
        ("abc123def456", "abc123def456"),
        ("abc123DEF456", "abc123_def456"),
        ("abc123Def456", "abc123_def456"),
        ("abc123DEf456", "abc123_d_ef456"),
        ("ABC123def456", "abc123def456"),
        ("ABC123DEF456", "abc123def456"),
        ("ABC123Def456", "abc123_def456"),
        ("ABC123DEf456", "abc123d_ef456"),
        ("ABC123dEEf456FOO", "abc123d_e_ef456_foo"),
        ("abcDEF", "abc_def"),
        ("ABcDE", "a_bc_de"),
        ("hello__world", "hello_world"),
        ("_leading_and_trailing_", "leading_and_trailing"),
    ])
    func snakeCase(input: String, expected: String) {
        #expect(input.snakeCase() == expected)
    }

    @Test(arguments: [
        ("CamelCase", "camel-case"),
        ("This is Human case.", "this-is-human-case"),
        ("MixedUP CamelCase, with some Spaces", "mixed-up-camel-case-with-some-spaces"),
        ("mixed_up_ snake_case with some _spaces", "mixed-up-snake-case-with-some-spaces"),
        ("kebab-case", "kebab-case"),
        ("SHOUTY_SNAKE_CASE", "shouty-snake-case"),
        ("snake_case", "snake-case"),
        ("this-contains_ ALLKinds OfWord_Boundaries", "this-contains-all-kinds-of-word-boundaries"),
        ("XΣXΣ baﬄe", "xσxς-baﬄe"),
        ("XMLHttpRequest", "xml-http-request"),
        ("لِنَذْهَبْ إِلَى السِّيْنَمَا", "لِنَذْهَبْ-إِلَى-السِّيْنَمَا"),
        ("ファイルを読み込み", "ファイルを読み込み"),
        ("祝你一天过得愉快", "祝你一天过得愉快"),
    ])
    func kebabCase(input: String, expected: String) {
        #expect(input.kebabCase() == expected)
    }

    @Test(arguments: [
        ("CamelCase", "camelCase"),
        ("This is Human case.", "thisIsHumanCase"),
        ("MixedUP CamelCase, with some Spaces", "mixedUpCamelCaseWithSomeSpaces"),
        ("mixed_up_ snake_case, with some _spaces", "mixedUpSnakeCaseWithSomeSpaces"),
        ("kebab-case", "kebabCase"),
        ("SHOUTY_SNAKE_CASE", "shoutySnakeCase"),
        ("snake_case", "snakeCase"),
        ("this-contains_ ALLKinds OfWord_Boundaries", "thisContainsAllKindsOfWordBoundaries"),
        ("XΣXΣ baﬄe", "xσxςBaﬄe"),
        ("XMLHttpRequest", "xmlHttpRequest"),
    ])
    func lowerCamelCase(input: String, expected: String) {
        #expect(input.lowerCamelCase() == expected)
    }

    @Test(arguments: [
        ("CamelCase", "CamelCase"),
        ("This is Human case.", "ThisIsHumanCase"),
        ("MixedUP_CamelCase, with some Spaces", "MixedUpCamelCaseWithSomeSpaces"),
        ("mixed_up_ snake_case, with some _spaces", "MixedUpSnakeCaseWithSomeSpaces"),
        ("kebab-case", "KebabCase"),
        ("SHOUTY_SNAKE_CASE", "ShoutySnakeCase"),
        ("snake_case", "SnakeCase"),
        ("this-contains_ ALLKinds OfWord_Boundaries", "ThisContainsAllKindsOfWordBoundaries"),
        ("XΣXΣ baﬄe", "XσxςBaﬄe"),
        ("XMLHttpRequest", "XmlHttpRequest"),
    ])
    func upperCamelCase(input: String, expected: String) {
        #expect(input.upperCamelCase() == expected)
    }

    @Test(arguments: [
        ("CamelCase", "Camel Case"),
        ("This is Human case.", "This Is Human Case"),
        ("MixedUP CamelCase, with some Spaces", "Mixed Up Camel Case With Some Spaces"),
        ("mixed_up_ snake_case, with some _spaces", "Mixed Up Snake Case With Some Spaces"),
        ("kebab-case", "Kebab Case"),
        ("SHOUTY_SNAKE_CASE", "Shouty Snake Case"),
        ("snake_case", "Snake Case"),
        ("this-contains_ ALLKinds OfWord_Boundaries", "This Contains All Kinds Of Word Boundaries"),
        ("XΣXΣ baﬄe", "Xσxς Baﬄe"),
        ("XMLHttpRequest", "Xml Http Request"),
    ])
    func titleCase(input: String, expected: String) {
        #expect(input.titleCase() == expected)
    }

    @Test(arguments: [
        ("CamelCase", "CAMEL_CASE"),
        ("This is Human case.", "THIS_IS_HUMAN_CASE"),
        ("MixedUP CamelCase, with some Spaces", "MIXED_UP_CAMEL_CASE_WITH_SOME_SPACES"),
        ("mixed_up_snake_case with some _spaces", "MIXED_UP_SNAKE_CASE_WITH_SOME_SPACES"),
        ("kebab-case", "KEBAB_CASE"),
        ("SHOUTY_SNAKE_CASE", "SHOUTY_SNAKE_CASE"),
        ("snake_case", "SNAKE_CASE"),
        ("this-contains_ ALLKinds OfWord_Boundaries", "THIS_CONTAINS_ALL_KINDS_OF_WORD_BOUNDARIES"),
        ("XΣXΣ baﬄe", "XΣXΣ_BAFFLE"),
        ("XMLHttpRequest", "XML_HTTP_REQUEST"),
    ])
    func shoutySnakeCase(input: String, expected: String) {
        #expect(input.shoutySnakeCase() == expected)
    }

    @Test(arguments: [
        ("CamelCase", "CAMEL-CASE"),
        ("This is Human case.", "THIS-IS-HUMAN-CASE"),
        ("MixedUP CamelCase, with some Spaces", "MIXED-UP-CAMEL-CASE-WITH-SOME-SPACES"),
        ("mixed_up_ snake_case with some _spaces", "MIXED-UP-SNAKE-CASE-WITH-SOME-SPACES"),
        ("kebab-case", "KEBAB-CASE"),
        ("SHOUTY_SNAKE_CASE", "SHOUTY-SNAKE-CASE"),
        ("snake_case", "SNAKE-CASE"),
        ("this-contains_ ALLKinds OfWord_Boundaries", "THIS-CONTAINS-ALL-KINDS-OF-WORD-BOUNDARIES"),
        ("XΣXΣ baﬄe", "XΣXΣ-BAFFLE"),
        ("XMLHttpRequest", "XML-HTTP-REQUEST"),
        ("SHOUTY-KEBAB-CASE", "SHOUTY-KEBAB-CASE"),
    ])
    func shoutyKebabCase(input: String, expected: String) {
        #expect(input.shoutyKebabCase() == expected)
    }

    @Test(arguments: [
        ("CamelCase", "Camel-Case"),
        ("This is Human case.", "This-Is-Human-Case"),
        ("MixedUP CamelCase, with some Spaces", "Mixed-Up-Camel-Case-With-Some-Spaces"),
        ("mixed_up_ snake_case with some _spaces", "Mixed-Up-Snake-Case-With-Some-Spaces"),
        ("kebab-case", "Kebab-Case"),
        ("SHOUTY_SNAKE_CASE", "Shouty-Snake-Case"),
        ("snake_case", "Snake-Case"),
        ("this-contains_ ALLKinds OfWord_Boundaries", "This-Contains-All-Kinds-Of-Word-Boundaries"),
        ("XΣXΣ baﬄe", "Xσxς-Baﬄe"),
        ("XMLHttpRequest", "Xml-Http-Request"),
        ("FIELD_NAME11", "Field-Name11"),
        ("99BOTTLES", "99bottles"),
        ("FieldNamE11", "Field-Nam-E11"),
        ("abc123def456", "Abc123def456"),
        ("abc123DEF456", "Abc123-Def456"),
        ("abc123Def456", "Abc123-Def456"),
        ("abc123DEf456", "Abc123-D-Ef456"),
        ("ABC123def456", "Abc123def456"),
        ("ABC123DEF456", "Abc123def456"),
        ("ABC123Def456", "Abc123-Def456"),
        ("ABC123DEf456", "Abc123d-Ef456"),
        ("ABC123dEEf456FOO", "Abc123d-E-Ef456-Foo"),
        ("abcDEF", "Abc-Def"),
        ("ABcDE", "A-Bc-De"),
    ])
    func trainCase(input: String, expected: String) {
        #expect(input.trainCase() == expected)
    }

    @Test func emptyStringsArePreserved() {
        #expect("".snakeCase() == "")
        #expect("".titleCase() == "")
        #expect("".lowerCamelCase() == "")
        #expect("".upperCamelCase() == "")
    }

    @Test func stringsOfSeparatorsOnlyBecomeEmpty() {
        #expect(" _-.,;! ".snakeCase() == "")
        #expect(" _-.,;! ".kebabCase() == "")
        #expect(" _-.,;! ".lowerCamelCase() == "")
        #expect(" _-.,;! ".upperCamelCase() == "")
        #expect(" _-.,;! ".titleCase() == "")
        #expect(" _-.,;! ".shoutySnakeCase() == "")
        #expect(" _-.,;! ".shoutyKebabCase() == "")
        #expect(" _-.,;! ".trainCase() == "")
    }

    @Test func convertsSubstrings() {
        let substring = "XMLHttpRequest"[...]
        #expect(substring.snakeCase() == "xml_http_request")
    }
}
