public import Adyen_Platforms_Fund_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Fund.Path {
    public struct RefundFundsTransfer: Sendable {
        package let contract: AdyenPlatformsFundContracts.API
    }
}

extension Adyen.Platforms.Fund.Path {
    public var refundFundsTransfer: Adyen.Platforms.Fund.Path.RefundFundsTransfer { .init(contract: contract) }
}

extension Adyen.Platforms.Fund.Path.RefundFundsTransfer {
    public func callAsFunction(
        amount: Adyen.Platforms.Fund.Amount,
        originalReference: String,
        merchantReference: String? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> Adyen.Platforms.Fund.RefundFundsTransferResponse {
        try await self.contract.refundFundsTransfer(
            AdyenPlatformsFundContracts.API.RefundFundsTransfer.RequestValues.CallAsFunction(amount: amount, originalReference: originalReference, merchantReference: merchantReference)
        ).body
    }

    public func reply(
        amount: Adyen.Platforms.Fund.Amount,
        originalReference: String,
        merchantReference: String? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.RefundFundsTransferResponse> {
        try await self.contract.refundFundsTransfer(
            AdyenPlatformsFundContracts.API.RefundFundsTransfer.RequestValues.CallAsFunction(amount: amount, originalReference: originalReference, merchantReference: merchantReference)
        )
    }
}
