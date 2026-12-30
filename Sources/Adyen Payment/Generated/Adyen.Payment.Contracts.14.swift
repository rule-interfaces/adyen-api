public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenPaymentContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var adjustAuthorisation: AdyenPaymentContracts.API.AdjustAuthorisation { get }
            var authorise: AdyenPaymentContracts.API.Authorise { get }
            var authorise3d: AdyenPaymentContracts.API.Authorise3d { get }
            var authorise3ds2: AdyenPaymentContracts.API.Authorise3ds2 { get }
            var cancel: AdyenPaymentContracts.API.Cancel { get }
            var cancelOrRefund: AdyenPaymentContracts.API.CancelOrRefund { get }
            var capture: AdyenPaymentContracts.API.Capture { get }
            var donate: AdyenPaymentContracts.API.Donate { get }
            var getAuthenticationResult: AdyenPaymentContracts.API.GetAuthenticationResult { get }
            var refund: AdyenPaymentContracts.API.Refund { get }
            var retrieve3ds2Result: AdyenPaymentContracts.API.Retrieve3ds2Result { get }
            var technicalCancel: AdyenPaymentContracts.API.TechnicalCancel { get }
            var voidPendingRefund: AdyenPaymentContracts.API.VoidPendingRefund { get }
        }
    }
}

extension AdyenPaymentContracts.API: HTTP.Interface {}
