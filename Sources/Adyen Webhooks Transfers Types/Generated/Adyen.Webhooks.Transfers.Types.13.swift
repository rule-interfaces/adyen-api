public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferEvent: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Transfers.Amount?
        @Named("amountAdjustments")
        public var amountAdjustments: [Adyen.Webhooks.Transfers.AmountAdjustment]?
        public var arn: String?
        @Named("bookingDate")
        public var bookingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("estimatedArrivalTime")
        public var estimatedArrivalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("eventsData")
        public var eventsData: [Adyen.Webhooks.Transfers.TransferEvent.EventsData]?
        @Named("externalReason")
        public var externalReason: Adyen.Webhooks.Transfers.ExternalReason?
        public var id: String?
        public var modification: Adyen.Webhooks.Transfers.Modification?
        public var mutations: [Adyen.Webhooks.Transfers.BalanceMutation]?
        @Named("originalAmount")
        public var originalAmount: Adyen.Webhooks.Transfers.Amount?
        public var reason: Adyen.Webhooks.Transfers.TransferEvent.Reason?
        public var status: Adyen.Webhooks.Transfers.TransferEvent.Status?
        @Named("tracingData")
        public var tracingData: Adyen.Webhooks.Transfers.TransferEvent.TracingData?
        @Named("trackingData")
        public var trackingData: Adyen.Webhooks.Transfers.TransferEvent.TrackingData?
        @Named("transactionId")
        public var transactionId: String?
        public var type: Adyen.Webhooks.Transfers.TransferEvent.TypeValue?
        @Named("updateDate")
        public var updateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("valueDate")
        public var valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            amount: Adyen.Webhooks.Transfers.Amount? = nil,
            amountAdjustments: [Adyen.Webhooks.Transfers.AmountAdjustment]? = nil,
            arn: String? = nil,
            bookingDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedArrivalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventsData: [Adyen.Webhooks.Transfers.TransferEvent.EventsData]? = nil,
            externalReason: Adyen.Webhooks.Transfers.ExternalReason? = nil,
            id: String? = nil,
            modification: Adyen.Webhooks.Transfers.Modification? = nil,
            mutations: [Adyen.Webhooks.Transfers.BalanceMutation]? = nil,
            originalAmount: Adyen.Webhooks.Transfers.Amount? = nil,
            reason: Adyen.Webhooks.Transfers.TransferEvent.Reason? = nil,
            status: Adyen.Webhooks.Transfers.TransferEvent.Status? = nil,
            tracingData: Adyen.Webhooks.Transfers.TransferEvent.TracingData? = nil,
            trackingData: Adyen.Webhooks.Transfers.TransferEvent.TrackingData? = nil,
            transactionId: String? = nil,
            type: Adyen.Webhooks.Transfers.TransferEvent.TypeValue? = nil,
            updateDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.amount = amount
            self.amountAdjustments = amountAdjustments
            self.arn = arn
            self.bookingDate = bookingDate
            self.estimatedArrivalTime = estimatedArrivalTime
            self.eventsData = eventsData
            self.externalReason = externalReason
            self.id = id
            self.modification = modification
            self.mutations = mutations
            self.originalAmount = originalAmount
            self.reason = reason
            self.status = status
            self.tracingData = tracingData
            self.trackingData = trackingData
            self.transactionId = transactionId
            self.type = type
            self.updateDate = updateDate
            self.valueDate = valueDate
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent.EventsData {
    public static var coder: Adyen.Webhooks.Transfers.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("interchangeData") { return .interchangeData(try Adyen.Webhooks.Transfers.InterchangeData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("issuingTransactionData") { return .issuingTransactionData(try Adyen.Webhooks.Transfers.IssuingTransactionData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("merchantPurchaseData") { return .merchantPurchaseData(try Adyen.Webhooks.Transfers.MerchantPurchaseData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .interchangeData(let value): try Adyen.Webhooks.Transfers.InterchangeData.coder.json(value)
                case .issuingTransactionData(let value): try Adyen.Webhooks.Transfers.IssuingTransactionData.coder.json(value)
                case .merchantPurchaseData(let value): try Adyen.Webhooks.Transfers.MerchantPurchaseData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountHierarchyNotActive": .accountHierarchyNotActive
            case "amountLimitExceeded": .amountLimitExceeded
            case "approvalExpired": .approvalExpired
            case "approved": .approved
            case "avsDeclined": .avsDeclined
            case "balanceAccountTemporarilyBlockedByTransactionRule": .balanceAccountTemporarilyBlockedByTransactionRule
            case "blockCard": .blockCard
            case "callReferral": .callReferral
            case "cancelled": .cancelled
            case "captureCard": .captureCard
            case "cardExpired": .cardExpired
            case "cardholderAuthenticationRequired": .cardholderAuthenticationRequired
            case "cashbackAmountExceedsLimit": .cashbackAmountExceedsLimit
            case "cavvDeclined": .cavvDeclined
            case "contactlessFallback": .contactlessFallback
            case "contactlessLimitReached": .contactlessLimitReached
            case "counterpartyAccountBlocked": .counterpartyAccountBlocked
            case "counterpartyAccountClosed": .counterpartyAccountClosed
            case "counterpartyAccountNotFound": .counterpartyAccountNotFound
            case "counterpartyAddressRequired": .counterpartyAddressRequired
            case "counterpartyBankTimedOut": .counterpartyBankTimedOut
            case "counterpartyBankUnavailable": .counterpartyBankUnavailable
            case "cryptographicFailure": .cryptographicFailure
            case "cvcDeclined": .cvcDeclined
            case "declined": .declined
            case "declinedByBapValidation": .declinedByBapValidation
            case "declinedByTransactionRule": .declinedByTransactionRule
            case "declinedNonGeneric": .declinedNonGeneric
            case "directDebitNotSupported": .directDebitNotSupported
            case "doNotHonor": .doNotHonor
            case "domesticDebitTransactionNotAllowed": .domesticDebitTransactionNotAllowed
            case "duplicateTransmissionDetected": .duplicateTransmissionDetected
            case "error": .error
            case "formatError": .formatError
            case "fraud": .fraud
            case "fraudCancelled": .fraudCancelled
            case "honorWithId": .honorWithId
            case "internalTimeout": .internalTimeout
            case "invalidAccount": .invalidAccount
            case "invalidAmount": .invalidAmount
            case "invalidAuthorizationLifeCycle": .invalidAuthorizationLifeCycle
            case "invalidCard": .invalidCard
            case "invalidExpiryDate": .invalidExpiryDate
            case "invalidFromAccount": .invalidFromAccount
            case "invalidIssuer": .invalidIssuer
            case "invalidMerchant": .invalidMerchant
            case "invalidPin": .invalidPin
            case "invalidToAccount": .invalidToAccount
            case "invalidTransaction": .invalidTransaction
            case "issuerSuspectedFraud": .issuerSuspectedFraud
            case "lostCard": .lostCard
            case "mobilePinRequired": .mobilePinRequired
            case "noCheckingAccount": .noCheckingAccount
            case "noSavingsAccount": .noSavingsAccount
            case "not3dAuthenticated": .not3dAuthenticated
            case "notEnoughBalance": .notEnoughBalance
            case "notSubmitted": .notSubmitted
            case "notSupported": .notSupported
            case "partiallyApproved": .partiallyApproved
            case "pending": .pending
            case "pendingApproval": .pendingApproval
            case "pendingExecution": .pendingExecution
            case "pinNotChanged": .pinNotChanged
            case "pinRequired": .pinRequired
            case "pinTriesExceeded": .pinTriesExceeded
            case "pinValidationNotPossible": .pinValidationNotPossible
            case "purchaseAmountOnlyNoCashBack": .purchaseAmountOnlyNoCashBack
            case "refusedByCounterpartyBank": .refusedByCounterpartyBank
            case "refusedByCustomer": .refusedByCustomer
            case "restrictedCard": .restrictedCard
            case "revocationOfAuth": .revocationOfAuth
            case "routeNotFound": .routeNotFound
            case "scaAuthenticationRequired": .scaAuthenticationRequired
            case "scaFailed": .scaFailed
            case "schemeAdvice": .schemeAdvice
            case "securityViolation": .securityViolation
            case "shopperCancelled": .shopperCancelled
            case "stolenCard": .stolenCard
            case "threedsDynamicLinkingMismatch": .threedsDynamicLinkingMismatch
            case "transactionNotPermitted": .transactionNotPermitted
            case "transferInstrumentDoesNotExist": .transferInstrumentDoesNotExist
            case "unableToRouteTransaction": .unableToRouteTransaction
            case "unknown": .unknown
            case "withdrawalAmountExceeded": .withdrawalAmountExceeded
            case "withdrawalCountExceeded": .withdrawalCountExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountHierarchyNotActive: "accountHierarchyNotActive"
        case .amountLimitExceeded: "amountLimitExceeded"
        case .approvalExpired: "approvalExpired"
        case .approved: "approved"
        case .avsDeclined: "avsDeclined"
        case .balanceAccountTemporarilyBlockedByTransactionRule: "balanceAccountTemporarilyBlockedByTransactionRule"
        case .blockCard: "blockCard"
        case .callReferral: "callReferral"
        case .cancelled: "cancelled"
        case .captureCard: "captureCard"
        case .cardExpired: "cardExpired"
        case .cardholderAuthenticationRequired: "cardholderAuthenticationRequired"
        case .cashbackAmountExceedsLimit: "cashbackAmountExceedsLimit"
        case .cavvDeclined: "cavvDeclined"
        case .contactlessFallback: "contactlessFallback"
        case .contactlessLimitReached: "contactlessLimitReached"
        case .counterpartyAccountBlocked: "counterpartyAccountBlocked"
        case .counterpartyAccountClosed: "counterpartyAccountClosed"
        case .counterpartyAccountNotFound: "counterpartyAccountNotFound"
        case .counterpartyAddressRequired: "counterpartyAddressRequired"
        case .counterpartyBankTimedOut: "counterpartyBankTimedOut"
        case .counterpartyBankUnavailable: "counterpartyBankUnavailable"
        case .cryptographicFailure: "cryptographicFailure"
        case .cvcDeclined: "cvcDeclined"
        case .declined: "declined"
        case .declinedByBapValidation: "declinedByBapValidation"
        case .declinedByTransactionRule: "declinedByTransactionRule"
        case .declinedNonGeneric: "declinedNonGeneric"
        case .directDebitNotSupported: "directDebitNotSupported"
        case .doNotHonor: "doNotHonor"
        case .domesticDebitTransactionNotAllowed: "domesticDebitTransactionNotAllowed"
        case .duplicateTransmissionDetected: "duplicateTransmissionDetected"
        case .error: "error"
        case .formatError: "formatError"
        case .fraud: "fraud"
        case .fraudCancelled: "fraudCancelled"
        case .honorWithId: "honorWithId"
        case .internalTimeout: "internalTimeout"
        case .invalidAccount: "invalidAccount"
        case .invalidAmount: "invalidAmount"
        case .invalidAuthorizationLifeCycle: "invalidAuthorizationLifeCycle"
        case .invalidCard: "invalidCard"
        case .invalidExpiryDate: "invalidExpiryDate"
        case .invalidFromAccount: "invalidFromAccount"
        case .invalidIssuer: "invalidIssuer"
        case .invalidMerchant: "invalidMerchant"
        case .invalidPin: "invalidPin"
        case .invalidToAccount: "invalidToAccount"
        case .invalidTransaction: "invalidTransaction"
        case .issuerSuspectedFraud: "issuerSuspectedFraud"
        case .lostCard: "lostCard"
        case .mobilePinRequired: "mobilePinRequired"
        case .noCheckingAccount: "noCheckingAccount"
        case .noSavingsAccount: "noSavingsAccount"
        case .not3dAuthenticated: "not3dAuthenticated"
        case .notEnoughBalance: "notEnoughBalance"
        case .notSubmitted: "notSubmitted"
        case .notSupported: "notSupported"
        case .partiallyApproved: "partiallyApproved"
        case .pending: "pending"
        case .pendingApproval: "pendingApproval"
        case .pendingExecution: "pendingExecution"
        case .pinNotChanged: "pinNotChanged"
        case .pinRequired: "pinRequired"
        case .pinTriesExceeded: "pinTriesExceeded"
        case .pinValidationNotPossible: "pinValidationNotPossible"
        case .purchaseAmountOnlyNoCashBack: "purchaseAmountOnlyNoCashBack"
        case .refusedByCounterpartyBank: "refusedByCounterpartyBank"
        case .refusedByCustomer: "refusedByCustomer"
        case .restrictedCard: "restrictedCard"
        case .revocationOfAuth: "revocationOfAuth"
        case .routeNotFound: "routeNotFound"
        case .scaAuthenticationRequired: "scaAuthenticationRequired"
        case .scaFailed: "scaFailed"
        case .schemeAdvice: "schemeAdvice"
        case .securityViolation: "securityViolation"
        case .shopperCancelled: "shopperCancelled"
        case .stolenCard: "stolenCard"
        case .threedsDynamicLinkingMismatch: "threedsDynamicLinkingMismatch"
        case .transactionNotPermitted: "transactionNotPermitted"
        case .transferInstrumentDoesNotExist: "transferInstrumentDoesNotExist"
        case .unableToRouteTransaction: "unableToRouteTransaction"
        case .unknown: "unknown"
        case .withdrawalAmountExceeded: "withdrawalAmountExceeded"
        case .withdrawalCountExceeded: "withdrawalCountExceeded"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent.Status {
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

extension Adyen.Webhooks.Transfers.TransferEvent.TracingData {
    public static var coder: Adyen.Webhooks.Transfers.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ukFps") { return .ukFpsTracingData(try Adyen.Webhooks.Transfers.UKFpsTracingData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("usAch") { return .usAchTracingData(try Adyen.Webhooks.Transfers.USAchTracingData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ukFpsTracingData(let value): try Adyen.Webhooks.Transfers.UKFpsTracingData.coder.json(value)
                case .usAchTracingData(let value): try Adyen.Webhooks.Transfers.USAchTracingData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent.TrackingData {
    public static var coder: Adyen.Webhooks.Transfers.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("confirmation") { return .confirmationTrackingData(try Adyen.Webhooks.Transfers.ConfirmationTrackingData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("estimation") { return .estimationTrackingData(try Adyen.Webhooks.Transfers.EstimationTrackingData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("internalReview") { return .internalReviewTrackingData(try Adyen.Webhooks.Transfers.InternalReviewTrackingData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .confirmationTrackingData(let value): try Adyen.Webhooks.Transfers.ConfirmationTrackingData.coder.json(value)
                case .estimationTrackingData(let value): try Adyen.Webhooks.Transfers.EstimationTrackingData.coder.json(value)
                case .internalReviewTrackingData(let value): try Adyen.Webhooks.Transfers.InternalReviewTrackingData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accounting": .accounting
            case "tracing": .tracing
            case "tracking": .tracking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accounting: "accounting"
        case .tracing: "tracing"
        case .tracking: "tracking"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent {
    public enum EventsData: Hashable, Sendable, JSON.Coded {
        indirect case interchangeData(Adyen.Webhooks.Transfers.InterchangeData)
        indirect case issuingTransactionData(Adyen.Webhooks.Transfers.IssuingTransactionData)
        indirect case merchantPurchaseData(Adyen.Webhooks.Transfers.MerchantPurchaseData)
        case other(JSON)
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHierarchyNotActive
        case amountLimitExceeded
        case approvalExpired
        case approved
        case avsDeclined
        case balanceAccountTemporarilyBlockedByTransactionRule
        case blockCard
        case callReferral
        case cancelled
        case captureCard
        case cardExpired
        case cardholderAuthenticationRequired
        case cashbackAmountExceedsLimit
        case cavvDeclined
        case contactlessFallback
        case contactlessLimitReached
        case counterpartyAccountBlocked
        case counterpartyAccountClosed
        case counterpartyAccountNotFound
        case counterpartyAddressRequired
        case counterpartyBankTimedOut
        case counterpartyBankUnavailable
        case cryptographicFailure
        case cvcDeclined
        case declined
        case declinedByBapValidation
        case declinedByTransactionRule
        case declinedNonGeneric
        case directDebitNotSupported
        case doNotHonor
        case domesticDebitTransactionNotAllowed
        case duplicateTransmissionDetected
        case error
        case formatError
        case fraud
        case fraudCancelled
        case honorWithId
        case internalTimeout
        case invalidAccount
        case invalidAmount
        case invalidAuthorizationLifeCycle
        case invalidCard
        case invalidExpiryDate
        case invalidFromAccount
        case invalidIssuer
        case invalidMerchant
        case invalidPin
        case invalidToAccount
        case invalidTransaction
        case issuerSuspectedFraud
        case lostCard
        case mobilePinRequired
        case noCheckingAccount
        case noSavingsAccount
        case not3dAuthenticated
        case notEnoughBalance
        case notSubmitted
        case notSupported
        case partiallyApproved
        case pending
        case pendingApproval
        case pendingExecution
        case pinNotChanged
        case pinRequired
        case pinTriesExceeded
        case pinValidationNotPossible
        case purchaseAmountOnlyNoCashBack
        case refusedByCounterpartyBank
        case refusedByCustomer
        case restrictedCard
        case revocationOfAuth
        case routeNotFound
        case scaAuthenticationRequired
        case scaFailed
        case schemeAdvice
        case securityViolation
        case shopperCancelled
        case stolenCard
        case threedsDynamicLinkingMismatch
        case transactionNotPermitted
        case transferInstrumentDoesNotExist
        case unableToRouteTransaction
        case unknown
        case withdrawalAmountExceeded
        case withdrawalCountExceeded
        case other(String)
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent {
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

extension Adyen.Webhooks.Transfers.TransferEvent {
    public enum TracingData: Hashable, Sendable, JSON.Coded {
        indirect case ukFpsTracingData(Adyen.Webhooks.Transfers.UKFpsTracingData)
        indirect case usAchTracingData(Adyen.Webhooks.Transfers.USAchTracingData)
        case other(JSON)
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent {
    public enum TrackingData: Hashable, Sendable, JSON.Coded {
        indirect case confirmationTrackingData(Adyen.Webhooks.Transfers.ConfirmationTrackingData)
        indirect case estimationTrackingData(Adyen.Webhooks.Transfers.EstimationTrackingData)
        indirect case internalReviewTrackingData(Adyen.Webhooks.Transfers.InternalReviewTrackingData)
        case other(JSON)
    }
}

extension Adyen.Webhooks.Transfers.TransferEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accounting
        case tracing
        case tracking
        case other(String)
    }
}
