public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecurringDetailsResult: Hashable, Sendable, JSON.Coded {
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var details: [Adyen.Recurring.RecurringDetailWrapper]?
        @Named("lastKnownShopperEmail")
        public var lastKnownShopperEmail: String?
        @Named("shopperReference")
        public var shopperReference: String?

        public init(
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            details: [Adyen.Recurring.RecurringDetailWrapper]? = nil,
            lastKnownShopperEmail: String? = nil,
            shopperReference: String? = nil
        ) {
            self.creationDate = creationDate
            self.details = details
            self.lastKnownShopperEmail = lastKnownShopperEmail
            self.shopperReference = shopperReference
        }
    }
}
