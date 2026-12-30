import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilityProblem: Hashable, Sendable, JSON.Coded {
        public var entity: Adyen.Webhooks.Configuration.CapabilityProblemEntity?
        @Named("verificationErrors")
        public var verificationErrors: [Adyen.Webhooks.Configuration.VerificationError]?

        public init(entity: Adyen.Webhooks.Configuration.CapabilityProblemEntity? = nil, verificationErrors: [Adyen.Webhooks.Configuration.VerificationError]? = nil) {
            self.entity = entity
            self.verificationErrors = verificationErrors
        }
    }
}
