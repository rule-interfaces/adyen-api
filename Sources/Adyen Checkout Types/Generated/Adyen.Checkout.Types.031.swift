import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UtilityResponse: Hashable, Sendable, JSON.Coded {
        @Named("originKeys")
        public var originKeys: [String: String]?

        public init(originKeys: [String: String]? = nil) {
            self.originKeys = originKeys
        }
    }
}
