public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenTerminalManagementContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var assignTerminals: AdyenTerminalManagementContracts.API.AssignTerminals { get }
            var findTerminal: AdyenTerminalManagementContracts.API.FindTerminal { get }
            var getStoresUnderAccount: AdyenTerminalManagementContracts.API.GetStoresUnderAccount { get }
            var getTerminalDetails: AdyenTerminalManagementContracts.API.GetTerminalDetails { get }
            var getTerminalsUnderAccount: AdyenTerminalManagementContracts.API.GetTerminalsUnderAccount { get }
        }
    }
}

extension AdyenTerminalManagementContracts.API: HTTP.Interface {}
