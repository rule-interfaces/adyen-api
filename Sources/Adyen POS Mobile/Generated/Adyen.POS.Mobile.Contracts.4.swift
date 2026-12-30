public import Adyen_POS_Mobile_Types

extension Adyen.POS.Mobile.Path {
    public struct Sessions: Sendable {
        package let contract: AdyenPOSMobileContracts.API
    }
}

extension Adyen.POS.Mobile.Path {
    public var sessions: Adyen.POS.Mobile.Path.Sessions { .init(contract: contract) }
}

extension Adyen.POS.Mobile.Path.Sessions {
    @available(*, deprecated, message: "Use POST [/auth/certificate](https://docs.adyen.com/api-explorer/softpos-configuration-api/latest/post/auth/certificate) to establish secure communications.")
    public func create(merchantAccount: String, setupToken: String, store: String? = nil) async throws(Adyen.POS.Mobile.Failure) -> Adyen.POS.Mobile.CreateSessionResponse {
        try await self.contract.sessions.create(AdyenPOSMobileContracts.API.Sessions.Request.Create(merchantAccount: merchantAccount, setupToken: setupToken, store: store))
    }
}
