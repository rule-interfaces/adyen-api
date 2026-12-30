public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct PaymentInstruments: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var paymentInstruments: Adyen.Configuration.Path.PaymentInstruments { .init(contract: contract) }
}

extension Adyen.Configuration.Path.PaymentInstruments {
    public func create(
        balanceAccountId: String,
        issuingCountryCode: String,
        type: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.TypeValue,
        bankAccount: Adyen.Configuration.BankAccountModel? = nil,
        card: Adyen.Configuration.CardInfo? = nil,
        description: String? = nil,
        paymentInstrumentGroupId: String? = nil,
        reference: String? = nil,
        status: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.Status? = nil,
        statusComment: String? = nil,
        statusReason: AdyenConfigurationContracts.API.PaymentInstruments.Request.Create.StatusReason? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrument {
        try await self.contract.paymentInstruments.create(
            AdyenConfigurationContracts.API.PaymentInstruments.Request.Create(
                balanceAccountId: balanceAccountId,
                issuingCountryCode: issuingCountryCode,
                type: type,
                bankAccount: bankAccount,
                card: card,
                description: description,
                paymentInstrumentGroupId: paymentInstrumentGroupId,
                reference: reference,
                status: status,
                statusComment: statusComment,
                statusReason: statusReason
            )
        )
    }
}
