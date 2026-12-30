public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloseSalesDayResponse: Hashable, Sendable, JSON.Coded {
        @Named("closedSalesDay")
        public var closedSalesDay: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(closedSalesDay: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.closedSalesDay = closedSalesDay
        }
    }
}
