import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationInfo: Hashable, Sendable, JSON.Coded {
        @Named("adyenLibrary")
        public var adyenLibrary: Adyen.Payment.CommonField?
        @Named("adyenPaymentSource")
        public var adyenPaymentSource: Adyen.Payment.CommonField?
        @Named("externalPlatform")
        public var externalPlatform: Adyen.Payment.ExternalPlatform?
        @Named("merchantApplication")
        public var merchantApplication: Adyen.Payment.CommonField?
        @Named("merchantDevice")
        public var merchantDevice: Adyen.Payment.MerchantDevice?
        @Named("shopperInteractionDevice")
        public var shopperInteractionDevice: Adyen.Payment.ShopperInteractionDevice?

        public init(
            adyenLibrary: Adyen.Payment.CommonField? = nil,
            adyenPaymentSource: Adyen.Payment.CommonField? = nil,
            externalPlatform: Adyen.Payment.ExternalPlatform? = nil,
            merchantApplication: Adyen.Payment.CommonField? = nil,
            merchantDevice: Adyen.Payment.MerchantDevice? = nil,
            shopperInteractionDevice: Adyen.Payment.ShopperInteractionDevice? = nil
        ) {
            self.adyenLibrary = adyenLibrary
            self.adyenPaymentSource = adyenPaymentSource
            self.externalPlatform = externalPlatform
            self.merchantApplication = merchantApplication
            self.merchantDevice = merchantDevice
            self.shopperInteractionDevice = shopperInteractionDevice
        }
    }
}
