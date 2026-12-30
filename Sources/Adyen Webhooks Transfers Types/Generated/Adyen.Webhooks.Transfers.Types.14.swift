public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionDate: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var timezone: String?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, timezone: String? = nil) {
            self.date = date
            self.timezone = timezone
        }
    }
}
