#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_15924
    import Testing

    extension Allocations {
        @Test
        func `Alpha4 init`() {
            let numeric = ISO.`15924`.Numeric.allCases[0]
            Self.record("ISO.`15924`.Alpha4.init(_: some StringProtocol)", expected: 0) {
                do { Benchmark.consume(try ISO.`15924`.Alpha4("latn")) } catch {}
            }
            Self.record("ISO.`15924`.Alpha4.init(_: ISO.`15924`.Numeric)", expected: 0) {
                Benchmark.consume(ISO.`15924`.Alpha4(numeric))
            }
        }

        @Test
        func `Numeric init`() {
            let alpha4 = ISO.`15924`.Alpha4.allCases[0]
            Self.record("ISO.`15924`.Numeric.init(_: some StringProtocol)", expected: 0) {
                do { Benchmark.consume(try ISO.`15924`.Numeric("215")) } catch {}
            }
            Self.record("ISO.`15924`.Numeric.init(_: ISO.`15924`.Alpha4)", expected: 0) {
                Benchmark.consume(ISO.`15924`.Numeric(alpha4))
            }
        }

        @Test
        func `Alpha4 init from decoder`() {
            let decoder = Single.Decoder(value: "Latn")
            Self.record("ISO.`15924`.Alpha4.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`15924`.Alpha4(from: decoder)) } catch {}
            }
        }

        @Test
        func `Numeric init from decoder`() {
            let decoder = Single.Decoder(value: "215")
            Self.record("ISO.`15924`.Numeric.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`15924`.Numeric(from: decoder)) } catch {}
            }
        }

        @Test
        func `Alpha4 encode`() {
            let alpha4 = ISO.`15924`.Alpha4.allCases[0]
            let encoder = Single.Encoder()
            Self.record("ISO.`15924`.Alpha4.encode(to:)", expected: 0) {
                do {
                    try alpha4.encode(to: encoder)
                    Benchmark.consume(true)
                } catch {}
            }
        }

        @Test
        func `Numeric encode`() {
            let numeric = ISO.`15924`.Numeric.allCases[0]
            let encoder = Single.Encoder()
            Self.record("ISO.`15924`.Numeric.encode(to:)", expected: 0) {
                do {
                    try numeric.encode(to: encoder)
                    Benchmark.consume(true)
                } catch {}
            }
        }
    }

    enum Single {}

    extension Single {
        enum Failure: Swift.Error { case unsupported }

        struct Decoder: Swift.Decoder, SingleValueDecodingContainer {
            let value: String
            var codingPath: [any CodingKey] { [] }
            var userInfo: [CodingUserInfoKey: Any] { [:] }

            func container<Key: CodingKey>(keyedBy type: Key.Type) throws -> KeyedDecodingContainer<Key> {
                throw Failure.unsupported
            }

            func unkeyedContainer() throws -> any UnkeyedDecodingContainer { throw Failure.unsupported }

            func singleValueContainer() throws -> any SingleValueDecodingContainer { self }

            func decodeNil() -> Bool { false }

            func decode<T: Decodable>(_ type: T.Type) throws -> T {
                guard let value = value as? T else { throw Failure.unsupported }
                return value
            }
        }

        struct Encoder: Swift.Encoder, SingleValueEncodingContainer {
            var codingPath: [any CodingKey] { [] }
            var userInfo: [CodingUserInfoKey: Any] { [:] }

            func container<Key: CodingKey>(keyedBy type: Key.Type) -> KeyedEncodingContainer<Key> {
                KeyedEncodingContainer(Keyed<Key>())
            }

            func unkeyedContainer() -> any UnkeyedEncodingContainer { Unkeyed() }

            func singleValueContainer() -> any SingleValueEncodingContainer { self }

            func encodeNil() throws {}

            func encode<T: Encodable>(_ value: T) throws { Benchmark.consume(value) }
        }

        struct Keyed<Key: CodingKey>: KeyedEncodingContainerProtocol {
            var codingPath: [any CodingKey] { [] }

            func encodeNil(forKey key: Key) throws {}

            func encode<T: Encodable>(_ value: T, forKey key: Key) throws { Benchmark.consume(value) }

            func nestedContainer<NestedKey: CodingKey>(
                keyedBy keyType: NestedKey.Type,
                forKey key: Key
            ) -> KeyedEncodingContainer<NestedKey> { KeyedEncodingContainer(Keyed<NestedKey>()) }

            func nestedUnkeyedContainer(forKey key: Key) -> any UnkeyedEncodingContainer { Unkeyed() }

            func superEncoder() -> any Swift.Encoder { Encoder() }

            func superEncoder(forKey key: Key) -> any Swift.Encoder { Encoder() }
        }

        struct Unkeyed: UnkeyedEncodingContainer {
            var codingPath: [any CodingKey] { [] }
            var count: Int { 0 }

            func encodeNil() throws {}

            func encode<T: Encodable>(_ value: T) throws { Benchmark.consume(value) }

            func nestedContainer<NestedKey: CodingKey>(keyedBy keyType: NestedKey.Type) -> KeyedEncodingContainer<NestedKey> {
                KeyedEncodingContainer(Keyed<NestedKey>())
            }

            func nestedUnkeyedContainer() -> any UnkeyedEncodingContainer { Unkeyed() }

            func superEncoder() -> any Swift.Encoder { Encoder() }
        }
    }
#endif
