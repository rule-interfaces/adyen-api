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
    public struct DefendDispute: DefendDispute.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenDisputesContracts.API.DefendDispute.RequestValues.CallAsFunction) async throws(Adyen.Disputes.Failure) -> Adyen.Disputes.DefendDisputeResponse
        }
    }
}

extension AdyenDisputesContracts.API.DefendDispute: HTTP.Interface {}

extension AdyenDisputesContracts.API.DefendDispute.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ca/services/DisputeService/v30/defendDispute"
        HTTP.Body.json(AdyenDisputesContracts.API.DefendDispute.RequestValues.CallAsFunction.self)
    }
}

extension AdyenDisputesContracts.API.DefendDispute {
    public enum RequestValues {}
}

extension AdyenDisputesContracts.API.DefendDispute.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("defenseReasonCode")
        public var defenseReasonCode: String
        @Named("disputePspReference")
        public var disputePspReference: String
        @Named("merchantAccountCode")
        public var merchantAccountCode: String

        public init(defenseReasonCode: String, disputePspReference: String, merchantAccountCode: String) {
            self.defenseReasonCode = defenseReasonCode
            self.disputePspReference = disputePspReference
            self.merchantAccountCode = merchantAccountCode
        }
    }
}
