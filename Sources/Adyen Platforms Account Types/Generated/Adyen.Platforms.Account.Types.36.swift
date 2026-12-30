import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UltimateParentCompany: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Platforms.Account.ViasAddress?
        @Named("businessDetails")
        public var businessDetails: Adyen.Platforms.Account.UltimateParentCompanyBusinessDetails?
        @Named("ultimateParentCompanyCode")
        public var ultimateParentCompanyCode: String?

        public init(
            address: Adyen.Platforms.Account.ViasAddress? = nil,
            businessDetails: Adyen.Platforms.Account.UltimateParentCompanyBusinessDetails? = nil,
            ultimateParentCompanyCode: String? = nil
        ) {
            self.address = address
            self.businessDetails = businessDetails
            self.ultimateParentCompanyCode = ultimateParentCompanyCode
        }
    }
}
