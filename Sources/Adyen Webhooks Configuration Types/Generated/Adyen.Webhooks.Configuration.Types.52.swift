public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformPaymentConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("salesDayClosingTime")
        public var salesDayClosingTime: Coder::Coder.Text<IETF.RFC.`3339`.FullTime>?
        @Named("settlementDelayDays")
        public var settlementDelayDays: Int32?

        public init(salesDayClosingTime: Coder::Coder.Text<IETF.RFC.`3339`.FullTime>? = nil, settlementDelayDays: Int32? = nil) {
            self.salesDayClosingTime = salesDayClosingTime
            self.settlementDelayDays = settlementDelayDays
        }
    }
}
