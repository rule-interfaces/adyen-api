import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyAccountID: Hashable, Sendable, JSON.Coded {
        @Named("EntryMode")
        public var entryMode: [Adyen.Cloud.Device.LoyaltyAccountID.EntryMode]
        @Named("IdentificationType")
        public var identificationType: Adyen.Cloud.Device.LoyaltyAccountID.IdentificationType
        @Named("LoyaltyID")
        public var loyaltyId: String
        @Named("IdentificationSupport")
        public var identificationSupport: Adyen.Cloud.Device.LoyaltyAccountID.IdentificationSupport?

        public init(
            entryMode: [Adyen.Cloud.Device.LoyaltyAccountID.EntryMode],
            identificationType: Adyen.Cloud.Device.LoyaltyAccountID.IdentificationType,
            loyaltyId: String,
            identificationSupport: Adyen.Cloud.Device.LoyaltyAccountID.IdentificationSupport? = nil
        ) {
            self.entryMode = entryMode
            self.identificationType = identificationType
            self.loyaltyId = loyaltyId
            self.identificationSupport = identificationSupport
        }
    }
}

extension Adyen.Cloud.Device.LoyaltyAccountID.EntryMode {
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
            case "Mobile": .mobile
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
        case .mobile: "Mobile"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.LoyaltyAccountID.IdentificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAN": .pan
            case "ISOTrack2": .isoTrack2
            case "BarCode": .barCode
            case "AccountNumber": .accountNumber
            case "PhoneNumber": .phoneNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pan: "PAN"
        case .isoTrack2: "ISOTrack2"
        case .barCode: "BarCode"
        case .accountNumber: "AccountNumber"
        case .phoneNumber: "PhoneNumber"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.LoyaltyAccountID.IdentificationSupport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NoCard": .noCard
            case "LoyaltyCard": .loyaltyCard
            case "HybridCard": .hybridCard
            case "LinkedCard": .linkedCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noCard: "NoCard"
        case .loyaltyCard: "LoyaltyCard"
        case .hybridCard: "HybridCard"
        case .linkedCard: "LinkedCard"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.LoyaltyAccountID {
    public enum EntryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case mobile
        case other(String)
    }
}

extension Adyen.Cloud.Device.LoyaltyAccountID {
    public enum IdentificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pan
        case isoTrack2
        case barCode
        case accountNumber
        case phoneNumber
        case other(String)
    }
}

extension Adyen.Cloud.Device.LoyaltyAccountID {
    public enum IdentificationSupport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noCard
        case loyaltyCard
        case hybridCard
        case linkedCard
        case other(String)
    }
}
