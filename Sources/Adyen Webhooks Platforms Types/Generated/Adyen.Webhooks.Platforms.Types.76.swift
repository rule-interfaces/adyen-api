import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UltimateParentCompany: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Platforms.ViasAddress?
        @Named("businessDetails")
        public var businessDetails: Adyen.Webhooks.Platforms.UltimateParentCompanyBusinessDetails?
        @Named("ultimateParentCompanyCode")
        public var ultimateParentCompanyCode: String?

        public init(
            address: Adyen.Webhooks.Platforms.ViasAddress? = nil,
            businessDetails: Adyen.Webhooks.Platforms.UltimateParentCompanyBusinessDetails? = nil,
            ultimateParentCompanyCode: String? = nil
        ) {
            self.address = address
            self.businessDetails = businessDetails
            self.ultimateParentCompanyCode = ultimateParentCompanyCode
        }
    }
}
