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
    public struct ValidateShopperId: ValidateShopperId.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenCheckoutContracts.API.ValidateShopperId.RequestValues.CallAsFunction) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.ValidateShopperIdResponse
        }
    }
}

extension AdyenCheckoutContracts.API.ValidateShopperId: HTTP.Interface {}

extension AdyenCheckoutContracts.API.ValidateShopperId.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/validateShopperId"
        HTTP.Body.json(AdyenCheckoutContracts.API.ValidateShopperId.RequestValues.CallAsFunction.self)
    }
}

extension AdyenCheckoutContracts.API.ValidateShopperId {
    public enum RequestValues {}
}

extension AdyenCheckoutContracts.API.ValidateShopperId.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentMethod")
        public var paymentMethod: Adyen.Checkout.ShopperIdPaymentMethod
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperIP")
        public var shopperIp: String?
        @Named("shopperReference")
        public var shopperReference: String?

        public init(merchantAccount: String, paymentMethod: Adyen.Checkout.ShopperIdPaymentMethod, shopperEmail: String? = nil, shopperIp: String? = nil, shopperReference: String? = nil) {
            self.merchantAccount = merchantAccount
            self.paymentMethod = paymentMethod
            self.shopperEmail = shopperEmail
            self.shopperIp = shopperIp
            self.shopperReference = shopperReference
        }
    }
}
