public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenPOSMobileContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var sessions: AdyenPOSMobileContracts.API.Sessions { get }
        }
    }
}

extension AdyenPOSMobileContracts.API: HTTP.Interface {}
