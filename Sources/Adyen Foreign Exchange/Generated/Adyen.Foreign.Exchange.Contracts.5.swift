public import Adyen_Foreign_Exchange_Types

extension Adyen.Foreign.Exchange.Path {
    public struct Rates: Sendable {
        package let contract: AdyenForeignExchangeContracts.API
    }
}

extension Adyen.Foreign.Exchange.Path {
    public var rates: Adyen.Foreign.Exchange.Path.Rates { .init(contract: contract) }
}
