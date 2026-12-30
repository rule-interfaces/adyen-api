import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepeatedResponseMessageBody: Hashable, Sendable, JSON.Coded {
        @Named("LoyaltyResponse")
        public var loyaltyResponse: Adyen.Cloud.Device.LoyaltyResponse?
        @Named("PaymentResponse")
        public var paymentResponse: Adyen.Cloud.Device.PaymentResponse?
        @Named("ReversalResponse")
        public var reversalResponse: Adyen.Cloud.Device.ReversalResponse?
        @Named("StoredValueResponse")
        public var storedValueResponse: Adyen.Cloud.Device.StoredValueResponse?
        @Named("CardAcquisitionResponse")
        public var cardAcquisitionResponse: Adyen.Cloud.Device.CardAcquisitionResponse?
        @Named("CardReaderAPDUResponse")
        public var cardReaderApduResponse: Adyen.Cloud.Device.CardReaderAPDUResponse?

        @inline(never)
        public init(
            loyaltyResponse: Adyen.Cloud.Device.LoyaltyResponse? = nil,
            paymentResponse: Adyen.Cloud.Device.PaymentResponse? = nil,
            reversalResponse: Adyen.Cloud.Device.ReversalResponse? = nil,
            storedValueResponse: Adyen.Cloud.Device.StoredValueResponse? = nil,
            cardAcquisitionResponse: Adyen.Cloud.Device.CardAcquisitionResponse? = nil,
            cardReaderApduResponse: Adyen.Cloud.Device.CardReaderAPDUResponse? = nil
        ) {
            self.loyaltyResponse = loyaltyResponse
            self.paymentResponse = paymentResponse
            self.reversalResponse = reversalResponse
            self.storedValueResponse = storedValueResponse
            self.cardAcquisitionResponse = cardAcquisitionResponse
            self.cardReaderApduResponse = cardReaderApduResponse
        }
    }
}
