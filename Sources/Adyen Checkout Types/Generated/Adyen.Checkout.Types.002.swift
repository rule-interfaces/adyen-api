import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationInfo: Hashable, Sendable, JSON.Coded {
        @Named("adyenLibrary")
        public var adyenLibrary: Adyen.Checkout.CommonField?
        @Named("adyenPaymentSource")
        public var adyenPaymentSource: Adyen.Checkout.CommonField?
        @Named("externalPlatform")
        public var externalPlatform: Adyen.Checkout.ExternalPlatform?
        @Named("merchantApplication")
        public var merchantApplication: Adyen.Checkout.CommonField?
        @Named("merchantDevice")
        public var merchantDevice: Adyen.Checkout.MerchantDevice?
        @Named("shopperInteractionDevice")
        public var shopperInteractionDevice: Adyen.Checkout.ShopperInteractionDevice?

        public init(
            adyenLibrary: Adyen.Checkout.CommonField? = nil,
            adyenPaymentSource: Adyen.Checkout.CommonField? = nil,
            externalPlatform: Adyen.Checkout.ExternalPlatform? = nil,
            merchantApplication: Adyen.Checkout.CommonField? = nil,
            merchantDevice: Adyen.Checkout.MerchantDevice? = nil,
            shopperInteractionDevice: Adyen.Checkout.ShopperInteractionDevice? = nil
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
