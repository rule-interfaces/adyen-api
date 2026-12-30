import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilityProblem: Hashable, Sendable, JSON.Coded {
        public var entity: Adyen.Webhooks.Management.CapabilityProblemEntity?
        @Named("verificationErrors")
        public var verificationErrors: [Adyen.Webhooks.Management.VerificationError]?

        public init(entity: Adyen.Webhooks.Management.CapabilityProblemEntity? = nil, verificationErrors: [Adyen.Webhooks.Management.VerificationError]? = nil) {
            self.entity = entity
            self.verificationErrors = verificationErrors
        }
    }
}
