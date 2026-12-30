public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenA2AContracts.API.Ideal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            var authLink: AdyenA2AContracts.API.Ideal.Profile.AuthLink { get }
            var authenticate: AdyenA2AContracts.API.Ideal.Profile.Authenticate { get }
            var register: AdyenA2AContracts.API.Ideal.Profile.Register { get }
        }
    }
}

extension AdyenA2AContracts.API.Ideal.Profile: HTTP.Interface {}
