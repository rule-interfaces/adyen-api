public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Transactions.ResourceReference
        public var amount: Adyen.Webhooks.Transactions.Amount
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Webhooks.Transactions.ResourceReference
        @Named("balancePlatform")
        public var balancePlatform: String
        @Named("bookingDate")
        public var bookingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var status: Adyen.Webhooks.Transactions.Transaction.Status
        @Named("valueDate")
        public var valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("paymentInstrument")
        public var paymentInstrument: Adyen.Webhooks.Transactions.PaymentInstrument?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var transfer: Adyen.Webhooks.Transactions.TransferView?

        public init(
            accountHolder: Adyen.Webhooks.Transactions.ResourceReference,
            amount: Adyen.Webhooks.Transactions.Amount,
            balanceAccount: Adyen.Webhooks.Transactions.ResourceReference,
            balancePlatform: String,
            bookingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Adyen.Webhooks.Transactions.Transaction.Status,
            valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            paymentInstrument: Adyen.Webhooks.Transactions.PaymentInstrument? = nil,
            referenceForBeneficiary: String? = nil,
            transfer: Adyen.Webhooks.Transactions.TransferView? = nil
        ) {
            self.accountHolder = accountHolder
            self.amount = amount
            self.balanceAccount = balanceAccount
            self.balancePlatform = balancePlatform
            self.bookingDate = bookingDate
            self.id = id
            self.status = status
            self.valueDate = valueDate
            self.creationDate = creationDate
            self.description = description
            self.paymentInstrument = paymentInstrument
            self.referenceForBeneficiary = referenceForBeneficiary
            self.transfer = transfer
        }
    }
}

extension Adyen.Webhooks.Transactions.Transaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "booked": .booked
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .booked: "booked"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transactions.Transaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case booked
        case pending
        case other(String)
    }
}
