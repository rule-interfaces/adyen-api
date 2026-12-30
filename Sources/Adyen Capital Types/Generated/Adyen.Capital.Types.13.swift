public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicOffer: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        @Named("contractType")
        public var contractType: Adyen.Capital.DynamicOffer.ContractType
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("financingType")
        public var financingType: Adyen.Capital.DynamicOffer.FinancingType
        public var id: String
        @Named("maximumAmount")
        public var maximumAmount: Adyen.Capital.Amount
        @Named("minimumAmount")
        public var minimumAmount: Adyen.Capital.Amount
        public var repayment: Adyen.Capital.DynamicOfferRepayment
        @Named("startsAt")
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            accountHolderId: String,
            contractType: Adyen.Capital.DynamicOffer.ContractType,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financingType: Adyen.Capital.DynamicOffer.FinancingType,
            id: String,
            maximumAmount: Adyen.Capital.Amount,
            minimumAmount: Adyen.Capital.Amount,
            repayment: Adyen.Capital.DynamicOfferRepayment,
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

extension Adyen.Capital.DynamicOffer.ContractType {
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

extension Adyen.Capital.DynamicOffer.FinancingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hardwareFinancing": .hardwareFinancing
            case "businessFinancing": .businessFinancing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hardwareFinancing: "hardwareFinancing"
        case .businessFinancing: "businessFinancing"
        case .other(let value): value
        }
    }
}

extension Adyen.Capital.DynamicOffer {
    public enum ContractType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cashAdvance
        case loan
        case other(String)
    }
}

extension Adyen.Capital.DynamicOffer {
    public enum FinancingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hardwareFinancing
        case businessFinancing
        case other(String)
    }
}
