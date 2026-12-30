public import Adyen_Soft_POS_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenSoftPOSContracts.API.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificate: Certificate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AdyenSoftPOSContracts.API.Auth.Certificate.Request.Create) async throws(Adyen.Soft.POS.Failure) -> Adyen.Soft.POS.CertificateLoadingResponse
        }
    }
}

extension AdyenSoftPOSContracts.API.Auth.Certificate: HTTP.Interface {}

extension AdyenSoftPOSContracts.API.Auth.Certificate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "softposconfig/v3/auth/certificate"
        HTTP.Body.json(AdyenSoftPOSContracts.API.Auth.Certificate.Request.Create.self)
    }
}

extension AdyenSoftPOSContracts.API.Auth.Certificate {
    public enum Request {}
}

extension AdyenSoftPOSContracts.API.Auth.Certificate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("setupToken")
        public var setupToken: String
        public var store: String?
        @Named("subMerchantData")
        public var subMerchantData: Adyen.Soft.POS.SubMerchantData?

        public init(merchantAccount: String, setupToken: String, store: String? = nil, subMerchantData: Adyen.Soft.POS.SubMerchantData? = nil) {
            self.merchantAccount = merchantAccount
            self.setupToken = setupToken
            self.store = store
            self.subMerchantData = subMerchantData
        }
    }
}

extension AdyenSoftPOSContracts.API.Auth.Certificate.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "merchantAccount": merchantAccount as Any,
                "setupToken": "hidden",
                "store": store as Any,
                "subMerchantData": subMerchantData as Any,
            ],
            displayStyle: .struct
        )
    }
}
