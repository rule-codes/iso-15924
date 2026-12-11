extension ISO.`15924`.Alpha4 {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha4Code(String)
    }
}
