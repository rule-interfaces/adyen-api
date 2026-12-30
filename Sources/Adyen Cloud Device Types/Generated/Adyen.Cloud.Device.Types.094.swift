import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentTotals: Hashable, Sendable, JSON.Coded {
        @Named("TransactionType")
        public var transactionType: Adyen.Cloud.Device.PaymentTotals.TransactionType
        @Named("TransactionCount")
        public var transactionCount: Int64
        @Named("TransactionAmount")
        public var transactionAmount: JSON.Decimal

        public init(transactionType: Adyen.Cloud.Device.PaymentTotals.TransactionType, transactionCount: Int64, transactionAmount: JSON.Decimal) {
            self.transactionType = transactionType
            self.transactionCount = transactionCount
            self.transactionAmount = transactionAmount
        }
    }
}

extension Adyen.Cloud.Device.PaymentTotals.TransactionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Debit": .debit
            case "Credit": .credit
            case "ReverseDebit": .reverseDebit
            case "ReverseCredit": .reverseCredit
            case "OneTimeReservation": .oneTimeReservation
            case "CompletedDeffered": .completedDeffered
            case "FirstReservation": .firstReservation
            case "UpdateReservation": .updateReservation
            case "CompletedReservation": .completedReservation
            case "CashAdvance": .cashAdvance
            case "IssuerInstalment": .issuerInstalment
            case "Declined": .declined
            case "Failed": .failed
            case "Award": .award
            case "ReverseAward": .reverseAward
            case "Redemption": .redemption
            case "ReverseRedemption": .reverseRedemption
            case "Rebate": .rebate
            case "ReverseRebate": .reverseRebate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debit: "Debit"
        case .credit: "Credit"
        case .reverseDebit: "ReverseDebit"
        case .reverseCredit: "ReverseCredit"
        case .oneTimeReservation: "OneTimeReservation"
        case .completedDeffered: "CompletedDeffered"
        case .firstReservation: "FirstReservation"
        case .updateReservation: "UpdateReservation"
        case .completedReservation: "CompletedReservation"
        case .cashAdvance: "CashAdvance"
        case .issuerInstalment: "IssuerInstalment"
        case .declined: "Declined"
        case .failed: "Failed"
        case .award: "Award"
        case .reverseAward: "ReverseAward"
        case .redemption: "Redemption"
        case .reverseRedemption: "ReverseRedemption"
        case .rebate: "Rebate"
        case .reverseRebate: "ReverseRebate"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.PaymentTotals {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debit
        case credit
        case reverseDebit
        case reverseCredit
        case oneTimeReservation
        case completedDeffered
        case firstReservation
        case updateReservation
        case completedReservation
        case cashAdvance
        case issuerInstalment
        case declined
        case failed
        case award
        case reverseAward
        case redemption
        case reverseRedemption
        case rebate
        case reverseRebate
        case other(String)
    }
}
