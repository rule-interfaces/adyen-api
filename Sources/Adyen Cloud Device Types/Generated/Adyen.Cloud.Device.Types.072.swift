import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionConditions: Hashable, Sendable, JSON.Coded {
        @Named("AllowedPaymentBrand")
        public var allowedPaymentBrand: [String]?
        @Named("AcquirerID")
        public var acquirerId: [String]?
        @Named("DebitPreferredFlag")
        public var debitPreferredFlag: Bool?
        @Named("AllowedLoyaltyBrand")
        public var allowedLoyaltyBrand: [String]?
        @Named("LoyaltyHandling")
        public var loyaltyHandling: Adyen.Cloud.Device.TransactionConditions.LoyaltyHandling?
        @Named("CustomerLanguage")
        public var customerLanguage: String?
        @Named("ForceOnlineFlag")
        public var forceOnlineFlag: Bool?
        @Named("ForceEntryMode")
        public var forceEntryMode: [Adyen.Cloud.Device.TransactionConditions.ForceEntryMode]?
        @Named("MerchantCategoryCode")
        public var merchantCategoryCode: String?

        public init(
            allowedPaymentBrand: [String]? = nil,
            acquirerId: [String]? = nil,
            debitPreferredFlag: Bool? = nil,
            allowedLoyaltyBrand: [String]? = nil,
            loyaltyHandling: Adyen.Cloud.Device.TransactionConditions.LoyaltyHandling? = nil,
            customerLanguage: String? = nil,
            forceOnlineFlag: Bool? = nil,
            forceEntryMode: [Adyen.Cloud.Device.TransactionConditions.ForceEntryMode]? = nil,
            merchantCategoryCode: String? = nil
        ) {
            self.allowedPaymentBrand = allowedPaymentBrand
            self.acquirerId = acquirerId
            self.debitPreferredFlag = debitPreferredFlag
            self.allowedLoyaltyBrand = allowedLoyaltyBrand
            self.loyaltyHandling = loyaltyHandling
            self.customerLanguage = customerLanguage
            self.forceOnlineFlag = forceOnlineFlag
            self.forceEntryMode = forceEntryMode
            self.merchantCategoryCode = merchantCategoryCode
        }
    }
}

extension Adyen.Cloud.Device.TransactionConditions.LoyaltyHandling {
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

extension Adyen.Cloud.Device.TransactionConditions.ForceEntryMode {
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

extension Adyen.Cloud.Device.TransactionConditions {
    public enum LoyaltyHandling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case forbidden
        case processed
        case allowed
        case proposed
        case required
        case other(String)
    }
}

extension Adyen.Cloud.Device.TransactionConditions {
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
