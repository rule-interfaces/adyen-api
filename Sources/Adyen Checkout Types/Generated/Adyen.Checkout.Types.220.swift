public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PickupInfo: Hashable, Sendable, JSON.Coded {
        public var city: String?
        @Named("countryCode")
        public var countryCode: String?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("stateOrProvince")
        public var stateOrProvince: String?

        public init(city: String? = nil, countryCode: String? = nil, date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, stateOrProvince: String? = nil) {
            self.city = city
            self.countryCode = countryCode
            self.date = date
            self.stateOrProvince = stateOrProvince
        }
    }
}
