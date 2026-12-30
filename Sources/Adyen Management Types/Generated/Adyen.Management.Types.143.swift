import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitConfiguration: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var rules: [Adyen.Management.SplitConfigurationRule]
        @Named("splitConfigurationId")
        public var splitConfigurationId: String?

        public init(description: String, rules: [Adyen.Management.SplitConfigurationRule], splitConfigurationId: String? = nil) {
            self.description = description
            self.rules = rules
            self.splitConfigurationId = splitConfigurationId
        }
    }
}
