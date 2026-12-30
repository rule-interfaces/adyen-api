public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferEvent: Hashable, Sendable, JSON.Coded {
        @Named("amountAdjustments")
        public var amountAdjustments: [Adyen.Webhooks.Accounting.AmountAdjustment]?
        @Named("bookingDate")
        public var bookingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var mutations: [Adyen.Webhooks.Accounting.BalanceMutation]?
        @Named("originalAmount")
        public var originalAmount: Adyen.Webhooks.Accounting.Amount?
        public var reason: Adyen.Webhooks.Accounting.TransferEvent.Reason?
        public var status: Adyen.Webhooks.Accounting.TransferEvent.Status?
        @Named("transactionId")
        public var transactionId: String?
        public var type: Adyen.Webhooks.Accounting.TransferEvent.TypeValue?
        @Named("updateDate")
        public var updateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("valueDate")
        public var valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            amountAdjustments: [Adyen.Webhooks.Accounting.AmountAdjustment]? = nil,
            bookingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            mutations: [Adyen.Webhooks.Accounting.BalanceMutation]? = nil,
            originalAmount: Adyen.Webhooks.Accounting.Amount? = nil,
            reason: Adyen.Webhooks.Accounting.TransferEvent.Reason? = nil,
            status: Adyen.Webhooks.Accounting.TransferEvent.Status? = nil,
            transactionId: String? = nil,
            type: Adyen.Webhooks.Accounting.TransferEvent.TypeValue? = nil,
            updateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.amountAdjustments = amountAdjustments
            self.bookingDate = bookingDate
            self.id = id
            self.mutations = mutations
            self.originalAmount = originalAmount
            self.reason = reason
            self.status = status
            self.transactionId = transactionId
            self.type = type
            self.updateDate = updateDate
            self.valueDate = valueDate
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferEvent.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amountLimitExceded": .amountLimitExceded
            case "approved": .approved
            case "counterpartyAccountBlocked": .counterpartyAccountBlocked
            case "counterpartyAccountClosed": .counterpartyAccountClosed
            case "counterpartyAccountNotFound": .counterpartyAccountNotFound
            case "counterpartyAddressRequired": .counterpartyAddressRequired
            case "counterpartyBankTimedOut": .counterpartyBankTimedOut
            case "counterpartyBankUnavailable": .counterpartyBankUnavailable
            case "error": .error
            case "notEnoughBalance": .notEnoughBalance
            case "refusedByCounterpartyBank": .refusedByCounterpartyBank
            case "routeNotFound": .routeNotFound
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amountLimitExceded: "amountLimitExceded"
        case .approved: "approved"
        case .counterpartyAccountBlocked: "counterpartyAccountBlocked"
        case .counterpartyAccountClosed: "counterpartyAccountClosed"
        case .counterpartyAccountNotFound: "counterpartyAccountNotFound"
        case .counterpartyAddressRequired: "counterpartyAddressRequired"
        case .counterpartyBankTimedOut: "counterpartyBankTimedOut"
        case .counterpartyBankUnavailable: "counterpartyBankUnavailable"
        case .error: "error"
        case .notEnoughBalance: "notEnoughBalance"
        case .refusedByCounterpartyBank: "refusedByCounterpartyBank"
        case .routeNotFound: "routeNotFound"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferEvent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atmWithdrawal": .atmWithdrawal
            case "atmWithdrawalReversalPending": .atmWithdrawalReversalPending
            case "atmWithdrawalReversed": .atmWithdrawalReversed
            case "authAdjustmentAuthorised": .authAdjustmentAuthorised
            case "authAdjustmentError": .authAdjustmentError
            case "authAdjustmentRefused": .authAdjustmentRefused
            case "authorised": .authorised
            case "bankTransfer": .bankTransfer
            case "bankTransferPending": .bankTransferPending
            case "booked": .booked
            case "bookingPending": .bookingPending
            case "cancelled": .cancelled
            case "capturePending": .capturePending
            case "captureReversalPending": .captureReversalPending
            case "captureReversed": .captureReversed
            case "captured": .captured
            case "chargeback": .chargeback
            case "chargebackPending": .chargebackPending
            case "chargebackReversalPending": .chargebackReversalPending
            case "chargebackReversed": .chargebackReversed
            case "credited": .credited
            case "depositCorrection": .depositCorrection
            case "depositCorrectionPending": .depositCorrectionPending
            case "dispute": .dispute
            case "disputeClosed": .disputeClosed
            case "disputeExpired": .disputeExpired
            case "disputeNeedsReview": .disputeNeedsReview
            case "error": .error
            case "expired": .expired
            case "failed": .failed
            case "fee": .fee
            case "feePending": .feePending
            case "internalTransfer": .internalTransfer
            case "internalTransferPending": .internalTransferPending
            case "invoiceDeduction": .invoiceDeduction
            case "invoiceDeductionPending": .invoiceDeductionPending
            case "manualCorrectionPending": .manualCorrectionPending
            case "manuallyCorrected": .manuallyCorrected
            case "matchedStatement": .matchedStatement
            case "matchedStatementPending": .matchedStatementPending
            case "merchantPayin": .merchantPayin
            case "merchantPayinPending": .merchantPayinPending
            case "merchantPayinReversed": .merchantPayinReversed
            case "merchantPayinReversedPending": .merchantPayinReversedPending
            case "miscCost": .miscCost
            case "miscCostPending": .miscCostPending
            case "paymentCost": .paymentCost
            case "paymentCostPending": .paymentCostPending
            case "received": .received
            case "refundPending": .refundPending
            case "refundReversalPending": .refundReversalPending
            case "refundReversed": .refundReversed
            case "refunded": .refunded
            case "refused": .refused
            case "reserveAdjustment": .reserveAdjustment
            case "reserveAdjustmentPending": .reserveAdjustmentPending
            case "returned": .returned
            case "secondChargeback": .secondChargeback
            case "secondChargebackPending": .secondChargebackPending
            case "undefined": .undefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmWithdrawal: "atmWithdrawal"
        case .atmWithdrawalReversalPending: "atmWithdrawalReversalPending"
        case .atmWithdrawalReversed: "atmWithdrawalReversed"
        case .authAdjustmentAuthorised: "authAdjustmentAuthorised"
        case .authAdjustmentError: "authAdjustmentError"
        case .authAdjustmentRefused: "authAdjustmentRefused"
        case .authorised: "authorised"
        case .bankTransfer: "bankTransfer"
        case .bankTransferPending: "bankTransferPending"
        case .booked: "booked"
        case .bookingPending: "bookingPending"
        case .cancelled: "cancelled"
        case .capturePending: "capturePending"
        case .captureReversalPending: "captureReversalPending"
        case .captureReversed: "captureReversed"
        case .captured: "captured"
        case .chargeback: "chargeback"
        case .chargebackPending: "chargebackPending"
        case .chargebackReversalPending: "chargebackReversalPending"
        case .chargebackReversed: "chargebackReversed"
        case .credited: "credited"
        case .depositCorrection: "depositCorrection"
        case .depositCorrectionPending: "depositCorrectionPending"
        case .dispute: "dispute"
        case .disputeClosed: "disputeClosed"
        case .disputeExpired: "disputeExpired"
        case .disputeNeedsReview: "disputeNeedsReview"
        case .error: "error"
        case .expired: "expired"
        case .failed: "failed"
        case .fee: "fee"
        case .feePending: "feePending"
        case .internalTransfer: "internalTransfer"
        case .internalTransferPending: "internalTransferPending"
        case .invoiceDeduction: "invoiceDeduction"
        case .invoiceDeductionPending: "invoiceDeductionPending"
        case .manualCorrectionPending: "manualCorrectionPending"
        case .manuallyCorrected: "manuallyCorrected"
        case .matchedStatement: "matchedStatement"
        case .matchedStatementPending: "matchedStatementPending"
        case .merchantPayin: "merchantPayin"
        case .merchantPayinPending: "merchantPayinPending"
        case .merchantPayinReversed: "merchantPayinReversed"
        case .merchantPayinReversedPending: "merchantPayinReversedPending"
        case .miscCost: "miscCost"
        case .miscCostPending: "miscCostPending"
        case .paymentCost: "paymentCost"
        case .paymentCostPending: "paymentCostPending"
        case .received: "received"
        case .refundPending: "refundPending"
        case .refundReversalPending: "refundReversalPending"
        case .refundReversed: "refundReversed"
        case .refunded: "refunded"
        case .refused: "refused"
        case .reserveAdjustment: "reserveAdjustment"
        case .reserveAdjustmentPending: "reserveAdjustmentPending"
        case .returned: "returned"
        case .secondChargeback: "secondChargeback"
        case .secondChargebackPending: "secondChargebackPending"
        case .undefined: "undefined"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accounting": .accounting
            case "tracking": .tracking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accounting: "accounting"
        case .tracking: "tracking"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferEvent {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amountLimitExceded
        case approved
        case counterpartyAccountBlocked
        case counterpartyAccountClosed
        case counterpartyAccountNotFound
        case counterpartyAddressRequired
        case counterpartyBankTimedOut
        case counterpartyBankUnavailable
        case error
        case notEnoughBalance
        case refusedByCounterpartyBank
        case routeNotFound
        case unknown
        case other(String)
    }
}

extension Adyen.Webhooks.Accounting.TransferEvent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmWithdrawal
        case atmWithdrawalReversalPending
        case atmWithdrawalReversed
        case authAdjustmentAuthorised
        case authAdjustmentError
        case authAdjustmentRefused
        case authorised
        case bankTransfer
        case bankTransferPending
        case booked
        case bookingPending
        case cancelled
        case capturePending
        case captureReversalPending
        case captureReversed
        case captured
        case chargeback
        case chargebackPending
        case chargebackReversalPending
        case chargebackReversed
        case credited
        case depositCorrection
        case depositCorrectionPending
        case dispute
        case disputeClosed
        case disputeExpired
        case disputeNeedsReview
        case error
        case expired
        case failed
        case fee
        case feePending
        case internalTransfer
        case internalTransferPending
        case invoiceDeduction
        case invoiceDeductionPending
        case manualCorrectionPending
        case manuallyCorrected
        case matchedStatement
        case matchedStatementPending
        case merchantPayin
        case merchantPayinPending
        case merchantPayinReversed
        case merchantPayinReversedPending
        case miscCost
        case miscCostPending
        case paymentCost
        case paymentCostPending
        case received
        case refundPending
        case refundReversalPending
        case refundReversed
        case refunded
        case refused
        case reserveAdjustment
        case reserveAdjustmentPending
        case returned
        case secondChargeback
        case secondChargebackPending
        case undefined
        case other(String)
    }
}

extension Adyen.Webhooks.Accounting.TransferEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accounting
        case tracking
        case other(String)
    }
}
