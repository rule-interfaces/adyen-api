public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenDataProtectionContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var requestSubjectErasure: AdyenDataProtectionContracts.API.RequestSubjectErasure { get }
        }
    }
}

extension AdyenDataProtectionContracts.API: HTTP.Interface {}
