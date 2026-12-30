public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct PaymentInstrument: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let paymentInstrumentId: String
    }
}

extension Adyen.Configuration.Path {
    public func paymentInstrument(_ paymentInstrumentId: String) -> Adyen.Configuration.Path.PaymentInstrument { .init(contract: contract, paymentInstrumentId: paymentInstrumentId) }
}

extension Adyen.Configuration.Path.PaymentInstrument {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrument {
        try await self.contract.paymentInstruments.get(paymentInstrumentId: self.paymentInstrumentId)
    }

    public func update(
        balanceAccountId: String? = nil,
        card: Adyen.Configuration.CardInfo? = nil,
        status: AdyenConfigurationContracts.API.PaymentInstruments.Request.Update.Status? = nil,
        statusComment: String? = nil,
        statusReason: AdyenConfigurationContracts.API.PaymentInstruments.Request.Update.StatusReason? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.UpdatePaymentInstrument {
        try await self.contract.paymentInstruments.update(
            paymentInstrumentId: self.paymentInstrumentId,
            AdyenConfigurationContracts.API.PaymentInstruments.Request.Update(balanceAccountId: balanceAccountId, card: card, status: status, statusComment: statusComment, statusReason: statusReason)
        )
    }
}
