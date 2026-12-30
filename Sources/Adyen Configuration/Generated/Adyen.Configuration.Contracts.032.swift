public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pins: Pins.Interface, Sendable {
        public protocol Interface {
            var change: AdyenConfigurationContracts.API.Pins.Change { get }
            var reveal: AdyenConfigurationContracts.API.Pins.Reveal { get }
        }
    }
}

extension AdyenConfigurationContracts.API.Pins: HTTP.Interface {}
