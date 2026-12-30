public import Adyen_Management_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetApplePayDomains: GetApplePayDomains.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(merchantId: String, paymentMethodId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.ApplePayResponseInfo
        }
    }
}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.GetApplePayDomains: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.PaymentMethodSettings.GetApplePayDomains.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "paymentMethodSettings"
        \.paymentMethodId
        "getApplePayDomains"
    }
}
