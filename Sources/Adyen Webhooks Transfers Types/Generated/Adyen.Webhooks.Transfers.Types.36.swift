public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modification: Hashable, Sendable, JSON.Coded {
        public var direction: String?
        public var id: String?
        public var reference: String?
        public var status: Adyen.Webhooks.Transfers.Modification.Status?
        public var type: String?

        public init(direction: String? = nil, id: String? = nil, reference: String? = nil, status: Adyen.Webhooks.Transfers.Modification.Status? = nil, type: String? = nil) {
            self.direction = direction
            self.id = id
            self.reference = reference
            self.status = status
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Transfers.Modification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adviceAuthAdjustmentAuthorised": .adviceAuthAdjustmentAuthorised
            case "adviceAuthAdjustmentRefused": .adviceAuthAdjustmentRefused
            case "adviceAuthorised": .adviceAuthorised
            case "adviceRefused": .adviceRefused
            case "approvalPending": .approvalPending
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
            case "capturedExternally": .capturedExternally
            case "chargeback": .chargeback
            case "chargebackExternally": .chargebackExternally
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
            case "interchangeAdjusted": .interchangeAdjusted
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
            case "pending": .pending
            case "pendingApproval": .pendingApproval
            case "pendingExecution": .pendingExecution
            case "received": .received
            case "refundPending": .refundPending
            case "refundReversalPending": .refundReversalPending
            case "refundReversed": .refundReversed
            case "refunded": .refunded
            case "refundedExternally": .refundedExternally
            case "refused": .refused
            case "rejected": .rejected
            case "reserveAdjustment": .reserveAdjustment
            case "reserveAdjustmentPending": .reserveAdjustmentPending
            case "returned": .returned
            case "reversalReceived": .reversalReceived
            case "reversed": .reversed
            case "secondChargeback": .secondChargeback
            case "secondChargebackPending": .secondChargebackPending
            case "undefined": .undefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adviceAuthAdjustmentAuthorised: "adviceAuthAdjustmentAuthorised"
        case .adviceAuthAdjustmentRefused: "adviceAuthAdjustmentRefused"
        case .adviceAuthorised: "adviceAuthorised"
        case .adviceRefused: "adviceRefused"
        case .approvalPending: "approvalPending"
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
        case .capturedExternally: "capturedExternally"
        case .chargeback: "chargeback"
        case .chargebackExternally: "chargebackExternally"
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
        case .interchangeAdjusted: "interchangeAdjusted"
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
        case .pending: "pending"
        case .pendingApproval: "pendingApproval"
        case .pendingExecution: "pendingExecution"
        case .received: "received"
        case .refundPending: "refundPending"
        case .refundReversalPending: "refundReversalPending"
        case .refundReversed: "refundReversed"
        case .refunded: "refunded"
        case .refundedExternally: "refundedExternally"
        case .refused: "refused"
        case .rejected: "rejected"
        case .reserveAdjustment: "reserveAdjustment"
        case .reserveAdjustmentPending: "reserveAdjustmentPending"
        case .returned: "returned"
        case .reversalReceived: "reversalReceived"
        case .reversed: "reversed"
        case .secondChargeback: "secondChargeback"
        case .secondChargebackPending: "secondChargebackPending"
        case .undefined: "undefined"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.Modification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adviceAuthAdjustmentAuthorised
        case adviceAuthAdjustmentRefused
        case adviceAuthorised
        case adviceRefused
        case approvalPending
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
        case capturedExternally
        case chargeback
        case chargebackExternally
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
        case interchangeAdjusted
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
        case pending
        case pendingApproval
        case pendingExecution
        case received
        case refundPending
        case refundReversalPending
        case refundReversed
        case refunded
        case refundedExternally
        case refused
        case rejected
        case reserveAdjustment
        case reserveAdjustmentPending
        case returned
        case reversalReceived
        case reversed
        case secondChargeback
        case secondChargebackPending
        case undefined
        case other(String)
    }
}
