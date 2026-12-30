public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path {
    public struct Theme: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path {
    public func theme(_ id: String) -> Adyen.Legal.Entity.Path.Theme { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.Theme {
    public func get() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.OnboardingTheme { try await self.contract.themes.get(id: self.id) }
}
