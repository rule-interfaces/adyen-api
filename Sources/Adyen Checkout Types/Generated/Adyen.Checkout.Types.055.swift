import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpiRequest: Hashable, Sendable, JSON.Coded {
        @Named("includeIssuerId")
        public var includeIssuerId: Bool?
        @Named("includeTransToken")
        public var includeTransToken: Bool?

        public init(includeIssuerId: Bool? = nil, includeTransToken: Bool? = nil) {
            self.includeIssuerId = includeIssuerId
            self.includeTransToken = includeTransToken
        }
    }
}
