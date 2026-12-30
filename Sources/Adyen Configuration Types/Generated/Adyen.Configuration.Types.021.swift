public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var threshold: Adyen.Configuration.AmountDTO
        public var schedule: Adyen.Configuration.Schedule?

        public init(threshold: Adyen.Configuration.AmountDTO, schedule: Adyen.Configuration.Schedule? = nil) {
            self.threshold = threshold
            self.schedule = schedule
        }
    }
}
