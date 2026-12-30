public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferData: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Transfers.Amount
        public var category: Adyen.Webhooks.Transfers.TransferData.Category
        public var status: Adyen.Webhooks.Transfers.TransferData.Status
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Transfers.ResourceReference?
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Webhooks.Transfers.ResourceReference?
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var balances: [Adyen.Webhooks.Transfers.BalanceMutation]?
        @Named("categoryData")
        public var categoryData: Adyen.Webhooks.Transfers.TransferData.CategoryData?
        public var counterparty: Adyen.Webhooks.Transfers.TransferNotificationCounterParty?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("directDebitInformation")
        public var directDebitInformation: Adyen.Webhooks.Transfers.DirectDebitInformation?
        public var direction: Adyen.Webhooks.Transfers.TransferData.Direction?
        @Named("eventId")
        public var eventId: String?
        public var events: [Adyen.Webhooks.Transfers.TransferEvent]?
        @Named("executionDate")
        public var executionDate: Adyen.Webhooks.Transfers.ExecutionDate?
        @Named("externalReason")
        public var externalReason: Adyen.Webhooks.Transfers.ExternalReason?
        public var id: String?
        @Named("networkReason")
        public var networkReason: Adyen.Webhooks.Transfers.NetworkReason?
        @Named("paymentInstrument")
        public var paymentInstrument: Adyen.Webhooks.Transfers.PaymentInstrument?
        public var reason: Adyen.Webhooks.Transfers.TransferData.Reason?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var review: Adyen.Webhooks.Transfers.TransferReview?
        @Named("sequenceNumber")
        public var sequenceNumber: Int32?
        public var tracing: Adyen.Webhooks.Transfers.TransferData.Tracing?
        public var tracking: Adyen.Webhooks.Transfers.TransferData.Tracking?
        @Named("transactionRulesResult")
        public var transactionRulesResult: Adyen.Webhooks.Transfers.TransactionRulesResult?
        public var type: Adyen.Webhooks.Transfers.TransferData.TypeValue?
        @Named("ultimateParty")
        public var ultimateParty: Adyen.Webhooks.Transfers.UltimatePartyIdentification?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            amount: Adyen.Webhooks.Transfers.Amount,
            category: Adyen.Webhooks.Transfers.TransferData.Category,
            status: Adyen.Webhooks.Transfers.TransferData.Status,
            accountHolder: Adyen.Webhooks.Transfers.ResourceReference? = nil,
            balanceAccount: Adyen.Webhooks.Transfers.ResourceReference? = nil,
            balancePlatform: String? = nil,
            balances: [Adyen.Webhooks.Transfers.BalanceMutation]? = nil,
            categoryData: Adyen.Webhooks.Transfers.TransferData.CategoryData? = nil,
            counterparty: Adyen.Webhooks.Transfers.TransferNotificationCounterParty? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            directDebitInformation: Adyen.Webhooks.Transfers.DirectDebitInformation? = nil,
            direction: Adyen.Webhooks.Transfers.TransferData.Direction? = nil,
            eventId: String? = nil,
            events: [Adyen.Webhooks.Transfers.TransferEvent]? = nil,
            executionDate: Adyen.Webhooks.Transfers.ExecutionDate? = nil,
            externalReason: Adyen.Webhooks.Transfers.ExternalReason? = nil,
            id: String? = nil,
            networkReason: Adyen.Webhooks.Transfers.NetworkReason? = nil,
            paymentInstrument: Adyen.Webhooks.Transfers.PaymentInstrument? = nil,
            reason: Adyen.Webhooks.Transfers.TransferData.Reason? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            review: Adyen.Webhooks.Transfers.TransferReview? = nil,
            sequenceNumber: Int32? = nil,
            tracing: Adyen.Webhooks.Transfers.TransferData.Tracing? = nil,
            tracking: Adyen.Webhooks.Transfers.TransferData.Tracking? = nil,
            transactionRulesResult: Adyen.Webhooks.Transfers.TransactionRulesResult? = nil,
            type: Adyen.Webhooks.Transfers.TransferData.TypeValue? = nil,
            ultimateParty: Adyen.Webhooks.Transfers.UltimatePartyIdentification? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.amount = amount
            self.category = category
            self.status = status
            self.accountHolder = accountHolder
            self.balanceAccount = balanceAccount
            self.balancePlatform = balancePlatform
            self.balances = balances
            self.categoryData = categoryData
            self.counterparty = counterparty
            self.createdAt = createdAt
            self.creationDate = creationDate
            self.description = description
            self.directDebitInformation = directDebitInformation
            self.direction = direction
            self.eventId = eventId
            self.events = events
            self.executionDate = executionDate
            self.externalReason = externalReason
            self.id = id
            self.networkReason = networkReason
            self.paymentInstrument = paymentInstrument
            self.reason = reason
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.review = review
            self.sequenceNumber = sequenceNumber
            self.tracing = tracing
            self.tracking = tracking
            self.transactionRulesResult = transactionRulesResult
            self.type = type
            self.ultimateParty = ultimateParty
            self.updatedAt = updatedAt
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferData.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank": .bank
            case "card": .card
            case "grants": .grants
            case "interest": .interest
            case "internal": .`internal`
            case "issuedCard": .issuedCard
            case "platformPayment": .platformPayment
            case "topUp": .topUp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "bank"
        case .card: "card"
        case .grants: "grants"
        case .interest: "interest"
        case .`internal`: "internal"
        case .issuedCard: "issuedCard"
        case .platformPayment: "platformPayment"
        case .topUp: "topUp"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferData.CategoryData {
    public static var coder: Adyen.Webhooks.Transfers.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("bank") { return .bankCategoryData(try Adyen.Webhooks.Transfers.BankCategoryData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("internal") { return .internalCategoryData(try Adyen.Webhooks.Transfers.InternalCategoryData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("issuedCard") { return .issuedCard(try Adyen.Webhooks.Transfers.IssuedCard.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("platformPayment") { return .platformPayment(try Adyen.Webhooks.Transfers.PlatformPayment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bankCategoryData(let value): try Adyen.Webhooks.Transfers.BankCategoryData.coder.json(value)
                case .internalCategoryData(let value): try Adyen.Webhooks.Transfers.InternalCategoryData.coder.json(value)
                case .issuedCard(let value): try Adyen.Webhooks.Transfers.IssuedCard.coder.json(value)
                case .platformPayment(let value): try Adyen.Webhooks.Transfers.PlatformPayment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Webhooks.Transfers.TransferData.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incoming": .incoming
            case "outgoing": .outgoing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incoming: "incoming"
        case .outgoing: "outgoing"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferData.Reason {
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

extension Adyen.Webhooks.Transfers.TransferData.Status {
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

extension Adyen.Webhooks.Transfers.TransferData.Tracing {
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

extension Adyen.Webhooks.Transfers.TransferData.Tracking {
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

extension Adyen.Webhooks.Transfers.TransferData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment": .payment
            case "capture": .capture
            case "captureReversal": .captureReversal
            case "refund": .refund
            case "refundReversal": .refundReversal
            case "chargeback": .chargeback
            case "chargebackCorrection": .chargebackCorrection
            case "chargebackReversal": .chargebackReversal
            case "chargebackReversalCorrection": .chargebackReversalCorrection
            case "secondChargeback": .secondChargeback
            case "secondChargebackCorrection": .secondChargebackCorrection
            case "atmWithdrawal": .atmWithdrawal
            case "atmWithdrawalReversal": .atmWithdrawalReversal
            case "internalTransfer": .internalTransfer
            case "internalDirectDebit": .internalDirectDebit
            case "manualCorrection": .manualCorrection
            case "invoiceDeduction": .invoiceDeduction
            case "depositCorrection": .depositCorrection
            case "reserveAdjustment": .reserveAdjustment
            case "bankTransfer": .bankTransfer
            case "bankDirectDebit": .bankDirectDebit
            case "cardTransfer": .cardTransfer
            case "miscCost": .miscCost
            case "paymentCost": .paymentCost
            case "fee": .fee
            case "leftover": .leftover
            case "grant": .grant
            case "capitalFundsCollection": .capitalFundsCollection
            case "cashOutInstruction": .cashOutInstruction
            case "cashoutFee": .cashoutFee
            case "cashoutRepayment": .cashoutRepayment
            case "cashoutFunding": .cashoutFunding
            case "repayment": .repayment
            case "installment": .installment
            case "installmentReversal": .installmentReversal
            case "balanceAdjustment": .balanceAdjustment
            case "balanceRollover": .balanceRollover
            case "balanceMigration": .balanceMigration
            case "interestPayout": .interestPayout
            case "fxSell": .fxSell
            case "fxBuy": .fxBuy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payment: "payment"
        case .capture: "capture"
        case .captureReversal: "captureReversal"
        case .refund: "refund"
        case .refundReversal: "refundReversal"
        case .chargeback: "chargeback"
        case .chargebackCorrection: "chargebackCorrection"
        case .chargebackReversal: "chargebackReversal"
        case .chargebackReversalCorrection: "chargebackReversalCorrection"
        case .secondChargeback: "secondChargeback"
        case .secondChargebackCorrection: "secondChargebackCorrection"
        case .atmWithdrawal: "atmWithdrawal"
        case .atmWithdrawalReversal: "atmWithdrawalReversal"
        case .internalTransfer: "internalTransfer"
        case .internalDirectDebit: "internalDirectDebit"
        case .manualCorrection: "manualCorrection"
        case .invoiceDeduction: "invoiceDeduction"
        case .depositCorrection: "depositCorrection"
        case .reserveAdjustment: "reserveAdjustment"
        case .bankTransfer: "bankTransfer"
        case .bankDirectDebit: "bankDirectDebit"
        case .cardTransfer: "cardTransfer"
        case .miscCost: "miscCost"
        case .paymentCost: "paymentCost"
        case .fee: "fee"
        case .leftover: "leftover"
        case .grant: "grant"
        case .capitalFundsCollection: "capitalFundsCollection"
        case .cashOutInstruction: "cashOutInstruction"
        case .cashoutFee: "cashoutFee"
        case .cashoutRepayment: "cashoutRepayment"
        case .cashoutFunding: "cashoutFunding"
        case .repayment: "repayment"
        case .installment: "installment"
        case .installmentReversal: "installmentReversal"
        case .balanceAdjustment: "balanceAdjustment"
        case .balanceRollover: "balanceRollover"
        case .balanceMigration: "balanceMigration"
        case .interestPayout: "interestPayout"
        case .fxSell: "fxSell"
        case .fxBuy: "fxBuy"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.TransferData {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case card
        case grants
        case interest
        case `internal`
        case issuedCard
        case platformPayment
        case topUp
        case other(String)
    }
}

extension Adyen.Webhooks.Transfers.TransferData {
    public enum CategoryData: Hashable, Sendable, JSON.Coded {
        indirect case bankCategoryData(Adyen.Webhooks.Transfers.BankCategoryData)
        indirect case internalCategoryData(Adyen.Webhooks.Transfers.InternalCategoryData)
        indirect case issuedCard(Adyen.Webhooks.Transfers.IssuedCard)
        indirect case platformPayment(Adyen.Webhooks.Transfers.PlatformPayment)
        case other(JSON)
    }
}

extension Adyen.Webhooks.Transfers.TransferData {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incoming
        case outgoing
        case other(String)
    }
}

extension Adyen.Webhooks.Transfers.TransferData {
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

extension Adyen.Webhooks.Transfers.TransferData {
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

extension Adyen.Webhooks.Transfers.TransferData {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case ukFpsTracingData(Adyen.Webhooks.Transfers.UKFpsTracingData)
        indirect case usAchTracingData(Adyen.Webhooks.Transfers.USAchTracingData)
        case other(JSON)
    }
}

extension Adyen.Webhooks.Transfers.TransferData {
    public enum Tracking: Hashable, Sendable, JSON.Coded {
        indirect case confirmationTrackingData(Adyen.Webhooks.Transfers.ConfirmationTrackingData)
        indirect case estimationTrackingData(Adyen.Webhooks.Transfers.EstimationTrackingData)
        indirect case internalReviewTrackingData(Adyen.Webhooks.Transfers.InternalReviewTrackingData)
        case other(JSON)
    }
}

extension Adyen.Webhooks.Transfers.TransferData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payment
        case capture
        case captureReversal
        case refund
        case refundReversal
        case chargeback
        case chargebackCorrection
        case chargebackReversal
        case chargebackReversalCorrection
        case secondChargeback
        case secondChargebackCorrection
        case atmWithdrawal
        case atmWithdrawalReversal
        case internalTransfer
        case internalDirectDebit
        case manualCorrection
        case invoiceDeduction
        case depositCorrection
        case reserveAdjustment
        case bankTransfer
        case bankDirectDebit
        case cardTransfer
        case miscCost
        case paymentCost
        case fee
        case leftover
        case grant
        case capitalFundsCollection
        case cashOutInstruction
        case cashoutFee
        case cashoutRepayment
        case cashoutFunding
        case repayment
        case installment
        case installmentReversal
        case balanceAdjustment
        case balanceRollover
        case balanceMigration
        case interestPayout
        case fxSell
        case fxBuy
        case other(String)
    }
}
