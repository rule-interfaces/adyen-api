public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicOffer: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        @Named("contractType")
        public var contractType: Adyen.Webhooks.Capital.DynamicOffer.ContractType
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("financingType")
        public var financingType: Adyen.Webhooks.Capital.DynamicOffer.FinancingType
        public var id: String
        @Named("maximumAmount")
        public var maximumAmount: Adyen.Webhooks.Capital.Amount
        @Named("minimumAmount")
        public var minimumAmount: Adyen.Webhooks.Capital.Amount
        public var repayment: Adyen.Webhooks.Capital.DynamicOfferRepayment
        @Named("startsAt")
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            accountHolderId: String,
            contractType: Adyen.Webhooks.Capital.DynamicOffer.ContractType,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financingType: Adyen.Webhooks.Capital.DynamicOffer.FinancingType,
            id: String,
            maximumAmount: Adyen.Webhooks.Capital.Amount,
            minimumAmount: Adyen.Webhooks.Capital.Amount,
            repayment: Adyen.Webhooks.Capital.DynamicOfferRepayment,
            startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.accountHolderId = accountHolderId
            self.contractType = contractType
            self.expiresAt = expiresAt
            self.financingType = financingType
            self.id = id
            self.maximumAmount = maximumAmount
            self.minimumAmount = minimumAmount
            self.repayment = repayment
            self.startsAt = startsAt
        }
    }
}

extension Adyen.Webhooks.Capital.DynamicOffer.ContractType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cashAdvance": .cashAdvance
            case "loan": .loan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cashAdvance: "cashAdvance"
        case .loan: "loan"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Capital.DynamicOffer.FinancingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "businessFinancing": .businessFinancing
            case "hardwareFinancing": .hardwareFinancing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .businessFinancing: "businessFinancing"
        case .hardwareFinancing: "hardwareFinancing"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Capital.DynamicOffer {
    public enum ContractType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cashAdvance
        case loan
        case other(String)
    }
}

extension Adyen.Webhooks.Capital.DynamicOffer {
    public enum FinancingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case businessFinancing
        case hardwareFinancing
        case other(String)
    }
}
