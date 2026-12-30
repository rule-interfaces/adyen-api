public import Adyen_Platforms_Fund_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Fund.Path {
    public struct RefundNotPaidOutTransfers: Sendable {
        package let contract: AdyenPlatformsFundContracts.API
    }
}

extension Adyen.Platforms.Fund.Path {
    public var refundNotPaidOutTransfers: Adyen.Platforms.Fund.Path.RefundNotPaidOutTransfers { .init(contract: contract) }
}

extension Adyen.Platforms.Fund.Path.RefundNotPaidOutTransfers {
    public func callAsFunction(accountCode: String, accountHolderCode: String) async throws(Adyen.Platforms.Fund.Failure) -> Adyen.Platforms.Fund.RefundNotPaidOutTransfersResponse {
        try await self.contract.refundNotPaidOutTransfers(
            AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers.RequestValues.CallAsFunction(accountCode: accountCode, accountHolderCode: accountHolderCode)
        ).body
    }

    public func reply(
        accountCode: String,
        accountHolderCode: String
    ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.RefundNotPaidOutTransfersResponse> {
        try await self.contract.refundNotPaidOutTransfers(
            AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers.RequestValues.CallAsFunction(accountCode: accountCode, accountHolderCode: accountHolderCode)
        )
    }
}
