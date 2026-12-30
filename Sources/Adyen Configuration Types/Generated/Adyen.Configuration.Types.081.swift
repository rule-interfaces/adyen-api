import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalancePlatformConfigurations: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatformPayoutSchedules")
        public var balancePlatformPayoutSchedules: [Adyen.Configuration.BalancePlatformConfiguration]

        public init(balancePlatformPayoutSchedules: [Adyen.Configuration.BalancePlatformConfiguration]) {
            self.balancePlatformPayoutSchedules = balancePlatformPayoutSchedules
        }
    }
}
