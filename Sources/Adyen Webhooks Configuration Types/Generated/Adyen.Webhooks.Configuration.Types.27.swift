public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardOrderItem: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var card: Adyen.Webhooks.Configuration.CardOrderItemDeliveryStatus?
        @Named("cardOrderItemId")
        public var cardOrderItemId: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        public var pin: Adyen.Webhooks.Configuration.CardOrderItemDeliveryStatus?
        @Named("shippingMethod")
        public var shippingMethod: String?

        public init(
            balancePlatform: String? = nil,
            card: Adyen.Webhooks.Configuration.CardOrderItemDeliveryStatus? = nil,
            cardOrderItemId: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            paymentInstrumentId: String? = nil,
            pin: Adyen.Webhooks.Configuration.CardOrderItemDeliveryStatus? = nil,
            shippingMethod: String? = nil
        ) {
            self.balancePlatform = balancePlatform
            self.card = card
            self.cardOrderItemId = cardOrderItemId
            self.creationDate = creationDate
            self.id = id
            self.paymentInstrumentId = paymentInstrumentId
            self.pin = pin
            self.shippingMethod = shippingMethod
        }
    }
}
