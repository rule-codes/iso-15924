import ASCII
import Standard_Library_Extensions

extension ISO.`15924` {

    @frozen public struct Alpha4: Sendable, Equatable, Hashable {

        public let value: String

        public init(_ value: some StringProtocol) throws(Error) {

            guard value.allSatisfy({ $0.isASCII }) else {
                throw Alpha4.Error.invalidCharacters(String(value))
            }

            let normalized = String(value.prefix(1).uppercased() + value.dropFirst().lowercased())

            guard normalized.count == 4 else {
                throw Alpha4.Error.invalidCodeLength(normalized.count)
            }

            guard normalized.allSatisfy({ $0.ascii.isLetter }) else {
                throw Alpha4.Error.invalidCharacters(normalized)
            }

            guard Self.validCodes.contains(normalized) else {
                throw Alpha4.Error.invalidAlpha4Code(normalized)
            }

            self.value = normalized
        }
    }
}

extension ISO.`15924`.Alpha4 {

    internal init(unchecked value: String) {
        self.value = value
    }

    internal static let validCodes: Set<String> = {
        Set(allCases.map { $0.value })
    }()
}

extension ISO.`15924`.Alpha4: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`15924`.Alpha4: Codable {
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)
            try self.init(string)
        }
    }
#endif

extension ISO.`15924`.Alpha4 {

    public init(_ numeric: ISO.`15924`.Numeric) {

        guard let alpha4 = ISO.`15924`.numericToAlpha4[numeric] else {
            preconditionFailure("Every ISO 15924 numeric code has an alpha-4 code")
        }
        self = alpha4
    }
}
