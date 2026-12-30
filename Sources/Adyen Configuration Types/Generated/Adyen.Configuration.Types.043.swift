import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNetworkTokensResponse: Hashable, Sendable, JSON.Coded {
        @Named("networkTokens")
        public var networkTokens: [Adyen.Configuration.NetworkToken]?

        public init(networkTokens: [Adyen.Configuration.NetworkToken]? = nil) {
            self.networkTokens = networkTokens
        }
    }
}
