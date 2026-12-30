import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRouteResponse: Hashable, Sendable, JSON.Coded {
        @Named("transferRoutes")
        public var transferRoutes: [Adyen.Configuration.TransferRoute]?

        public init(transferRoutes: [Adyen.Configuration.TransferRoute]? = nil) {
            self.transferRoutes = transferRoutes
        }
    }
}
