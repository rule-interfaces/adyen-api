import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRuleEntityKey: Hashable, Sendable, JSON.Coded {
        @Named("entityReference")
        public var entityReference: String?
        @Named("entityType")
        public var entityType: String?

        public init(entityReference: String? = nil, entityType: String? = nil) {
            self.entityReference = entityReference
            self.entityType = entityType
        }
    }
}
