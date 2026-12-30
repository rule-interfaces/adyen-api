public import Adyen_Payment_Types

extension Adyen.Payment.Path {
    public struct Retrieve3ds2Result: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var retrieve3ds2Result: Adyen.Payment.Path.Retrieve3ds2Result { .init(contract: contract) }
}

extension Adyen.Payment.Path.Retrieve3ds2Result {
    public func callAsFunction(merchantAccount: String, pspReference: String) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ThreeDS2ResultResponse {
        try await self.contract.retrieve3ds2Result(AdyenPaymentContracts.API.Retrieve3ds2Result.RequestValues.CallAsFunction(merchantAccount: merchantAccount, pspReference: pspReference))
    }
}
