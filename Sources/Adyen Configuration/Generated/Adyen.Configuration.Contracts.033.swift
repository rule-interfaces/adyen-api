public import Adyen_Configuration_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PublicKey: PublicKey.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AdyenConfigurationContracts.API.PublicKey.Request.GetQuery) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PublicKeyResponse
        }
    }
}

extension AdyenConfigurationContracts.API.PublicKey: HTTP.Interface {}

extension AdyenConfigurationContracts.API.PublicKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/publicKey"
        HTTP.Query.form(AdyenConfigurationContracts.API.PublicKey.Request.GetQuery.self)
    }
}

extension AdyenConfigurationContracts.API.PublicKey {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.PublicKey.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var purpose: String?
        public var format: String?

        public init(purpose: String? = nil, format: String? = nil) {
            self.purpose = purpose
            self.format = format
        }
    }
}
