public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path {
    public struct TransferInstruments: Sendable {
        package let contract: AdyenLegalEntityContracts.API
    }
}

extension Adyen.Legal.Entity.Path {
    public var transferInstruments: Adyen.Legal.Entity.Path.TransferInstruments { .init(contract: contract) }
}

extension Adyen.Legal.Entity.Path.TransferInstruments {
    public func create(
        bankAccount: Adyen.Legal.Entity.BankAccountInfo,
        legalEntityId: String,
        type: AdyenLegalEntityContracts.API.TransferInstruments.Request.Create.TypeValue,
        xRequestedVerificationCode: String? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.TransferInstrument {
        try await self.contract.transferInstruments.create(
            AdyenLegalEntityContracts.API.TransferInstruments.Request.CreateHeaders(xRequestedVerificationCode: xRequestedVerificationCode),
            AdyenLegalEntityContracts.API.TransferInstruments.Request.Create(bankAccount: bankAccount, legalEntityId: legalEntityId, type: type)
        )
    }
}
