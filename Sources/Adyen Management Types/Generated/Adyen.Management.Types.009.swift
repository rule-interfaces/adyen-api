import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompanyApiCredential: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("allowedIpAddresses")
        public var allowedIpAddresses: [String]
        @Named("clientKey")
        public var clientKey: String
        public var id: String
        public var roles: [String]
        public var username: String
        @Named("_links")
        public var links: Adyen.Management.ApiCredentialLinks?
        @Named("allowedOrigins")
        public var allowedOrigins: [Adyen.Management.AllowedOrigin]?
        @Named("associatedMerchantAccounts")
        public var associatedMerchantAccounts: [String]?
        public var description: String?
        @Named("subjectDN")
        public var subjectDn: String?

        public init(
            active: Bool,
            allowedIpAddresses: [String],
            clientKey: String,
            id: String,
            roles: [String],
            username: String,
            links: Adyen.Management.ApiCredentialLinks? = nil,
            allowedOrigins: [Adyen.Management.AllowedOrigin]? = nil,
            associatedMerchantAccounts: [String]? = nil,
            description: String? = nil,
            subjectDn: String? = nil
        ) {
            self.active = active
            self.allowedIpAddresses = allowedIpAddresses
            self.clientKey = clientKey
            self.id = id
            self.roles = roles
            self.username = username
            self.links = links
            self.allowedOrigins = allowedOrigins
            self.associatedMerchantAccounts = associatedMerchantAccounts
            self.description = description
            self.subjectDn = subjectDn
        }
    }
}
