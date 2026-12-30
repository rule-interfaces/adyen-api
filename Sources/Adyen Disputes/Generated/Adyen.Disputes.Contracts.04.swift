public import Adyen_Disputes_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenDisputesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetrieveApplicableDefenseReasons: RetrieveApplicableDefenseReasons.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons.RequestValues.CallAsFunction
            ) async throws(Adyen.Disputes.Failure) -> Adyen.Disputes.DefenseReasonsResponse
        }
    }
}

extension AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons: HTTP.Interface {}

extension AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ca/services/DisputeService/v30/retrieveApplicableDefenseReasons"
        HTTP.Body.json(AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons.RequestValues.CallAsFunction.self)
    }
}

extension AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons {
    public enum RequestValues {}
}

extension AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("disputePspReference")
        public var disputePspReference: String
        @Named("merchantAccountCode")
        public var merchantAccountCode: String

        public init(disputePspReference: String, merchantAccountCode: String) {
            self.disputePspReference = disputePspReference
            self.merchantAccountCode = merchantAccountCode
        }
    }
}
