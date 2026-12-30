public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Transfers.ResourceReference
        public var amount: Adyen.Transfers.Amount
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Transfers.ResourceReference
        @Named("balancePlatform")
        public var balancePlatform: String
        @Named("bookingDate")
        public var bookingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var status: Adyen.Transfers.Transaction.Status
        @Named("valueDate")
        public var valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("paymentInstrument")
        public var paymentInstrument: Adyen.Transfers.PaymentInstrument?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var transfer: Adyen.Transfers.TransferView?

        public init(
            accountHolder: Adyen.Transfers.ResourceReference,
            amount: Adyen.Transfers.Amount,
            balanceAccount: Adyen.Transfers.ResourceReference,
            balancePlatform: String,
            bookingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Adyen.Transfers.Transaction.Status,
            valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            paymentInstrument: Adyen.Transfers.PaymentInstrument? = nil,
            referenceForBeneficiary: String? = nil,
            transfer: Adyen.Transfers.TransferView? = nil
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

extension Adyen.Transfers.Transaction.Status {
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

extension Adyen.Transfers.Transaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case booked
        case pending
        case other(String)
    }
}
