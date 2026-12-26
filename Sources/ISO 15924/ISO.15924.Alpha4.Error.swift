import Standard_Library_Extensions

extension ISO.`15924`.Alpha4 {
    @frozen public enum Error: Swift::Error, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha4Code(String)
    }
}

extension ISO.`15924`.Alpha4.Error: Swift.Hashable {}

extension ISO.`15924`.Alpha4.Error {

    init(_ refusal: Set<String>.Refusal) {
        self = refusal.fold(
            count: Self.invalidCodeLength,
            characters: Self.invalidCharacters,
            absent: Self.invalidAlpha4Code
        )
    }
}
