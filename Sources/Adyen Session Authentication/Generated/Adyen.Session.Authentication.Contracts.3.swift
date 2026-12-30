public import Adyen_Session_Authentication_Types

extension Adyen.Session.Authentication {
    public struct Path: Sendable {
        package let contract: AdyenSessionAuthenticationContracts.API

        public init(_ api: AdyenSessionAuthenticationContracts.API) { contract = api }
    }
}
