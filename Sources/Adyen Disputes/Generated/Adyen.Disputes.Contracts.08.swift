public import Adyen_Disputes_Types

extension Adyen.Disputes.Path {
    public struct AcceptDispute: Sendable {
        package let contract: AdyenDisputesContracts.API
    }
}

extension Adyen.Disputes.Path {
    public var acceptDispute: Adyen.Disputes.Path.AcceptDispute { .init(contract: contract) }
}

extension Adyen.Disputes.Path.AcceptDispute {
    public func callAsFunction(disputePspReference: String, merchantAccountCode: String) async throws(Adyen.Disputes.Failure) -> Adyen.Disputes.AcceptDisputeResponse {
        try await self.contract.acceptDispute(AdyenDisputesContracts.API.AcceptDispute.RequestValues.CallAsFunction(disputePspReference: disputePspReference, merchantAccountCode: merchantAccountCode))
    }
}
