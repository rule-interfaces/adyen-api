public import Adyen_Management_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AdyenManagementContracts1.Companies.TerminalThemes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unapply: Unapply.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(companyId: String) async throws(Adyen.Management.Failure) -> JSON
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Unapply: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.TerminalThemes.Unapply.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "terminalThemes/unapply"
    }
}
