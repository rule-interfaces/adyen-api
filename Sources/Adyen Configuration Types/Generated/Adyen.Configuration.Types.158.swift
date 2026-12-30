public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationListing: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("entityId")
        public var entityId: String
        @Named("entityType")
        public var entityType: Adyen.Configuration.AssociationListing.EntityType
        @Named("scaDeviceId")
        public var scaDeviceId: String
        @Named("scaDeviceType")
        public var scaDeviceType: Adyen.Configuration.AssociationListing.ScaDeviceType
        public var status: Adyen.Configuration.AssociationListing.Status
        @Named("scaDeviceName")
        public var scaDeviceName: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entityId: String,
            entityType: Adyen.Configuration.AssociationListing.EntityType,
            scaDeviceId: String,
            scaDeviceType: Adyen.Configuration.AssociationListing.ScaDeviceType,
            status: Adyen.Configuration.AssociationListing.Status,
            scaDeviceName: String? = nil
        ) {
            self.createdAt = createdAt
            self.entityId = entityId
            self.entityType = entityType
            self.scaDeviceId = scaDeviceId
            self.scaDeviceType = scaDeviceType
            self.status = status
            self.scaDeviceName = scaDeviceName
        }
    }
}

extension Adyen.Configuration.AssociationListing.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountHolder": .accountHolder
            case "legalEntity": .legalEntity
            case "paymentInstrument": .paymentInstrument
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountHolder: "accountHolder"
        case .legalEntity: "legalEntity"
        case .paymentInstrument: "paymentInstrument"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.AssociationListing.ScaDeviceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "browser": .browser
            case "ios": .ios
            case "android": .android
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .browser: "browser"
        case .ios: "ios"
        case .android: "android"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.AssociationListing.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pendingApproval": .pendingApproval
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingApproval: "pendingApproval"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.AssociationListing {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHolder
        case legalEntity
        case paymentInstrument
        case other(String)
    }
}

extension Adyen.Configuration.AssociationListing {
    public enum ScaDeviceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case browser
        case ios
        case android
        case other(String)
    }
}

extension Adyen.Configuration.AssociationListing {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingApproval
        case active
        case other(String)
    }
}
