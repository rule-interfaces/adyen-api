import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutScheduleExecutions: Hashable, Sendable, JSON.Coded {
        @Named("payoutScheduleExecutions")
        public var payoutScheduleExecutions: [Adyen.Configuration.PayoutScheduleExecution]

        public init(payoutScheduleExecutions: [Adyen.Configuration.PayoutScheduleExecution]) {
            self.payoutScheduleExecutions = payoutScheduleExecutions
        }
    }
}
