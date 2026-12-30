import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleAccountUpdaterResult: Hashable, Sendable, JSON.Coded {
        @Named("pspReference")
        public var pspReference: String
        public var result: String

        public init(pspReference: String, result: String) {
            self.pspReference = pspReference
            self.result = result
        }
    }
}
