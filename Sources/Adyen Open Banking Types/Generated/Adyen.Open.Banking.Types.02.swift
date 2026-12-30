public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountVerificationRoutesResponse: Hashable, Sendable, JSON.Coded {
        public var routes: [Adyen.Open.Banking.Route]

        public init(routes: [Adyen.Open.Banking.Route]) {
            self.routes = routes
        }
    }
}
