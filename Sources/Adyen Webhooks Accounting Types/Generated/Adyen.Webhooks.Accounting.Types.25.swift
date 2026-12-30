public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IbanAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var iban: String
        public let type: Adyen.Webhooks.Accounting.IbanAccountIdentification.TypeValue

        public init(iban: String) {
            self.iban = iban
            self.type = .iban
        }

        private init(iban: String, type: Adyen.Webhooks.Accounting.IbanAccountIdentification.TypeValue) {
            self.iban = iban
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Accounting.IbanAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Accounting.IbanAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iban
    }
}
