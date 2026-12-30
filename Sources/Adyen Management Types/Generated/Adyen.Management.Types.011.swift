import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateClientKeyResponse: Hashable, Sendable, JSON.Coded {
        @Named("clientKey")
        public var clientKey: String

        public init(clientKey: String) {
            self.clientKey = clientKey
        }
    }
}

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingEntitiesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.BillingEntity]?

        public init(data: [Adyen.Management.BillingEntity]? = nil) {
            self.data = data
        }
    }
}
