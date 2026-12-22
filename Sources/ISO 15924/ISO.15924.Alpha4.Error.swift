extension ISO.`15924`.Alpha4 {
    @frozen public enum Error: Swift::Error, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha4Code(String)
    }
}

extension ISO.`15924`.Alpha4.Error: Swift.Hashable {}
