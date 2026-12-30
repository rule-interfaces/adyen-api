public import Adyen_Disputes_Types

extension Adyen.Disputes.Path {
    public struct DefendDispute: Sendable {
        package let contract: AdyenDisputesContracts.API
    }
}

extension Adyen.Disputes.Path {
    public var defendDispute: Adyen.Disputes.Path.DefendDispute { .init(contract: contract) }
}

extension Adyen.Disputes.Path.DefendDispute {
    public func callAsFunction(defenseReasonCode: String, disputePspReference: String, merchantAccountCode: String) async throws(Adyen.Disputes.Failure) -> Adyen.Disputes.DefendDisputeResponse {
        try await self.contract.defendDispute(
            AdyenDisputesContracts.API.DefendDispute.RequestValues.CallAsFunction(
                defenseReasonCode: defenseReasonCode,
                disputePspReference: disputePspReference,
                merchantAccountCode: merchantAccountCode
            )
        )
    }
}
