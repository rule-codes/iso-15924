extension ISO.`15924`.Numeric {
    @frozen public enum Error: Swift::Error, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidNumericCode(String)
    }
}

extension ISO.`15924`.Numeric.Error: Swift.Hashable {}
