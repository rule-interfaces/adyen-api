public import JSON
public import JSON_Macros

extension Adyen.A2A {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IbanAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var iban: String

        public init(type: String, iban: String) {
            self.type = type
            self.iban = iban
        }
    }
}
