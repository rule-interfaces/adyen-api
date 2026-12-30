public import Adyen_Open_Banking_Types

extension Adyen.Open.Banking.Path {
    public struct AccountVerification: Sendable {
        package let contract: AdyenOpenBankingContracts.API
    }
}

extension Adyen.Open.Banking.Path {
    public var accountVerification: Adyen.Open.Banking.Path.AccountVerification { .init(contract: contract) }
}
