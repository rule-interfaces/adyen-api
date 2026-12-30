public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var link: String
        public var provider: Adyen.Open.Banking.Provider

        public init(link: String, provider: Adyen.Open.Banking.Provider) {
            self.link = link
            self.provider = provider
        }
    }
}
