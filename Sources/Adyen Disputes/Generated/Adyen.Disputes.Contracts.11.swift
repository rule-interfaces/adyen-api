public import Adyen_Disputes_Types

extension Adyen.Disputes.Path {
    public struct RetrieveApplicableDefenseReasons: Sendable {
        package let contract: AdyenDisputesContracts.API
    }
}

extension Adyen.Disputes.Path {
    public var retrieveApplicableDefenseReasons: Adyen.Disputes.Path.RetrieveApplicableDefenseReasons { .init(contract: contract) }
}

extension Adyen.Disputes.Path.RetrieveApplicableDefenseReasons {
    public func callAsFunction(disputePspReference: String, merchantAccountCode: String) async throws(Adyen.Disputes.Failure) -> Adyen.Disputes.DefenseReasonsResponse {
        try await self.contract.retrieveApplicableDefenseReasons(
            AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons.RequestValues.CallAsFunction(disputePspReference: disputePspReference, merchantAccountCode: merchantAccountCode)
        )
    }
}
