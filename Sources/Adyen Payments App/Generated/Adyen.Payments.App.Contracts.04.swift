public import Adyen_Payments_App_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPaymentsAppContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merchants: Merchants.Interface, Sendable {
        public protocol Interface {
            var paymentsApps: AdyenPaymentsAppContracts.API.Merchants.PaymentsApps { get }
            var stores: AdyenPaymentsAppContracts.API.Merchants.Stores { get }
            func generatePaymentsAppBoardingToken(
                merchantId: String,
                _ request: AdyenPaymentsAppContracts.API.Merchants.Request.GeneratePaymentsAppBoardingToken
            ) async throws(Adyen.Payments.App.Failure) -> Adyen.Payments.App.BoardingTokenResponse
        }
    }
}

extension AdyenPaymentsAppContracts.API.Merchants: HTTP.Interface {}

extension AdyenPaymentsAppContracts.API.Merchants.GeneratePaymentsAppBoardingToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/merchants"
        \.merchantId
        "generatePaymentsAppBoardingToken"
        HTTP.Body.json(AdyenPaymentsAppContracts.API.Merchants.Request.GeneratePaymentsAppBoardingToken.self)
    }
}

extension AdyenPaymentsAppContracts.API.Merchants {
    public enum Request {}
}

extension AdyenPaymentsAppContracts.API.Merchants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratePaymentsAppBoardingToken: Hashable, Sendable, JSON.Coded {
        @Named("boardingRequestToken")
        public var boardingRequestToken: String
        @Named("subMerchantData")
        public var subMerchantData: Adyen.Payments.App.SubMerchantData?

        public init(boardingRequestToken: String, subMerchantData: Adyen.Payments.App.SubMerchantData? = nil) {
            self.boardingRequestToken = boardingRequestToken
            self.subMerchantData = subMerchantData
        }
    }
}
