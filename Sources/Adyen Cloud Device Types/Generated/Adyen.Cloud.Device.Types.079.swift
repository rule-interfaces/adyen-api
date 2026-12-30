import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyAccount: Hashable, Sendable, JSON.Coded {
        @Named("LoyaltyAccountID")
        public var loyaltyAccountId: Adyen.Cloud.Device.LoyaltyAccountID
        @Named("LoyaltyBrand")
        public var loyaltyBrand: String?

        public init(loyaltyAccountId: Adyen.Cloud.Device.LoyaltyAccountID, loyaltyBrand: String? = nil) {
            self.loyaltyAccountId = loyaltyAccountId
            self.loyaltyBrand = loyaltyBrand
        }
    }
}
