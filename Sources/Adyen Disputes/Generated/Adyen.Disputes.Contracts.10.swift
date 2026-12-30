public import Adyen_Disputes_Types

extension Adyen.Disputes.Path {
    public struct DeleteDisputeDefenseDocument: Sendable {
        package let contract: AdyenDisputesContracts.API
    }
}

extension Adyen.Disputes.Path {
    public var deleteDisputeDefenseDocument: Adyen.Disputes.Path.DeleteDisputeDefenseDocument { .init(contract: contract) }
}

extension Adyen.Disputes.Path.DeleteDisputeDefenseDocument {
    public func callAsFunction(
        defenseDocumentType: String,
        disputePspReference: String,
        merchantAccountCode: String
    ) async throws(Adyen.Disputes.Failure) -> Adyen.Disputes.DeleteDefenseDocumentResponse {
        try await self.contract.deleteDisputeDefenseDocument(
            AdyenDisputesContracts.API.DeleteDisputeDefenseDocument.RequestValues.CallAsFunction(
                defenseDocumentType: defenseDocumentType,
                disputePspReference: disputePspReference,
                merchantAccountCode: merchantAccountCode
            )
        )
    }
}
