public import Adyen_Open_Banking_Types

extension Adyen.Open.Banking.Path.AccountVerification {
    public struct Routes: Sendable {
        package let contract: AdyenOpenBankingContracts.API
    }
}

extension Adyen.Open.Banking.Path.AccountVerification {
    public var routes: Adyen.Open.Banking.Path.AccountVerification.Routes { .init(contract: contract) }
}

extension Adyen.Open.Banking.Path.AccountVerification.Routes {
    public func create(
        country: AdyenOpenBankingContracts.API.AccountVerification.Routes.Request.Create.Country,
        redirectUrl: String,
        locale: String? = nil,
        state: String? = nil
    ) async throws(Adyen.Open.Banking.Failure) -> Adyen.Open.Banking.AccountVerificationRoutesResponse {
        try await self.contract.accountVerification.routes.create(
            AdyenOpenBankingContracts.API.AccountVerification.Routes.Request.Create(country: country, redirectUrl: redirectUrl, locale: locale, state: state)
        )
    }
}
