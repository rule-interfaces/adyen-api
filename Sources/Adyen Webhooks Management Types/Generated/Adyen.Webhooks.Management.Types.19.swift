public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountCapabilityData: Hashable, Sendable, JSON.Coded {
        public var requested: Bool
        @Named("requestedLevel")
        public var requestedLevel: String
        public var allowed: Bool?
        @Named("allowedLevel")
        public var allowedLevel: String?
        public var capability: String?
        public var problems: [Adyen.Webhooks.Management.CapabilityProblem]?
        @Named("verificationDeadline")
        public var verificationDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("verificationStatus")
        public var verificationStatus: String?

        public init(
            requested: Bool,
            requestedLevel: String,
            allowed: Bool? = nil,
            allowedLevel: String? = nil,
            capability: String? = nil,
            problems: [Adyen.Webhooks.Management.CapabilityProblem]? = nil,
            verificationDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verificationStatus: String? = nil
        ) {
            self.requested = requested
            self.requestedLevel = requestedLevel
            self.allowed = allowed
            self.allowedLevel = allowedLevel
            self.capability = capability
            self.problems = problems
            self.verificationDeadline = verificationDeadline
            self.verificationStatus = verificationStatus
        }
    }
}
