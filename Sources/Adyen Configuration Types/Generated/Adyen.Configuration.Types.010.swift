import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSweepConfigurationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("hasNext")
        public var hasNext: Bool
        @Named("hasPrevious")
        public var hasPrevious: Bool
        public var sweeps: [Adyen.Configuration.SweepConfigurationV2]

        public init(hasNext: Bool, hasPrevious: Bool, sweeps: [Adyen.Configuration.SweepConfigurationV2]) {
            self.hasNext = hasNext
            self.hasPrevious = hasPrevious
            self.sweeps = sweeps
        }
    }
}
