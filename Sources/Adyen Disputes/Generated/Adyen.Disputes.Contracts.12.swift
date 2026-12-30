public import Adyen_Disputes_Types

extension Adyen.Disputes.Path {
    public struct SupplyDefenseDocument: Sendable {
        package let contract: AdyenDisputesContracts.API
    }
}

extension Adyen.Disputes.Path {
    public var supplyDefenseDocument: Adyen.Disputes.Path.SupplyDefenseDocument { .init(contract: contract) }
}

extension Adyen.Disputes.Path.SupplyDefenseDocument {
    public func callAsFunction(
        defenseDocuments: [Adyen.Disputes.DefenseDocument],
        disputePspReference: String,
        merchantAccountCode: String
    ) async throws(Adyen.Disputes.Failure) -> Adyen.Disputes.SupplyDefenseDocumentResponse {
        try await self.contract.supplyDefenseDocument(
            AdyenDisputesContracts.API.SupplyDefenseDocument.RequestValues.CallAsFunction(
                defenseDocuments: defenseDocuments,
                disputePspReference: disputePspReference,
                merchantAccountCode: merchantAccountCode
            )
        )
    }
}
