public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomNotification: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Management.Amount?
        @Named("eventCode")
        public var eventCode: String?
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        public var reason: String?
        public var success: Bool?

        public init(
            amount: Adyen.Management.Amount? = nil,
            eventCode: String? = nil,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            merchantReference: String? = nil,
            paymentMethod: String? = nil,
            reason: String? = nil,
            success: Bool? = nil
        ) {
            self.amount = amount
            self.eventCode = eventCode
            self.eventDate = eventDate
            self.merchantReference = merchantReference
            self.paymentMethod = paymentMethod
            self.reason = reason
            self.success = success
        }
    }
}
