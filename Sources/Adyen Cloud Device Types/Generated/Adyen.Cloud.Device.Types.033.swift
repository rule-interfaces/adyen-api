import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardAcquisitionTransaction: Hashable, Sendable, JSON.Coded {
        @Named("AllowedPaymentBrand")
        public var allowedPaymentBrand: [String]?
        @Named("AllowedLoyaltyBrand")
        public var allowedLoyaltyBrand: [String]?
        @Named("LoyaltyHandling")
        public var loyaltyHandling: Adyen.Cloud.Device.CardAcquisitionTransaction.LoyaltyHandling?
        @Named("CustomerLanguage")
        public var customerLanguage: String?
        @Named("ForceEntryMode")
        public var forceEntryMode: [Adyen.Cloud.Device.CardAcquisitionTransaction.ForceEntryMode]?
        @Named("ForceCustomerSelectionFlag")
        public var forceCustomerSelectionFlag: Bool?
        @Named("TotalAmount")
        public var totalAmount: JSON.Decimal?
        @Named("PaymentType")
        public var paymentType: Adyen.Cloud.Device.CardAcquisitionTransaction.PaymentType?
        @Named("CashBackFlag")
        public var cashBackFlag: Bool?

        public init(
            allowedPaymentBrand: [String]? = nil,
            allowedLoyaltyBrand: [String]? = nil,
            loyaltyHandling: Adyen.Cloud.Device.CardAcquisitionTransaction.LoyaltyHandling? = nil,
            customerLanguage: String? = nil,
            forceEntryMode: [Adyen.Cloud.Device.CardAcquisitionTransaction.ForceEntryMode]? = nil,
            forceCustomerSelectionFlag: Bool? = nil,
            totalAmount: JSON.Decimal? = nil,
            paymentType: Adyen.Cloud.Device.CardAcquisitionTransaction.PaymentType? = nil,
            cashBackFlag: Bool? = nil
        ) {
            self.allowedPaymentBrand = allowedPaymentBrand
            self.allowedLoyaltyBrand = allowedLoyaltyBrand
            self.loyaltyHandling = loyaltyHandling
            self.customerLanguage = customerLanguage
            self.forceEntryMode = forceEntryMode
            self.forceCustomerSelectionFlag = forceCustomerSelectionFlag
            self.totalAmount = totalAmount
            self.paymentType = paymentType
            self.cashBackFlag = cashBackFlag
        }
    }
}

extension Adyen.Cloud.Device.CardAcquisitionTransaction.LoyaltyHandling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Forbidden": .forbidden
            case "Processed": .processed
            case "Allowed": .allowed
            case "Proposed": .proposed
            case "Required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .forbidden: "Forbidden"
        case .processed: "Processed"
        case .allowed: "Allowed"
        case .proposed: "Proposed"
        case .required: "Required"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.CardAcquisitionTransaction.ForceEntryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RFID": .rfid
            case "Keyed": .keyed
            case "Manual": .manual
            case "File": .file
            case "Scanned": .scanned
            case "MagStripe": .magStripe
            case "ICC": .icc
            case "SynchronousICC": .synchronousIcc
            case "Tapped": .tapped
            case "Contactless": .contactless
            case "CheckReader": .checkReader
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rfid: "RFID"
        case .keyed: "Keyed"
        case .manual: "Manual"
        case .file: "File"
        case .scanned: "Scanned"
        case .magStripe: "MagStripe"
        case .icc: "ICC"
        case .synchronousIcc: "SynchronousICC"
        case .tapped: "Tapped"
        case .contactless: "Contactless"
        case .checkReader: "CheckReader"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.CardAcquisitionTransaction.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Normal": .normal
            case "Refund": .refund
            case "OneTimeReservation": .oneTimeReservation
            case "FirstReservation": .firstReservation
            case "UpdateReservation": .updateReservation
            case "Completion": .completion
            case "CashAdvance": .cashAdvance
            case "CashDeposit": .cashDeposit
            case "Recurring": .recurring
            case "Instalment": .instalment
            case "IssuerInstalment": .issuerInstalment
            case "PaidOut": .paidOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "Normal"
        case .refund: "Refund"
        case .oneTimeReservation: "OneTimeReservation"
        case .firstReservation: "FirstReservation"
        case .updateReservation: "UpdateReservation"
        case .completion: "Completion"
        case .cashAdvance: "CashAdvance"
        case .cashDeposit: "CashDeposit"
        case .recurring: "Recurring"
        case .instalment: "Instalment"
        case .issuerInstalment: "IssuerInstalment"
        case .paidOut: "PaidOut"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.CardAcquisitionTransaction {
    public enum LoyaltyHandling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case forbidden
        case processed
        case allowed
        case proposed
        case required
        case other(String)
    }
}

extension Adyen.Cloud.Device.CardAcquisitionTransaction {
    public enum ForceEntryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rfid
        case keyed
        case manual
        case file
        case scanned
        case magStripe
        case icc
        case synchronousIcc
        case tapped
        case contactless
        case checkReader
        case other(String)
    }
}

extension Adyen.Cloud.Device.CardAcquisitionTransaction {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case refund
        case oneTimeReservation
        case firstReservation
        case updateReservation
        case completion
        case cashAdvance
        case cashDeposit
        case recurring
        case instalment
        case issuerInstalment
        case paidOut
        case other(String)
    }
}
