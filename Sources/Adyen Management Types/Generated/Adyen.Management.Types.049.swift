import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeouts: Hashable, Sendable, JSON.Coded {
        @Named("fromActiveToSleep")
        public var fromActiveToSleep: Int32?

        public init(fromActiveToSleep: Int32? = nil) {
            self.fromActiveToSleep = fromActiveToSleep
        }
    }
}
