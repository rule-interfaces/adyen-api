import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilityProblem: Hashable, Sendable, JSON.Coded {
        public var entity: Adyen.Configuration.CapabilityProblemEntity?
        @Named("verificationErrors")
        public var verificationErrors: [Adyen.Configuration.VerificationError]?

        public init(entity: Adyen.Configuration.CapabilityProblemEntity? = nil, verificationErrors: [Adyen.Configuration.VerificationError]? = nil) {
            self.entity = entity
            self.verificationErrors = verificationErrors
        }
    }
}
