public import Adyen_Payout_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPayoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeclineThirdParty: DeclineThirdParty.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPayoutContracts.API.DeclineThirdParty.RequestValues.CallAsFunction) async throws(Adyen.Payout.Failure) -> Adyen.Payout.ModifyResponse
        }
    }
}

extension AdyenPayoutContracts.API.DeclineThirdParty: HTTP.Interface {}

extension AdyenPayoutContracts.API.DeclineThirdParty.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payout/v68/declineThirdParty"
        HTTP.Body.json(AdyenPayoutContracts.API.DeclineThirdParty.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPayoutContracts.API.DeclineThirdParty {
    public enum RequestValues {}
}

extension AdyenPayoutContracts.API.DeclineThirdParty.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("originalReference")
        public var originalReference: String
        @Named("additionalData")
        public var additionalData: [String: String]?

        public init(merchantAccount: String, originalReference: String, additionalData: [String: String]? = nil) {
            self.merchantAccount = merchantAccount
            self.originalReference = originalReference
            self.additionalData = additionalData
        }
    }
}
