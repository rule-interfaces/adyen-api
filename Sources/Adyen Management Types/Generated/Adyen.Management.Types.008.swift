import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCompanyApiCredentialResponse: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("allowedIpAddresses")
        public var allowedIpAddresses: [String]
        @Named("apiKey")
        public var apiKey: String
        @Named("associatedMerchantAccounts")
        public var associatedMerchantAccounts: [String]
        @Named("clientKey")
        public var clientKey: String
        public var id: String
        public var password: String
        public var roles: [String]
        public var username: String
        @Named("_links")
        public var links: Adyen.Management.ApiCredentialLinks?
        @Named("allowedOrigins")
        public var allowedOrigins: [Adyen.Management.AllowedOrigin]?
        public var description: String?
        @Named("subjectDN")
        public var subjectDn: String?

        public init(
            active: Bool,
            allowedIpAddresses: [String],
            apiKey: String,
            associatedMerchantAccounts: [String],
            clientKey: String,
            id: String,
            password: String,
            roles: [String],
            username: String,
            links: Adyen.Management.ApiCredentialLinks? = nil,
            allowedOrigins: [Adyen.Management.AllowedOrigin]? = nil,
            description: String? = nil,
            subjectDn: String? = nil
        ) {
            self.active = active
            self.allowedIpAddresses = allowedIpAddresses
            self.apiKey = apiKey
            self.associatedMerchantAccounts = associatedMerchantAccounts
            self.clientKey = clientKey
            self.id = id
            self.password = password
            self.roles = roles
            self.username = username
            self.links = links
            self.allowedOrigins = allowedOrigins
            self.description = description
            self.subjectDn = subjectDn
        }
    }
}

extension Adyen.Management.CreateCompanyApiCredentialResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "active": active as Any,
                "allowedIpAddresses": allowedIpAddresses as Any,
                "apiKey": "hidden",
                "associatedMerchantAccounts": associatedMerchantAccounts as Any,
                "clientKey": clientKey as Any,
                "id": id as Any,
                "password": "hidden",
                "roles": roles as Any,
                "username": username as Any,
                "links": links as Any,
                "allowedOrigins": allowedOrigins as Any,
                "description": description as Any,
                "subjectDn": subjectDn as Any,
            ],
            displayStyle: .struct
        )
    }
}
