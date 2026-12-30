public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenTestCardsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var createTestCardRanges: AdyenTestCardsContracts.API.CreateTestCardRanges { get }
        }
    }
}

extension AdyenTestCardsContracts.API: HTTP.Interface {}
