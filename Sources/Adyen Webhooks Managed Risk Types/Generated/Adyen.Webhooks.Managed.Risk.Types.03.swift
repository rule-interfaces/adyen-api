public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Managed.Risk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRiskReserveWaiverAppliedNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Managed.Risk.ReserveWaiverAppliedNotificationResource
        public var environment: Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest.Environment
        public let type: Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Managed.Risk.ReserveWaiverAppliedNotificationResource,
            environment: Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest.Environment,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.timestamp = timestamp
            self.type = .balancePlatformManagedRiskReserveWaiverApplied
        }

        private init(
            data: Adyen.Webhooks.Managed.Risk.ReserveWaiverAppliedNotificationResource,
            environment: Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest.Environment,
            type: Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "test": .test
            case "live": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .test: "test"
        case .live: "live"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case test
        case live
        case other(String)
    }
}

extension Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balancePlatformManagedRiskReserveWaiverApplied = "balancePlatform.managedRisk.reserveWaiver.applied"
    }
}
