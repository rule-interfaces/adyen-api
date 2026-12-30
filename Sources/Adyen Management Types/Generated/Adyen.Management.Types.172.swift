import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiCredentialLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: Adyen.Management.LinksElement
        @Named("allowedOrigins")
        public var allowedOrigins: Adyen.Management.LinksElement?
        public var company: Adyen.Management.LinksElement?
        @Named("generateApiKey")
        public var generateApiKey: Adyen.Management.LinksElement?
        @Named("generateClientKey")
        public var generateClientKey: Adyen.Management.LinksElement?
        public var merchant: Adyen.Management.LinksElement?

        public init(
            self _self: Adyen.Management.LinksElement,
            allowedOrigins: Adyen.Management.LinksElement? = nil,
            company: Adyen.Management.LinksElement? = nil,
            generateApiKey: Adyen.Management.LinksElement? = nil,
            generateClientKey: Adyen.Management.LinksElement? = nil,
            merchant: Adyen.Management.LinksElement? = nil
        ) {
            self.`self` = _self
            self.allowedOrigins = allowedOrigins
            self.company = company
            self.generateApiKey = generateApiKey
            self.generateClientKey = generateClientKey
            self.merchant = merchant
        }
    }
}
