import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundingInstrument: Hashable, Sendable, JSON.Coded {
        @Named("cardIdentification")
        public var cardIdentification: Adyen.Webhooks.Transfers.CardIdentification?
        @Named("networkPaymentReference")
        public var networkPaymentReference: String?
        public var reference: String?
        @Named("sourceOfFunds")
        public var sourceOfFunds: Adyen.Webhooks.Transfers.FundingInstrument.SourceOfFunds?

        public init(
            cardIdentification: Adyen.Webhooks.Transfers.CardIdentification? = nil,
            networkPaymentReference: String? = nil,
            reference: String? = nil,
            sourceOfFunds: Adyen.Webhooks.Transfers.FundingInstrument.SourceOfFunds? = nil
        ) {
            self.cardIdentification = cardIdentification
            self.networkPaymentReference = networkPaymentReference
            self.reference = reference
            self.sourceOfFunds = sourceOfFunds
        }
    }
}

extension Adyen.Webhooks.Transfers.FundingInstrument.SourceOfFunds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEBIT": .debit
            case "DEPOSIT_ACCOUNT": .depositAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debit: "DEBIT"
        case .depositAccount: "DEPOSIT_ACCOUNT"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.FundingInstrument {
    public enum SourceOfFunds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debit
        case depositAccount
        case other(String)
    }
}
