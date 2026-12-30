import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyResult: Hashable, Sendable, JSON.Coded {
        @Named("LoyaltyAccount")
        public var loyaltyAccount: Adyen.Cloud.Device.LoyaltyAccount
        @Named("CurrentBalance")
        public var currentBalance: JSON.Decimal?
        @Named("LoyaltyAcquirerData")
        public var loyaltyAcquirerData: Adyen.Cloud.Device.LoyaltyAcquirerData?

        public init(loyaltyAccount: Adyen.Cloud.Device.LoyaltyAccount, currentBalance: JSON.Decimal? = nil, loyaltyAcquirerData: Adyen.Cloud.Device.LoyaltyAcquirerData? = nil) {
            self.loyaltyAccount = loyaltyAccount
            self.currentBalance = currentBalance
            self.loyaltyAcquirerData = loyaltyAcquirerData
        }
    }
}
