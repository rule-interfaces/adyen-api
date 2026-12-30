import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountAccess: Hashable, Sendable, JSON.Coded {
        @Named("accountGroups")
        public var accountGroups: [String]
        public var company: Bool
        @Named("merchantAccounts")
        public var merchantAccounts: [String]

        public init(accountGroups: [String], company: Bool, merchantAccounts: [String]) {
            self.accountGroups = accountGroups
            self.company = company
            self.merchantAccounts = merchantAccounts
        }
    }
}
