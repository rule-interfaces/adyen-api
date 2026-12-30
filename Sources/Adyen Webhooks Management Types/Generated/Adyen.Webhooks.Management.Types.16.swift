import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MidServiceNotificationData: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("merchantId")
        public var merchantId: String
        public var status: Adyen.Webhooks.Management.MidServiceNotificationData.Status
        public var type: String
        public var allowed: Bool?
        public var enabled: Bool?
        public var reference: String?
        @Named("storeId")
        public var storeId: String?
        @Named("verificationStatus")
        public var verificationStatus: Adyen.Webhooks.Management.MidServiceNotificationData.VerificationStatus?

        public init(
            id: String,
            merchantId: String,
            status: Adyen.Webhooks.Management.MidServiceNotificationData.Status,
            type: String,
            allowed: Bool? = nil,
            enabled: Bool? = nil,
            reference: String? = nil,
            storeId: String? = nil,
            verificationStatus: Adyen.Webhooks.Management.MidServiceNotificationData.VerificationStatus? = nil
        ) {
            self.id = id
            self.merchantId = merchantId
            self.status = status
            self.type = type
            self.allowed = allowed
            self.enabled = enabled
            self.reference = reference
            self.storeId = storeId
            self.verificationStatus = verificationStatus
        }
    }
}

extension Adyen.Webhooks.Management.MidServiceNotificationData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            case "capabilityPending": .capabilityPending
            case "dataRequired": .dataRequired
            case "updatesExpected": .updatesExpected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .capabilityPending: "capabilityPending"
        case .dataRequired: "dataRequired"
        case .updatesExpected: "updatesExpected"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Management.MidServiceNotificationData.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "pending": .pending
            case "invalid": .invalid
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .pending: "pending"
        case .invalid: "invalid"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Management.MidServiceNotificationData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case capabilityPending
        case dataRequired
        case updatesExpected
        case other(String)
    }
}

extension Adyen.Webhooks.Management.MidServiceNotificationData {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case pending
        case invalid
        case rejected
        case other(String)
    }
}
