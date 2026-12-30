public import Adyen_Open_Banking_Types

extension Adyen.Open.Banking {
    public struct Path: Sendable {
        package let contract: AdyenOpenBankingContracts.API

        public init(_ api: AdyenOpenBankingContracts.API) { contract = api }
    }
}
