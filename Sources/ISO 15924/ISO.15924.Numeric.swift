import ASCII
import Standard_Library_Extensions

extension ISO.`15924` {

    @frozen public struct Numeric: Equatable, Hashable {

        public let value: String

        public init(_ value: some StringProtocol) throws(Error) {
            self.value = try Self.validCodes.member(
                value,
                where: { $0.ascii.isDigit },
                else: Error.init
            )
        }
    }
}

extension ISO.`15924`.Numeric {

    internal init(unchecked value: String) {
        self.value = value
    }

    internal static let validCodes: Set<String> = {
        Set(allCases.map { $0.value })
    }()
}

extension ISO.`15924`.Numeric: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`15924`.Numeric: Codable {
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

extension ISO.`15924`.Numeric {

    public init(_ alpha4: ISO.`15924`.Alpha4) {

        guard let numeric = ISO.`15924`.alpha4ToNumeric[alpha4] else {
            preconditionFailure()
        }
        self = numeric
    }
}
