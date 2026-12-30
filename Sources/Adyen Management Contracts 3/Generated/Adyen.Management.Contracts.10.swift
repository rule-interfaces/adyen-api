public import Adyen_Management_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AdyenManagementContracts3.Terminals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TerminalThemes: TerminalThemes.Interface, Sendable {
        public protocol Interface {
            var unapply: AdyenManagementContracts3.Terminals.TerminalThemes.Unapply { get }
            func apply(terminalId: String, id: String) async throws(Adyen.Management.Failure)
        }
    }
}

extension AdyenManagementContracts3.Terminals.TerminalThemes: HTTP.Interface {}

extension AdyenManagementContracts3.Terminals.TerminalThemes.Apply: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/terminals"
        \.terminalId
        "terminalThemes"
        \.id
        "apply"
    }
}
