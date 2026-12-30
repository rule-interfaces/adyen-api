import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: Adyen.Management.LinksElement
        @Named("apiCredentials")
        public var apiCredentials: Adyen.Management.LinksElement?
        public var users: Adyen.Management.LinksElement?
        public var webhooks: Adyen.Management.LinksElement?

        public init(
            self _self: Adyen.Management.LinksElement,
            apiCredentials: Adyen.Management.LinksElement? = nil,
            users: Adyen.Management.LinksElement? = nil,
            webhooks: Adyen.Management.LinksElement? = nil
        ) {
            self.`self` = _self
            self.apiCredentials = apiCredentials
            self.users = users
            self.webhooks = webhooks
        }
    }
}
