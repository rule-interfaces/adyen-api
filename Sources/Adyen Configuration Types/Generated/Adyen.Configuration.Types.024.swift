public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerUpdate: Hashable, Sendable, JSON.Coded {
        public var schedule: Adyen.Configuration.ScheduleUpdate?
        public var threshold: Adyen.Configuration.AmountUpdate?

        public init(schedule: Adyen.Configuration.ScheduleUpdate? = nil, threshold: Adyen.Configuration.AmountUpdate? = nil) {
            self.schedule = schedule
            self.threshold = threshold
        }
    }
}
