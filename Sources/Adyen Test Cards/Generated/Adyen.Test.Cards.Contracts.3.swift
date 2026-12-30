public import Adyen_Test_Cards_Types

extension Adyen.Test.Cards {
    public struct Path: Sendable {
        package let contract: AdyenTestCardsContracts.API

        public init(_ api: AdyenTestCardsContracts.API) { contract = api }
    }
}
