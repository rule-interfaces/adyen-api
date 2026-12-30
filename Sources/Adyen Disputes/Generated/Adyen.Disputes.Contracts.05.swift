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
    public struct SupplyDefenseDocument: SupplyDefenseDocument.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenDisputesContracts.API.SupplyDefenseDocument.RequestValues.CallAsFunction
            ) async throws(Adyen.Disputes.Failure) -> Adyen.Disputes.SupplyDefenseDocumentResponse
        }
    }
}

extension AdyenDisputesContracts.API.SupplyDefenseDocument: HTTP.Interface {}

extension AdyenDisputesContracts.API.SupplyDefenseDocument.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ca/services/DisputeService/v30/supplyDefenseDocument"
        HTTP.Body.json(AdyenDisputesContracts.API.SupplyDefenseDocument.RequestValues.CallAsFunction.self)
    }
}

extension AdyenDisputesContracts.API.SupplyDefenseDocument {
    public enum RequestValues {}
}

extension AdyenDisputesContracts.API.SupplyDefenseDocument.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("defenseDocuments")
        public var defenseDocuments: [Adyen.Disputes.DefenseDocument]
        @Named("disputePspReference")
        public var disputePspReference: String
        @Named("merchantAccountCode")
        public var merchantAccountCode: String

        public init(defenseDocuments: [Adyen.Disputes.DefenseDocument], disputePspReference: String, merchantAccountCode: String) {
            self.defenseDocuments = defenseDocuments
            self.disputePspReference = disputePspReference
            self.merchantAccountCode = merchantAccountCode
        }
    }
}
