public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct Session: Sendable {
        package let contract: AdyenCheckoutContracts.API
        package let sessionId: String
    }
}

extension Adyen.Checkout.Path {
    public func session(_ sessionId: String) -> Adyen.Checkout.Path.Session { .init(contract: contract, sessionId: sessionId) }
}

extension Adyen.Checkout.Path.Session {
    public func get(sessionResult: String) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.SessionResultResponse {
        try await self.contract.sessions.get(sessionId: self.sessionId, AdyenCheckoutContracts.API.Sessions.Request.GetQuery(sessionResult: sessionResult))
    }

    public func update(
        sessionData: String,
        amount: Adyen.Checkout.SessionAmountUpdate? = nil,
        lineItems: [Adyen.Checkout.SessionPatchLineItem]? = nil,
        payable: Bool? = nil,
        returnUrl: String? = nil,
        splits: [Adyen.Checkout.SessionPatchSplit]? = nil
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CheckoutSessionPatchSessionResponse {
        try await self.contract.sessions.update(
            sessionId: self.sessionId,
            AdyenCheckoutContracts.API.Sessions.Request.Update(sessionData: sessionData, amount: amount, lineItems: lineItems, payable: payable, returnUrl: returnUrl, splits: splits)
        )
    }
}
