import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberAndBicAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public var bic: String
        public let type: Adyen.Transfers.NumberAndBicAccountIdentification.TypeValue
        @Named("additionalBankIdentification")
        public var additionalBankIdentification: Adyen.Transfers.AdditionalBankIdentification?

        public init(accountNumber: String, bic: String, additionalBankIdentification: Adyen.Transfers.AdditionalBankIdentification? = nil) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.additionalBankIdentification = additionalBankIdentification
            self.type = .numberAndBic
        }

        private init(
            accountNumber: String,
            bic: String,
            type: Adyen.Transfers.NumberAndBicAccountIdentification.TypeValue,
            additionalBankIdentification: Adyen.Transfers.AdditionalBankIdentification?
        ) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.type = type
            self.additionalBankIdentification = additionalBankIdentification
        }
    }
}

extension Adyen.Transfers.NumberAndBicAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.NumberAndBicAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numberAndBic
    }
}
