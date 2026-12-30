public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IbanAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var iban: String
        public let type: Adyen.Webhooks.Relayed.Authorisation.IbanAccountIdentification.TypeValue
        public var bic: String?

        public init(iban: String, bic: String? = nil) {
            self.iban = iban
            self.bic = bic
            self.type = .iban
        }

        private init(iban: String, type: Adyen.Webhooks.Relayed.Authorisation.IbanAccountIdentification.TypeValue, bic: String?) {
            self.iban = iban
            self.type = type
            self.bic = bic
        }
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.IbanAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Relayed.Authorisation.IbanAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case iban
    }
}
