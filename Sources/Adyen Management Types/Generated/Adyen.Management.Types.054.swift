import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCompanyUserResponse: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var roles: [String]
        @Named("timeZoneCode")
        public var timeZoneCode: String
        public var username: String
        @Named("_links")
        public var links: Adyen.Management.Links?
        @Named("accountAccess")
        public var accountAccess: Adyen.Management.AccountAccess?
        @Named("accountGroups")
        public var accountGroups: [String]?
        public var active: Bool?
        public var apps: [String]?
        @Named("associatedMerchantAccounts")
        public var associatedMerchantAccounts: [String]?
        public var name: Adyen.Management.Name?

        public init(
            email: String,
            id: String,
            roles: [String],
            timeZoneCode: String,
            username: String,
            links: Adyen.Management.Links? = nil,
            accountAccess: Adyen.Management.AccountAccess? = nil,
            accountGroups: [String]? = nil,
            active: Bool? = nil,
            apps: [String]? = nil,
            associatedMerchantAccounts: [String]? = nil,
            name: Adyen.Management.Name? = nil
        ) {
            self.email = email
            self.id = id
            self.roles = roles
            self.timeZoneCode = timeZoneCode
            self.username = username
            self.links = links
            self.accountAccess = accountAccess
            self.accountGroups = accountGroups
            self.active = active
            self.apps = apps
            self.associatedMerchantAccounts = associatedMerchantAccounts
            self.name = name
        }
    }
}
