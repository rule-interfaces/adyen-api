import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferNotificationData: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Accounting.Amount
        public var category: Adyen.Webhooks.Accounting.TransferNotificationData.Category
        public var status: Adyen.Webhooks.Accounting.TransferNotificationData.Status
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Accounting.ResourceReference?
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Webhooks.Accounting.ResourceReference?
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        public var balances: [Adyen.Webhooks.Accounting.BalanceMutation]?
        public var counterparty: Adyen.Webhooks.Accounting.CounterpartyV3?
        public var description: String?
        public var direction: Adyen.Webhooks.Accounting.TransferNotificationData.Direction?
        public var events: [Adyen.Webhooks.Accounting.TransferEvent]?
        public var id: String?
        @Named("modificationMerchantReference")
        public var modificationMerchantReference: String?
        @Named("modificationPspReference")
        public var modificationPspReference: String?
        @Named("panEntryMode")
        public var panEntryMode: Adyen.Webhooks.Accounting.TransferNotificationData.PanEntryMode?
        @Named("paymentInstrument")
        public var paymentInstrument: Adyen.Webhooks.Accounting.PaymentInstrument?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        @Named("paymentMerchantReference")
        public var paymentMerchantReference: String?
        public var priority: Adyen.Webhooks.Accounting.TransferNotificationData.Priority?
        @Named("processingType")
        public var processingType: Adyen.Webhooks.Accounting.TransferNotificationData.ProcessingType?
        @Named("pspPaymentReference")
        public var pspPaymentReference: String?
        public var reason: Adyen.Webhooks.Accounting.TransferNotificationData.Reason?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        @Named("relayedAuthorisationData")
        public var relayedAuthorisationData: Adyen.Webhooks.Accounting.RelayedAuthorisationData2?
        @Named("sequenceNumber")
        public var sequenceNumber: Int32?
        public var tracking: Adyen.Webhooks.Accounting.TransferNotificationTransferTracking?
        @Named("transactionId")
        public var transactionId: String?
        @Named("transactionRulesResult")
        public var transactionRulesResult: Adyen.Webhooks.Accounting.TransactionRulesResult?
        public var type: Adyen.Webhooks.Accounting.TransferNotificationData.TypeValue?
        @Named("validationFacts")
        public var validationFacts: [Adyen.Webhooks.Accounting.TransferNotificationValidationFact]?

        @inline(never)
        public init(
            amount: Adyen.Webhooks.Accounting.Amount,
            category: Adyen.Webhooks.Accounting.TransferNotificationData.Category,
            status: Adyen.Webhooks.Accounting.TransferNotificationData.Status,
            accountHolder: Adyen.Webhooks.Accounting.ResourceReference? = nil,
            balanceAccount: Adyen.Webhooks.Accounting.ResourceReference? = nil,
            balanceAccountId: String? = nil,
            balances: [Adyen.Webhooks.Accounting.BalanceMutation]? = nil,
            counterparty: Adyen.Webhooks.Accounting.CounterpartyV3? = nil,
            description: String? = nil,
            direction: Adyen.Webhooks.Accounting.TransferNotificationData.Direction? = nil,
            events: [Adyen.Webhooks.Accounting.TransferEvent]? = nil,
            id: String? = nil,
            modificationMerchantReference: String? = nil,
            modificationPspReference: String? = nil,
            panEntryMode: Adyen.Webhooks.Accounting.TransferNotificationData.PanEntryMode? = nil,
            paymentInstrument: Adyen.Webhooks.Accounting.PaymentInstrument? = nil,
            paymentInstrumentId: String? = nil,
            paymentMerchantReference: String? = nil,
            priority: Adyen.Webhooks.Accounting.TransferNotificationData.Priority? = nil,
            processingType: Adyen.Webhooks.Accounting.TransferNotificationData.ProcessingType? = nil,
            pspPaymentReference: String? = nil,
            reason: Adyen.Webhooks.Accounting.TransferNotificationData.Reason? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            relayedAuthorisationData: Adyen.Webhooks.Accounting.RelayedAuthorisationData2? = nil,
            sequenceNumber: Int32? = nil,
            tracking: Adyen.Webhooks.Accounting.TransferNotificationTransferTracking? = nil,
            transactionId: String? = nil,
            transactionRulesResult: Adyen.Webhooks.Accounting.TransactionRulesResult? = nil,
            type: Adyen.Webhooks.Accounting.TransferNotificationData.TypeValue? = nil,
            validationFacts: [Adyen.Webhooks.Accounting.TransferNotificationValidationFact]? = nil
        ) {
            self.amount = amount
            self.category = category
            self.status = status
            self.accountHolder = accountHolder
            self.balanceAccount = balanceAccount
            self.balanceAccountId = balanceAccountId
            self.balances = balances
            self.counterparty = counterparty
            self.description = description
            self.direction = direction
            self.events = events
            self.id = id
            self.modificationMerchantReference = modificationMerchantReference
            self.modificationPspReference = modificationPspReference
            self.panEntryMode = panEntryMode
            self.paymentInstrument = paymentInstrument
            self.paymentInstrumentId = paymentInstrumentId
            self.paymentMerchantReference = paymentMerchantReference
            self.priority = priority
            self.processingType = processingType
            self.pspPaymentReference = pspPaymentReference
            self.reason = reason
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.relayedAuthorisationData = relayedAuthorisationData
            self.sequenceNumber = sequenceNumber
            self.tracking = tracking
            self.transactionId = transactionId
            self.transactionRulesResult = transactionRulesResult
            self.type = type
            self.validationFacts = validationFacts
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank": .bank
            case "internal": .`internal`
            case "issuedCard": .issuedCard
            case "platformPayment": .platformPayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "bank"
        case .`internal`: "internal"
        case .issuedCard: "issuedCard"
        case .platformPayment: "platformPayment"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData.Direction {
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

extension Adyen.Webhooks.Accounting.TransferNotificationData.PanEntryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chip": .chip
            case "cof": .cof
            case "contactless": .contactless
            case "ecommerce": .ecommerce
            case "magstripe": .magstripe
            case "manual": .manual
            case "token": .token
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chip: "chip"
        case .cof: "cof"
        case .contactless: "contactless"
        case .ecommerce: "ecommerce"
        case .magstripe: "magstripe"
        case .manual: "manual"
        case .token: "token"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "crossBorder": .crossBorder
            case "directDebit": .directDebit
            case "fast": .fast
            case "instant": .instant
            case "regular": .regular
            case "wire": .wire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossBorder: "crossBorder"
        case .directDebit: "directDebit"
        case .fast: "fast"
        case .instant: "instant"
        case .regular: "regular"
        case .wire: "wire"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData.ProcessingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atmWithdraw": .atmWithdraw
            case "balanceInquiry": .balanceInquiry
            case "ecommerce": .ecommerce
            case "moto": .moto
            case "pos": .pos
            case "purchaseWithCashback": .purchaseWithCashback
            case "recurring": .recurring
            case "token": .token
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmWithdraw: "atmWithdraw"
        case .balanceInquiry: "balanceInquiry"
        case .ecommerce: "ecommerce"
        case .moto: "moto"
        case .pos: "pos"
        case .purchaseWithCashback: "purchaseWithCashback"
        case .recurring: "recurring"
        case .token: "token"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData.Reason {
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

extension Adyen.Webhooks.Accounting.TransferNotificationData.Status {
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

extension Adyen.Webhooks.Accounting.TransferNotificationData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atmWithdrawal": .atmWithdrawal
            case "atmWithdrawalReversal": .atmWithdrawalReversal
            case "balanceAdjustment": .balanceAdjustment
            case "balanceRollover": .balanceRollover
            case "bankTransfer": .bankTransfer
            case "capture": .capture
            case "captureReversal": .captureReversal
            case "chargeback": .chargeback
            case "chargebackReversal": .chargebackReversal
            case "depositCorrection": .depositCorrection
            case "fee": .fee
            case "grant": .grant
            case "installment": .installment
            case "installmentReversal": .installmentReversal
            case "internalTransfer": .internalTransfer
            case "invoiceDeduction": .invoiceDeduction
            case "leftover": .leftover
            case "manualCorrection": .manualCorrection
            case "miscCost": .miscCost
            case "payment": .payment
            case "paymentCost": .paymentCost
            case "refund": .refund
            case "refundReversal": .refundReversal
            case "repayment": .repayment
            case "reserveAdjustment": .reserveAdjustment
            case "secondChargeback": .secondChargeback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmWithdrawal: "atmWithdrawal"
        case .atmWithdrawalReversal: "atmWithdrawalReversal"
        case .balanceAdjustment: "balanceAdjustment"
        case .balanceRollover: "balanceRollover"
        case .bankTransfer: "bankTransfer"
        case .capture: "capture"
        case .captureReversal: "captureReversal"
        case .chargeback: "chargeback"
        case .chargebackReversal: "chargebackReversal"
        case .depositCorrection: "depositCorrection"
        case .fee: "fee"
        case .grant: "grant"
        case .installment: "installment"
        case .installmentReversal: "installmentReversal"
        case .internalTransfer: "internalTransfer"
        case .invoiceDeduction: "invoiceDeduction"
        case .leftover: "leftover"
        case .manualCorrection: "manualCorrection"
        case .miscCost: "miscCost"
        case .payment: "payment"
        case .paymentCost: "paymentCost"
        case .refund: "refund"
        case .refundReversal: "refundReversal"
        case .repayment: "repayment"
        case .reserveAdjustment: "reserveAdjustment"
        case .secondChargeback: "secondChargeback"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case `internal`
        case issuedCard
        case platformPayment
        case other(String)
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incoming
        case outgoing
        case other(String)
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData {
    public enum PanEntryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chip
        case cof
        case contactless
        case ecommerce
        case magstripe
        case manual
        case token
        case other(String)
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossBorder
        case directDebit
        case fast
        case instant
        case regular
        case wire
        case other(String)
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmWithdraw
        case balanceInquiry
        case ecommerce
        case moto
        case pos
        case purchaseWithCashback
        case recurring
        case token
        case other(String)
    }
}

extension Adyen.Webhooks.Accounting.TransferNotificationData {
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

extension Adyen.Webhooks.Accounting.TransferNotificationData {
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

extension Adyen.Webhooks.Accounting.TransferNotificationData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmWithdrawal
        case atmWithdrawalReversal
        case balanceAdjustment
        case balanceRollover
        case bankTransfer
        case capture
        case captureReversal
        case chargeback
        case chargebackReversal
        case depositCorrection
        case fee
        case grant
        case installment
        case installmentReversal
        case internalTransfer
        case invoiceDeduction
        case leftover
        case manualCorrection
        case miscCost
        case payment
        case paymentCost
        case refund
        case refundReversal
        case repayment
        case reserveAdjustment
        case secondChargeback
        case other(String)
    }
}
