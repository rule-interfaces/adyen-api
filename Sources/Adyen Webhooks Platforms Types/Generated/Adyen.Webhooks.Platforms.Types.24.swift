import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountFundsBelowThresholdNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("fundThreshold")
        public var fundThreshold: Adyen.Webhooks.Platforms.Amount
        @Named("merchantAccountCode")
        public var merchantAccountCode: String
        @Named("accountCode")
        public var accountCode: String?
        @Named("balanceDate")
        public var balanceDate: Adyen.Webhooks.Platforms.LocalDate?
        @Named("currentFunds")
        public var currentFunds: Adyen.Webhooks.Platforms.Amount?

        public init(
            fundThreshold: Adyen.Webhooks.Platforms.Amount,
            merchantAccountCode: String,
            accountCode: String? = nil,
            balanceDate: Adyen.Webhooks.Platforms.LocalDate? = nil,
            currentFunds: Adyen.Webhooks.Platforms.Amount? = nil
        ) {
            self.fundThreshold = fundThreshold
            self.merchantAccountCode = merchantAccountCode
            self.accountCode = accountCode
            self.balanceDate = balanceDate
            self.currentFunds = currentFunds
        }
    }
}
