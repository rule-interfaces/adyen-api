public import Adyen_Data_Protection_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenDataProtectionContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RequestSubjectErasure: RequestSubjectErasure.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenDataProtectionContracts.API.RequestSubjectErasure.RequestValues.CallAsFunction
            ) async throws(Adyen.Data.Protection.Failure) -> Adyen.Data.Protection.SubjectErasureResponse
        }
    }
}

extension AdyenDataProtectionContracts.API.RequestSubjectErasure: HTTP.Interface {}

extension AdyenDataProtectionContracts.API.RequestSubjectErasure.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ca/services/DataProtectionService/v1/requestSubjectErasure"
        HTTP.Body.json(AdyenDataProtectionContracts.API.RequestSubjectErasure.RequestValues.CallAsFunction.self)
    }
}

extension AdyenDataProtectionContracts.API.RequestSubjectErasure {
    public enum RequestValues {}
}

extension AdyenDataProtectionContracts.API.RequestSubjectErasure.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("forceErasure")
        public var forceErasure: Bool?
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("pspReference")
        public var pspReference: String?

        public init(forceErasure: Bool? = nil, merchantAccount: String? = nil, pspReference: String? = nil) {
            self.forceErasure = forceErasure
            self.merchantAccount = merchantAccount
            self.pspReference = pspReference
        }
    }
}
