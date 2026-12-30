import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilityProblem: Hashable, Sendable, JSON.Coded {
        public var entity: Adyen.Legal.Entity.CapabilityProblemEntity?
        @Named("verificationErrors")
        public var verificationErrors: [Adyen.Legal.Entity.VerificationError]?

        public init(entity: Adyen.Legal.Entity.CapabilityProblemEntity? = nil, verificationErrors: [Adyen.Legal.Entity.VerificationError]? = nil) {
            self.entity = entity
            self.verificationErrors = verificationErrors
        }
    }
}
