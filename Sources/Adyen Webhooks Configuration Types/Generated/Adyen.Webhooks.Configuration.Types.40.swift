public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mandate: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        public var counterparty: Adyen.Webhooks.Configuration.MandateBankAccount?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        public var status: Adyen.Webhooks.Configuration.Mandate.Status?
        public var type: String?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            balanceAccountId: String? = nil,
            counterparty: Adyen.Webhooks.Configuration.MandateBankAccount? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            paymentInstrumentId: String? = nil,
            status: Adyen.Webhooks.Configuration.Mandate.Status? = nil,
            type: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.counterparty = counterparty
            self.createdAt = createdAt
            self.id = id
            self.paymentInstrumentId = paymentInstrumentId
            self.status = status
            self.type = type
            self.updatedAt = updatedAt
        }
    }
}

extension Adyen.Webhooks.Configuration.Mandate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "cancelled": .cancelled
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .cancelled: "cancelled"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.Mandate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case cancelled
        case pending
        case other(String)
    }
}
