public import Adyen_Management_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AdyenManagementContracts2.Merchants.TerminalThemes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unapply: Unapply.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(merchantId: String) async throws(Adyen.Management.Failure) -> JSON
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Unapply: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Unapply.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "terminalThemes/unapply"
    }
}
