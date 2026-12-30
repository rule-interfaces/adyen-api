public import Adyen_Checkout_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenCheckoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerifyShopperTaxIdentification: VerifyShopperTaxIdentification.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenCheckoutContracts.API.VerifyShopperTaxIdentification.RequestValues.CallAsFunction
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.VerifyShopperTaxIdentificationResponse
        }
    }
}

extension AdyenCheckoutContracts.API.VerifyShopperTaxIdentification: HTTP.Interface {}

extension AdyenCheckoutContracts.API.VerifyShopperTaxIdentification.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/verifyShopperTaxIdentification"
        HTTP.Body.json(AdyenCheckoutContracts.API.VerifyShopperTaxIdentification.RequestValues.CallAsFunction.self)
    }
}

extension AdyenCheckoutContracts.API.VerifyShopperTaxIdentification {
    public enum RequestValues {}
}

extension AdyenCheckoutContracts.API.VerifyShopperTaxIdentification.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("shopperReference")
        public var shopperReference: String
        @Named("shopperTaxIdentification")
        public var shopperTaxIdentification: Adyen.Checkout.ShopperTaxIdentification

        public init(merchantAccount: String, shopperReference: String, shopperTaxIdentification: Adyen.Checkout.ShopperTaxIdentification) {
            self.merchantAccount = merchantAccount
            self.shopperReference = shopperReference
            self.shopperTaxIdentification = shopperTaxIdentification
        }
    }
}
