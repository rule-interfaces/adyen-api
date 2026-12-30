public import Adyen_POS_Mobile_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPOSMobileContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AdyenPOSMobileContracts.API.Sessions.Request.Create) async throws(Adyen.POS.Mobile.Failure) -> Adyen.POS.Mobile.CreateSessionResponse
        }
    }
}

extension AdyenPOSMobileContracts.API.Sessions: HTTP.Interface {}

extension AdyenPOSMobileContracts.API.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "checkout/possdk/v68/sessions"
        HTTP.Body.json(AdyenPOSMobileContracts.API.Sessions.Request.Create.self)
    }
}

extension AdyenPOSMobileContracts.API.Sessions {
    public enum Request {}
}

extension AdyenPOSMobileContracts.API.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("setupToken")
        public var setupToken: String
        public var store: String?

        public init(merchantAccount: String, setupToken: String, store: String? = nil) {
            self.merchantAccount = merchantAccount
            self.setupToken = setupToken
            self.store = store
        }
    }
}

extension AdyenPOSMobileContracts.API.Sessions.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "merchantAccount": merchantAccount as Any,
                "setupToken": "hidden",
                "store": store as Any,
            ],
            displayStyle: .struct
        )
    }
}
