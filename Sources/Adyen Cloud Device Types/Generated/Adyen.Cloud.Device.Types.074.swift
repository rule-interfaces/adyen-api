import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredValueAccountID: Hashable, Sendable, JSON.Coded {
        @Named("StoredValueAccountType")
        public var storedValueAccountType: Adyen.Cloud.Device.StoredValueAccountID.StoredValueAccountType
        @Named("EntryMode")
        public var entryMode: [Adyen.Cloud.Device.StoredValueAccountID.EntryMode]
        @Named("IdentificationType")
        public var identificationType: Adyen.Cloud.Device.StoredValueAccountID.IdentificationType
        @Named("StoredValueID")
        public var storedValueId: String
        @Named("StoredValueProvider")
        public var storedValueProvider: String?
        @Named("OwnerName")
        public var ownerName: String?
        @Named("ExpiryDate")
        public var expiryDate: String?

        public init(
            storedValueAccountType: Adyen.Cloud.Device.StoredValueAccountID.StoredValueAccountType,
            entryMode: [Adyen.Cloud.Device.StoredValueAccountID.EntryMode],
            identificationType: Adyen.Cloud.Device.StoredValueAccountID.IdentificationType,
            storedValueId: String,
            storedValueProvider: String? = nil,
            ownerName: String? = nil,
            expiryDate: String? = nil
        ) {
            self.storedValueAccountType = storedValueAccountType
            self.entryMode = entryMode
            self.identificationType = identificationType
            self.storedValueId = storedValueId
            self.storedValueProvider = storedValueProvider
            self.ownerName = ownerName
            self.expiryDate = expiryDate
        }
    }
}

extension Adyen.Cloud.Device.StoredValueAccountID.StoredValueAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GiftCard": .giftCard
            case "PhoneCard": .phoneCard
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .giftCard: "GiftCard"
        case .phoneCard: "PhoneCard"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Cloud.Device.StoredValueAccountID.EntryMode {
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

extension Adyen.Cloud.Device.StoredValueAccountID.IdentificationType {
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

extension Adyen.Cloud.Device.StoredValueAccountID {
    public enum StoredValueAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case giftCard
        case phoneCard
        case other
        case otherValue(String)
    }
}

extension Adyen.Cloud.Device.StoredValueAccountID {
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

extension Adyen.Cloud.Device.StoredValueAccountID {
    public enum IdentificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pan
        case isoTrack2
        case barCode
        case accountNumber
        case phoneNumber
        case other(String)
    }
}
