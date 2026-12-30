import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutSweepExecutions: Hashable, Sendable, JSON.Coded {
        public var link: Adyen.Configuration.Link
        @Named("sweepExecutions")
        public var sweepExecutions: [Adyen.Configuration.PayoutSweepExecution]

        public init(link: Adyen.Configuration.Link, sweepExecutions: [Adyen.Configuration.PayoutSweepExecution]) {
            self.link = link
            self.sweepExecutions = sweepExecutions
        }
    }
}
