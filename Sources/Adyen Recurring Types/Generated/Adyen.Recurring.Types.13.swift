import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecurringDetailWrapper: Hashable, Sendable, JSON.Coded {
        @Named("RecurringDetail")
        public var recurringDetail: Adyen.Recurring.RecurringDetail?

        @inline(never)
        public init(recurringDetail: Adyen.Recurring.RecurringDetail? = nil) {
            self.recurringDetail = recurringDetail
        }
    }
}
