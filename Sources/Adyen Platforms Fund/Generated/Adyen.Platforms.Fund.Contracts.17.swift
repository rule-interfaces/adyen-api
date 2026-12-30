public import Adyen_Platforms_Fund_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Fund.Path {
    public struct SetupBeneficiary: Sendable {
        package let contract: AdyenPlatformsFundContracts.API
    }
}

extension Adyen.Platforms.Fund.Path {
    public var setupBeneficiary: Adyen.Platforms.Fund.Path.SetupBeneficiary { .init(contract: contract) }
}

extension Adyen.Platforms.Fund.Path.SetupBeneficiary {
    public func callAsFunction(
        destinationAccountCode: String,
        sourceAccountCode: String,
        merchantReference: String? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> Adyen.Platforms.Fund.SetupBeneficiaryResponse {
        try await self.contract.setupBeneficiary(
            AdyenPlatformsFundContracts.API.SetupBeneficiary.RequestValues.CallAsFunction(
                destinationAccountCode: destinationAccountCode,
                sourceAccountCode: sourceAccountCode,
                merchantReference: merchantReference
            )
        ).body
    }

    public func reply(
        destinationAccountCode: String,
        sourceAccountCode: String,
        merchantReference: String? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.SetupBeneficiaryResponse> {
        try await self.contract.setupBeneficiary(
            AdyenPlatformsFundContracts.API.SetupBeneficiary.RequestValues.CallAsFunction(
                destinationAccountCode: destinationAccountCode,
                sourceAccountCode: sourceAccountCode,
                merchantReference: merchantReference
            )
        )
    }
}
