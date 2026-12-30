public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantOffer: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        public var amount: Adyen.Configuration.Amount?
        @Named("contractType")
        public var contractType: Adyen.Configuration.GrantOffer.ContractType?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fee: Adyen.Configuration.Fee?
        public var id: String?
        public var repayment: Adyen.Configuration.Repayment?
        @Named("startsAt")
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountHolderId: String,
            amount: Adyen.Configuration.Amount? = nil,
            contractType: Adyen.Configuration.GrantOffer.ContractType? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fee: Adyen.Configuration.Fee? = nil,
            id: String? = nil,
            repayment: Adyen.Configuration.Repayment? = nil,
            startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountHolderId = accountHolderId
            self.amount = amount
            self.contractType = contractType
            self.expiresAt = expiresAt
            self.fee = fee
            self.id = id
            self.repayment = repayment
            self.startsAt = startsAt
        }
    }
}

extension Adyen.Configuration.GrantOffer.ContractType {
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

extension Adyen.Configuration.GrantOffer {
    public enum ContractType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cashAdvance
        case loan
        case other(String)
    }
}
