public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationErrors: Hashable, Sendable, JSON.Coded {
        public var problems: [Adyen.Legal.Entity.CapabilityProblem]?

        public init(problems: [Adyen.Legal.Entity.CapabilityProblem]? = nil) {
            self.problems = problems
        }
    }
}
