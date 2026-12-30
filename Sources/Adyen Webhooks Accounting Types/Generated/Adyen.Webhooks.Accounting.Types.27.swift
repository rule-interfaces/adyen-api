import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberAndBicAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public var bic: String
        public let type: Adyen.Webhooks.Accounting.NumberAndBicAccountIdentification.TypeValue
        @Named("additionalBankIdentification")
        public var additionalBankIdentification: Adyen.Webhooks.Accounting.AdditionalBankIdentification?

        public init(accountNumber: String, bic: String, additionalBankIdentification: Adyen.Webhooks.Accounting.AdditionalBankIdentification? = nil) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.additionalBankIdentification = additionalBankIdentification
            self.type = .numberAndBic
        }

        private init(
            accountNumber: String,
            bic: String,
            type: Adyen.Webhooks.Accounting.NumberAndBicAccountIdentification.TypeValue,
            additionalBankIdentification: Adyen.Webhooks.Accounting.AdditionalBankIdentification?
        ) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.type = type
            self.additionalBankIdentification = additionalBankIdentification
        }
    }
}

extension Adyen.Webhooks.Accounting.NumberAndBicAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Accounting.NumberAndBicAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numberAndBic
    }
}
