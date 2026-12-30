public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permit: Hashable, Sendable, JSON.Coded {
        @Named("partnerId")
        public var partnerId: String?
        @Named("profileReference")
        public var profileReference: String?
        public var restriction: Adyen.Recurring.PermitRestriction?
        @Named("resultKey")
        public var resultKey: String?
        @Named("validTillDate")
        public var validTillDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            partnerId: String? = nil,
            profileReference: String? = nil,
            restriction: Adyen.Recurring.PermitRestriction? = nil,
            resultKey: String? = nil,
            validTillDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.partnerId = partnerId
            self.profileReference = profileReference
            self.restriction = restriction
            self.resultKey = resultKey
            self.validTillDate = validTillDate
        }
    }
}
