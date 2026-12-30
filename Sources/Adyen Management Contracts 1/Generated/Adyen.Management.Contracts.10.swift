public import Adyen_Management_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TerminalModels: TerminalModels.Interface, Sendable {
        public protocol Interface {
            func list(companyId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalModelsResponse
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalModels: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.TerminalModels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "terminalModels"
    }
}
