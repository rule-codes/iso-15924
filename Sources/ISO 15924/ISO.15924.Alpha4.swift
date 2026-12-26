import ASCII
import Standard_Library_Extensions

extension ISO.`15924` {

    @frozen public struct Alpha4: Equatable, Hashable {

        public let value: String

        public init(_ value: some StringProtocol) throws(Error) {
            self.value = try Self.validCodes.member(
                value,
                cased: { $0.lowercased().uppercased(.first) },
                where: { $0.ascii.isLetter },
                else: Error.init
            )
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
            preconditionFailure()
        }
        self = alpha4
    }
}
