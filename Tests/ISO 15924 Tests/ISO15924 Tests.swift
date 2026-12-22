import Foundation
import Testing

@testable import ISO_15924

enum `ISO15924 Tests` {}

extension `ISO15924 Tests` {
    @Suite
    struct `ISO 15924 Script Codes` {
        @Suite
        struct Unit {

            @Test
            func `Alpha4: Valid 4-letter codes`() throws {
                let latin = try ISO.`15924`.Alpha4("Latn")
                #expect(latin.value == "Latn")

                let cyrillic = try ISO.`15924`.Alpha4("CYRL")
                #expect(cyrillic.value == "Cyrl")

                let arabic = try ISO.`15924`.Alpha4("arab")
                #expect(arabic.value == "Arab")
            }

            @Test
            func `Alpha4: Common static constants`() {
                #expect(ISO.`15924`.Alpha4.Latn.value == "Latn")
                #expect(ISO.`15924`.Alpha4.Cyrl.value == "Cyrl")
                #expect(ISO.`15924`.Alpha4.Arab.value == "Arab")
                #expect(ISO.`15924`.Alpha4.Hans.value == "Hans")
                #expect(ISO.`15924`.Alpha4.Hant.value == "Hant")
                #expect(ISO.`15924`.Alpha4.Hebr.value == "Hebr")
                #expect(ISO.`15924`.Alpha4.Deva.value == "Deva")
                #expect(ISO.`15924`.Alpha4.Jpan.value == "Jpan")
            }

            @Test
            func `Alpha4: String conversion`() {
                #expect(ISO.`15924`.Alpha4.Latn.description == "Latn")
                #expect(String(describing: ISO.`15924`.Alpha4.Cyrl) == "Cyrl")
            }

            @Test
            func `Alpha4: Equality and hashing`() {
                let latin1 = ISO.`15924`.Alpha4.Latn
                let latin2 = ISO.`15924`.Alpha4.Latn
                #expect(latin1 == latin2)
                #expect(latin1.hashValue == latin2.hashValue)

                let cyrillic = ISO.`15924`.Alpha4.Cyrl
                #expect(latin1 != cyrillic)
            }

            @Test
            func `Numeric: Valid numeric codes`() throws {
                let latin = try ISO.`15924`.Numeric("215")
                #expect(latin.value == "215")

                let cyrillic = try ISO.`15924`.Numeric("220")
                #expect(cyrillic.value == "220")

                let arabic = try ISO.`15924`.Numeric("160")
                #expect(arabic.value == "160")
            }

            @Test
            func `Numeric: Common static constants`() {
                #expect(ISO.`15924`.Numeric.`215`.value == "215")
                #expect(ISO.`15924`.Numeric.`220`.value == "220")
                #expect(ISO.`15924`.Numeric.`160`.value == "160")
                #expect(ISO.`15924`.Numeric.`501`.value == "501")
                #expect(ISO.`15924`.Numeric.`502`.value == "502")
                #expect(ISO.`15924`.Numeric.`125`.value == "125")
                #expect(ISO.`15924`.Numeric.`315`.value == "315")
                #expect(ISO.`15924`.Numeric.`413`.value == "413")
            }

            @Test
            func `Numeric: String conversion`() {
                #expect(ISO.`15924`.Numeric.`215`.description == "215")
                #expect(String(describing: ISO.`15924`.Numeric.`220`) == "220")
            }

            @Test
            func `Numeric: Equality and hashing`() {
                let latin1 = ISO.`15924`.Numeric.`215`
                let latin2 = ISO.`15924`.Numeric.`215`
                #expect(latin1 == latin2)
                #expect(latin1.hashValue == latin2.hashValue)

                let cyrillic = ISO.`15924`.Numeric.`220`
                #expect(latin1 != cyrillic)
            }

            @Test
            func `Conversion: Alpha4 to Numeric (total function)`() {
                let latin = ISO.`15924`.Alpha4.Latn
                let num215 = ISO.`15924`.Numeric(latin)
                #expect(num215.value == "215")

                let cyrillic = ISO.`15924`.Alpha4.Cyrl
                let num220 = ISO.`15924`.Numeric(cyrillic)
                #expect(num220.value == "220")
            }

            @Test
            func `Conversion: Numeric to Alpha4 (total function)`() {
                let num215 = ISO.`15924`.Numeric.`215`
                let latin = ISO.`15924`.Alpha4(num215)
                #expect(latin.value == "Latn")

                let num220 = ISO.`15924`.Numeric.`220`
                let cyrillic = ISO.`15924`.Alpha4(num220)
                #expect(cyrillic.value == "Cyrl")
            }

            @Test
            func `Conversion: Round-trip Alpha4 → Numeric → Alpha4`() {
                let original = ISO.`15924`.Alpha4.Latn
                let numeric = ISO.`15924`.Numeric(original)
                let roundtrip = ISO.`15924`.Alpha4(numeric)
                #expect(roundtrip == original)
            }

            @Test
            func `Conversion: every code of either kind has its counterpart`() {
                for alpha4 in ISO.`15924`.Alpha4.allCases {
                    #expect(ISO.`15924`.Alpha4(ISO.`15924`.Numeric(alpha4)) == alpha4)
                }
                for numeric in ISO.`15924`.Numeric.allCases {
                    #expect(ISO.`15924`.Numeric(ISO.`15924`.Alpha4(numeric)) == numeric)
                }
            }

            @Test
            func `CaseIterable: Alpha4 has all 274 codes`() {
                #expect(ISO.`15924`.Alpha4.allCases.count == 274)
                #expect(ISO.`15924`.Alpha4.allCases.contains(.Latn))
                #expect(ISO.`15924`.Alpha4.allCases.contains(.Cyrl))
            }

            @Test
            func `CaseIterable: Numeric has all 274 codes`() {
                #expect(ISO.`15924`.Numeric.allCases.count == 274)
                #expect(ISO.`15924`.Numeric.allCases.contains(.`215`))
                #expect(ISO.`15924`.Numeric.allCases.contains(.`220`))
            }
        }

        @Suite
        struct `Edge Case` {

            @Test
            func `Alpha4: Invalid length`() {
                #expect(throws: ISO.`15924`.Alpha4.Error.invalidCodeLength(3)) {
                    try ISO.`15924`.Alpha4("Lat")
                }

                #expect(throws: ISO.`15924`.Alpha4.Error.invalidCodeLength(5)) {
                    try ISO.`15924`.Alpha4("Latin")
                }

                #expect(throws: ISO.`15924`.Alpha4.Error.invalidCodeLength(0)) {
                    try ISO.`15924`.Alpha4("")
                }
            }

            @Test
            func `Alpha4: Invalid characters`() {
                #expect(throws: ISO.`15924`.Alpha4.Error.invalidCharacters("Lat1")) {
                    try ISO.`15924`.Alpha4("Lat1")
                }

                #expect(throws: ISO.`15924`.Alpha4.Error.invalidCharacters("Lat-")) {
                    try ISO.`15924`.Alpha4("Lat-")
                }

                #expect(throws: ISO.`15924`.Alpha4.Error.invalidCharacters("Lat ")) {
                    try ISO.`15924`.Alpha4("Lat ")
                }
            }

            @Test
            func `Alpha4: Unrecognized code`() {

                #expect(throws: ISO.`15924`.Alpha4.Error.invalidAlpha4Code("Xxxx")) {
                    try ISO.`15924`.Alpha4("Xxxx")
                }

                #expect(throws: ISO.`15924`.Alpha4.Error.invalidAlpha4Code("Qqqq")) {
                    try ISO.`15924`.Alpha4("Qqqq")
                }
            }

            @Test
            func `Numeric: Invalid length`() {
                #expect(throws: ISO.`15924`.Numeric.Error.invalidCodeLength(2)) {
                    try ISO.`15924`.Numeric("21")
                }

                #expect(throws: ISO.`15924`.Numeric.Error.invalidCodeLength(4)) {
                    try ISO.`15924`.Numeric("2150")
                }

                #expect(throws: ISO.`15924`.Numeric.Error.invalidCodeLength(0)) {
                    try ISO.`15924`.Numeric("")
                }
            }

            @Test
            func `Numeric: Invalid characters`() {
                #expect(throws: ISO.`15924`.Numeric.Error.invalidCharacters("21a")) {
                    try ISO.`15924`.Numeric("21a")
                }

                #expect(throws: ISO.`15924`.Numeric.Error.invalidCharacters("21-")) {
                    try ISO.`15924`.Numeric("21-")
                }

                #expect(throws: ISO.`15924`.Numeric.Error.invalidCharacters("21 ")) {
                    try ISO.`15924`.Numeric("21 ")
                }
            }

            @Test
            func `Numeric: Unrecognized code`() {

                #expect(throws: ISO.`15924`.Numeric.Error.invalidNumericCode("001")) {
                    try ISO.`15924`.Numeric("001")
                }

                #expect(throws: ISO.`15924`.Numeric.Error.invalidNumericCode("000")) {
                    try ISO.`15924`.Numeric("000")
                }
            }
        }

        @Suite
        struct Integration {

            @Test
            func `Alpha4: Codable round-trip`() throws {
                let original = ISO.`15924`.Alpha4.Latn
                let encoder = JSONEncoder()
                let data = try encoder.encode(original)
                let decoder = JSONDecoder()
                let decoded = try decoder.decode(ISO.`15924`.Alpha4.self, from: data)
                #expect(decoded == original)
                #expect(decoded.value == "Latn")
            }

            @Test
            func `Numeric: Codable round-trip`() throws {
                let original = ISO.`15924`.Numeric.`215`
                let encoder = JSONEncoder()
                let data = try encoder.encode(original)
                let decoder = JSONDecoder()
                let decoded = try decoder.decode(ISO.`15924`.Numeric.self, from: data)
                #expect(decoded == original)
                #expect(decoded.value == "215")
            }

            @Test
            func `ISO 15924: Major scripts`() throws {

                let latin = try ISO.`15924`.Alpha4("Latn")
                let latinNum = ISO.`15924`.Numeric(latin)
                #expect(latinNum.value == "215")

                let cyrillic = try ISO.`15924`.Alpha4("Cyrl")
                let cyrillicNum = ISO.`15924`.Numeric(cyrillic)
                #expect(cyrillicNum.value == "220")

                let arabic = try ISO.`15924`.Alpha4("Arab")
                let arabicNum = ISO.`15924`.Numeric(arabic)
                #expect(arabicNum.value == "160")

                let hansimplified = try ISO.`15924`.Alpha4("Hans")
                let hanSimplifiedNum = ISO.`15924`.Numeric(hansimplified)
                #expect(hanSimplifiedNum.value == "501")

                let hanTraditional = try ISO.`15924`.Alpha4("Hant")
                let hanTraditionalNum = ISO.`15924`.Numeric(hanTraditional)
                #expect(hanTraditionalNum.value == "502")
            }

            @Test
            func `ISO 15924: Asian scripts`() throws {

                let japanese = try ISO.`15924`.Alpha4("Jpan")
                let japaneseNum = ISO.`15924`.Numeric(japanese)
                #expect(japaneseNum.value == "413")

                let korean = try ISO.`15924`.Alpha4("Kore")
                let koreanNum = ISO.`15924`.Numeric(korean)
                #expect(koreanNum.value == "287")

                let devanagari = try ISO.`15924`.Alpha4("Deva")
                let devanagariNum = ISO.`15924`.Numeric(devanagari)
                #expect(devanagariNum.value == "315")

                let thai = try ISO.`15924`.Alpha4("Thai")
                let thaiNum = ISO.`15924`.Numeric(thai)
                #expect(thaiNum.value == "352")
            }

            @Test
            func `ISO 15924: Historical and special scripts`() throws {

                let egyptian = try ISO.`15924`.Alpha4("Egyp")
                let egyptianNum = ISO.`15924`.Numeric(egyptian)
                #expect(egyptianNum.value == "050")

                let braille = try ISO.`15924`.Alpha4("Brai")
                let brailleNum = ISO.`15924`.Numeric(braille)
                #expect(brailleNum.value == "570")

                let math = try ISO.`15924`.Alpha4("Zmth")
                let mathNum = ISO.`15924`.Numeric(math)
                #expect(mathNum.value == "995")
            }
        }
    }
}
