public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorisationAdjustmentNotificationRequestItem: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Standard.Amount
        @Named("eventCode")
        public var eventCode: Adyen.Webhooks.Standard.AuthorisationAdjustmentNotificationRequestItem.EventCode
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("merchantAccountCode")
        public var merchantAccountCode: String
        @Named("merchantReference")
        public var merchantReference: String
        @Named("pspReference")
        public var pspReference: String
        public var success: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("originalReference")
        public var originalReference: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        public var reason: String?

        public init(
            amount: Adyen.Webhooks.Standard.Amount,
            eventCode: Adyen.Webhooks.Standard.AuthorisationAdjustmentNotificationRequestItem.EventCode,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            merchantAccountCode: String,
            merchantReference: String,
            pspReference: String,
            success: String,
            additionalData: [String: String]? = nil,
            originalReference: String? = nil,
            paymentMethod: String? = nil,
            reason: String? = nil
        ) {
            self.amount = amount
            self.eventCode = eventCode
            self.eventDate = eventDate
            self.merchantAccountCode = merchantAccountCode
            self.merchantReference = merchantReference
            self.pspReference = pspReference
            self.success = success
            self.additionalData = additionalData
            self.originalReference = originalReference
            self.paymentMethod = paymentMethod
            self.reason = reason
        }
    }
}

extension Adyen.Webhooks.Standard.AuthorisationAdjustmentNotificationRequestItem.EventCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTHENTICATION": .authentication
            case "AUTHORISATION": .authorisation
            case "AUTHORISATION_ADJUSTMENT": .authorisationAdjustment
            case "AUTORESCUE": .autorescue
            case "CANCELLATION": .cancellation
            case "CANCEL_AUTORESCUE": .cancelAutorescue
            case "CANCEL_OR_REFUND": .cancelOrRefund
            case "CAPTURE": .capture
            case "CAPTURE_FAILED": .captureFailed
            case "CHARGEBACK": .chargeback
            case "CHARGEBACK_REVERSED": .chargebackReversed
            case "DISPUTE_DEFENSE_PERIOD_ENDED": .disputeDefensePeriodEnded
            case "DISPUTE_OPENED_WITH_CHARGEBACK": .disputeOpenedWithChargeback
            case "EXPIRE": .expire
            case "HANDLED_EXTERNALLY": .handledExternally
            case "INFORMATION_SUPPLIED": .informationSupplied
            case "ISSUER_COMMENTS": .issuerComments
            case "ISSUER_RESPONSE_TIMEFRAME_EXPIRED": .issuerResponseTimeframeExpired
            case "MANUAL_REVIEW_ACCEPT": .manualReviewAccept
            case "MANUAL_REVIEW_REJECT": .manualReviewReject
            case "NOTIFICATION_OF_CHARGEBACK": .notificationOfChargeback
            case "NOTIFICATION_OF_FRAUD": .notificationOfFraud
            case "OFFER_CLOSED": .offerClosed
            case "ORDER_CLOSED": .orderClosed
            case "ORDER_OPENED": .orderOpened
            case "PAYOUT_DECLINE": .payoutDecline
            case "PAYOUT_EXPIRE": .payoutExpire
            case "PAYOUT_THIRDPARTY": .payoutThirdparty
            case "POSTPONED_REFUND": .postponedRefund
            case "PREARBITRATION_LOST": .prearbitrationLost
            case "PREARBITRATION_OPEN": .prearbitrationOpen
            case "PREARBITRATION_WON": .prearbitrationWon
            case "RECURRING_CONTRACT": .recurringContract
            case "REFUND": .refund
            case "REFUNDED_REVERSED": .refundedReversed
            case "REFUND_FAILED": .refundFailed
            case "REFUND_NOT_CLEARED": .refundNotCleared
            case "REFUND_WITH_DATA": .refundWithData
            case "REQUEST_FOR_INFORMATION": .requestForInformation
            case "REVERSAL": .reversal
            case "SECOND_CHARGEBACK": .secondChargeback
            case "SETTLED_REVERSED": .settledReversed
            case "TECHNICAL_CANCEL": .technicalCancel
            case "VOID_PENDING_REFUND": .voidPendingRefund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authentication: "AUTHENTICATION"
        case .authorisation: "AUTHORISATION"
        case .authorisationAdjustment: "AUTHORISATION_ADJUSTMENT"
        case .autorescue: "AUTORESCUE"
        case .cancellation: "CANCELLATION"
        case .cancelAutorescue: "CANCEL_AUTORESCUE"
        case .cancelOrRefund: "CANCEL_OR_REFUND"
        case .capture: "CAPTURE"
        case .captureFailed: "CAPTURE_FAILED"
        case .chargeback: "CHARGEBACK"
        case .chargebackReversed: "CHARGEBACK_REVERSED"
        case .disputeDefensePeriodEnded: "DISPUTE_DEFENSE_PERIOD_ENDED"
        case .disputeOpenedWithChargeback: "DISPUTE_OPENED_WITH_CHARGEBACK"
        case .expire: "EXPIRE"
        case .handledExternally: "HANDLED_EXTERNALLY"
        case .informationSupplied: "INFORMATION_SUPPLIED"
        case .issuerComments: "ISSUER_COMMENTS"
        case .issuerResponseTimeframeExpired: "ISSUER_RESPONSE_TIMEFRAME_EXPIRED"
        case .manualReviewAccept: "MANUAL_REVIEW_ACCEPT"
        case .manualReviewReject: "MANUAL_REVIEW_REJECT"
        case .notificationOfChargeback: "NOTIFICATION_OF_CHARGEBACK"
        case .notificationOfFraud: "NOTIFICATION_OF_FRAUD"
        case .offerClosed: "OFFER_CLOSED"
        case .orderClosed: "ORDER_CLOSED"
        case .orderOpened: "ORDER_OPENED"
        case .payoutDecline: "PAYOUT_DECLINE"
        case .payoutExpire: "PAYOUT_EXPIRE"
        case .payoutThirdparty: "PAYOUT_THIRDPARTY"
        case .postponedRefund: "POSTPONED_REFUND"
        case .prearbitrationLost: "PREARBITRATION_LOST"
        case .prearbitrationOpen: "PREARBITRATION_OPEN"
        case .prearbitrationWon: "PREARBITRATION_WON"
        case .recurringContract: "RECURRING_CONTRACT"
        case .refund: "REFUND"
        case .refundedReversed: "REFUNDED_REVERSED"
        case .refundFailed: "REFUND_FAILED"
        case .refundNotCleared: "REFUND_NOT_CLEARED"
        case .refundWithData: "REFUND_WITH_DATA"
        case .requestForInformation: "REQUEST_FOR_INFORMATION"
        case .reversal: "REVERSAL"
        case .secondChargeback: "SECOND_CHARGEBACK"
        case .settledReversed: "SETTLED_REVERSED"
        case .technicalCancel: "TECHNICAL_CANCEL"
        case .voidPendingRefund: "VOID_PENDING_REFUND"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Standard.AuthorisationAdjustmentNotificationRequestItem {
    public enum EventCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authentication
        case authorisation
        case authorisationAdjustment
        case autorescue
        case cancellation
        case cancelAutorescue
        case cancelOrRefund
        case capture
        case captureFailed
        case chargeback
        case chargebackReversed
        case disputeDefensePeriodEnded
        case disputeOpenedWithChargeback
        case expire
        case handledExternally
        case informationSupplied
        case issuerComments
        case issuerResponseTimeframeExpired
        case manualReviewAccept
        case manualReviewReject
        case notificationOfChargeback
        case notificationOfFraud
        case offerClosed
        case orderClosed
        case orderOpened
        case payoutDecline
        case payoutExpire
        case payoutThirdparty
        case postponedRefund
        case prearbitrationLost
        case prearbitrationOpen
        case prearbitrationWon
        case recurringContract
        case refund
        case refundedReversed
        case refundFailed
        case refundNotCleared
        case refundWithData
        case requestForInformation
        case reversal
        case secondChargeback
        case settledReversed
        case technicalCancel
        case voidPendingRefund
        case other(String)
    }
}
