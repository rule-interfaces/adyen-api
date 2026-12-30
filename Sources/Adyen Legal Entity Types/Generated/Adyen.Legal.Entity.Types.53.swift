public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UndefinedBeneficiary: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var reference: String?

        public init(description: String? = nil, reference: String? = nil) {
            self.description = description
            self.reference = reference
        }
    }
}
