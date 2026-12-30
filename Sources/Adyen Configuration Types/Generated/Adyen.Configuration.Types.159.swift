import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Association: Hashable, Sendable, JSON.Coded {
        @Named("entityId")
        public var entityId: String
        @Named("entityType")
        public var entityType: Adyen.Configuration.Association.EntityType
        @Named("scaDeviceId")
        public var scaDeviceId: String
        public var status: Adyen.Configuration.Association.Status

        public init(entityId: String, entityType: Adyen.Configuration.Association.EntityType, scaDeviceId: String, status: Adyen.Configuration.Association.Status) {
            self.entityId = entityId
            self.entityType = entityType
            self.scaDeviceId = scaDeviceId
            self.status = status
        }
    }
}

extension Adyen.Configuration.Association.EntityType {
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

extension Adyen.Configuration.Association.Status {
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

extension Adyen.Configuration.Association {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHolder
        case legalEntity
        case paymentInstrument
        case other(String)
    }
}

extension Adyen.Configuration.Association {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingApproval
        case active
        case other(String)
    }
}
