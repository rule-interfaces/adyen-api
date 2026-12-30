public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IbanAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var iban: String
        public var bic: String?

        public init(type: String, iban: String, bic: String? = nil) {
            self.type = type
            self.iban = iban
            self.bic = bic
        }
    }
}
