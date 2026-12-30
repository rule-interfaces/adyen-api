public import Adyen_Capital_Types

extension Adyen.Capital.Path.Grant {
    public struct Disbursement: Sendable {
        package let contract: AdyenCapitalContracts.API
        package let grantId: String
        package let disbursementId: String
    }
}

extension Adyen.Capital.Path.Grant {
    public func disbursement(_ disbursementId: String) -> Adyen.Capital.Path.Grant.Disbursement { .init(contract: contract, grantId: grantId, disbursementId: disbursementId) }
}

extension Adyen.Capital.Path.Grant.Disbursement {
    public func get() async throws(Adyen.Capital.Failure) -> Adyen.Capital.Disbursement {
        try await self.contract.grants.disbursements.get(grantId: self.grantId, disbursementId: self.disbursementId)
    }

    public func update(repayment: Adyen.Capital.DisbursementRepaymentInfoUpdate? = nil) async throws(Adyen.Capital.Failure) -> Adyen.Capital.Disbursement {
        try await self.contract.grants.disbursements.update(
            grantId: self.grantId,
            disbursementId: self.disbursementId,
            AdyenCapitalContracts.API.Grants.Disbursements.Request.Update(repayment: repayment)
        )
    }
}
