public import Adyen_Platforms_Fund_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Fund.Path {
    public struct TransferFunds: Sendable {
        package let contract: AdyenPlatformsFundContracts.API
    }
}

extension Adyen.Platforms.Fund.Path {
    public var transferFunds: Adyen.Platforms.Fund.Path.TransferFunds { .init(contract: contract) }
}

extension Adyen.Platforms.Fund.Path.TransferFunds {
    public func callAsFunction(
        amount: Adyen.Platforms.Fund.Amount,
        destinationAccountCode: String,
        sourceAccountCode: String,
        transferCode: String,
        merchantReference: String? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> Adyen.Platforms.Fund.TransferFundsResponse {
        try await self.contract.transferFunds(
            AdyenPlatformsFundContracts.API.TransferFunds.RequestValues.CallAsFunction(
                amount: amount,
                destinationAccountCode: destinationAccountCode,
                sourceAccountCode: sourceAccountCode,
                transferCode: transferCode,
                merchantReference: merchantReference
            )
        ).body
    }

    public func reply(
        amount: Adyen.Platforms.Fund.Amount,
        destinationAccountCode: String,
        sourceAccountCode: String,
        transferCode: String,
        merchantReference: String? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.TransferFundsResponse> {
        try await self.contract.transferFunds(
            AdyenPlatformsFundContracts.API.TransferFunds.RequestValues.CallAsFunction(
                amount: amount,
                destinationAccountCode: destinationAccountCode,
                sourceAccountCode: sourceAccountCode,
                transferCode: transferCode,
                merchantReference: merchantReference
            )
        )
    }
}
