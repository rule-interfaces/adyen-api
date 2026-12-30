public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetNetworkTokenResponse: Hashable, Sendable, JSON.Coded {
        public var token: Adyen.Configuration.NetworkToken

        public init(token: Adyen.Configuration.NetworkToken) {
            self.token = token
        }
    }
}
