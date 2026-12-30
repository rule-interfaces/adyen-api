public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IBANAccountIdentifier: Hashable, Sendable, JSON.Coded {
        public var bban: String
        public var bic: String
        public var iban: String

        public init(bban: String, bic: String, iban: String) {
            self.bban = bban
            self.bic = bic
            self.iban = iban
        }
    }
}
