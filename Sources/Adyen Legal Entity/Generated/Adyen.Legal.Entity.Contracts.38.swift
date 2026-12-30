public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path {
    public struct TransferInstrument: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path {
    public func transferInstrument(_ id: String) -> Adyen.Legal.Entity.Path.TransferInstrument { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.TransferInstrument {
    public func get() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.TransferInstrument { try await self.contract.transferInstruments.get(id: self.id) }

    public func update(
        bankAccount: Adyen.Legal.Entity.BankAccountInfo,
        legalEntityId: String,
        type: AdyenLegalEntityContracts.API.TransferInstruments.Request.Update.TypeValue,
        xRequestedVerificationCode: String? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.TransferInstrument {
        try await self.contract.transferInstruments.update(
            id: self.id,
            AdyenLegalEntityContracts.API.TransferInstruments.Request.UpdateHeaders(xRequestedVerificationCode: xRequestedVerificationCode),
            AdyenLegalEntityContracts.API.TransferInstruments.Request.Update(bankAccount: bankAccount, legalEntityId: legalEntityId, type: type)
        )
    }

    public func delete() async throws(Adyen.Legal.Entity.Failure) { try await self.contract.transferInstruments.delete(id: self.id) }
}
