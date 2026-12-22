import Standard_Library_Extensions

extension ISO.`15924` {

    @frozen public enum Error: Swift::Error, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha4Code(String)

        case invalidNumericCode(String)
    }
}

extension ISO.`15924`.Error: Swift.Hashable {}
