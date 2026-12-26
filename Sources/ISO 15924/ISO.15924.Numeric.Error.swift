import Standard_Library_Extensions

extension ISO.`15924`.Numeric {
    @frozen public enum Error: Swift::Error, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidNumericCode(String)
    }
}

extension ISO.`15924`.Numeric.Error: Swift.Hashable {}

extension ISO.`15924`.Numeric.Error {

    init(_ refusal: Set<String>.Refusal) {
        self = refusal.fold(
            count: Self.invalidCodeLength,
            characters: Self.invalidCharacters,
            absent: Self.invalidNumericCode
        )
    }
}
