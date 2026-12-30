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
    public struct DeleteDisputeDefenseDocument: DeleteDisputeDefenseDocument.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenDisputesContracts.API.DeleteDisputeDefenseDocument.RequestValues.CallAsFunction
            ) async throws(Adyen.Disputes.Failure) -> Adyen.Disputes.DeleteDefenseDocumentResponse
        }
    }
}

extension AdyenDisputesContracts.API.DeleteDisputeDefenseDocument: HTTP.Interface {}

extension AdyenDisputesContracts.API.DeleteDisputeDefenseDocument.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ca/services/DisputeService/v30/deleteDisputeDefenseDocument"
        HTTP.Body.json(AdyenDisputesContracts.API.DeleteDisputeDefenseDocument.RequestValues.CallAsFunction.self)
    }
}

extension AdyenDisputesContracts.API.DeleteDisputeDefenseDocument {
    public enum RequestValues {}
}

extension AdyenDisputesContracts.API.DeleteDisputeDefenseDocument.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("defenseDocumentType")
        public var defenseDocumentType: String
        @Named("disputePspReference")
        public var disputePspReference: String
        @Named("merchantAccountCode")
        public var merchantAccountCode: String

        public init(defenseDocumentType: String, disputePspReference: String, merchantAccountCode: String) {
            self.defenseDocumentType = defenseDocumentType
            self.disputePspReference = disputePspReference
            self.merchantAccountCode = merchantAccountCode
        }
    }
}
