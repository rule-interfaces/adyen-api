public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.PaymentInstrument {
    public struct AuthorisedCardUsers: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let paymentInstrumentId: String
    }
}

extension Adyen.Configuration.Path.PaymentInstrument {
    public var authorisedCardUsers: Adyen.Configuration.Path.PaymentInstrument.AuthorisedCardUsers { .init(contract: contract, paymentInstrumentId: paymentInstrumentId) }
}

extension Adyen.Configuration.Path.PaymentInstrument.AuthorisedCardUsers {
    public func list() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AuthorisedCardUsers {
        try await self.contract.paymentInstruments.authorisedCardUsers.list(paymentInstrumentId: self.paymentInstrumentId)
    }

    public func create(legalEntityIds: [String]? = nil) async throws(Adyen.Configuration.Failure) {
        try await self.contract.paymentInstruments.authorisedCardUsers.create(
            paymentInstrumentId: self.paymentInstrumentId,
            AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Request.Create(legalEntityIds: legalEntityIds)
        )
    }

    public func update(legalEntityIds: [String]? = nil) async throws(Adyen.Configuration.Failure) {
        try await self.contract.paymentInstruments.authorisedCardUsers.update(
            paymentInstrumentId: self.paymentInstrumentId,
            AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Request.Update(legalEntityIds: legalEntityIds)
        )
    }

    public func delete() async throws(Adyen.Configuration.Failure) { try await self.contract.paymentInstruments.authorisedCardUsers.delete(paymentInstrumentId: self.paymentInstrumentId) }
}
