public import Adyen_Open_Banking_Types

extension Adyen.Open.Banking.Path.AccountVerification {
    public struct Reports: Sendable {
        package let contract: AdyenOpenBankingContracts.API
    }
}

extension Adyen.Open.Banking.Path.AccountVerification {
    public var reports: Adyen.Open.Banking.Path.AccountVerification.Reports { .init(contract: contract) }
}
