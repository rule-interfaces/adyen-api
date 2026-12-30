public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path {
    public struct Themes: Sendable {
        package let contract: AdyenLegalEntityContracts.API
    }
}

extension Adyen.Legal.Entity.Path {
    public var themes: Adyen.Legal.Entity.Path.Themes { .init(contract: contract) }
}

extension Adyen.Legal.Entity.Path.Themes {
    public func list() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.OnboardingThemes { try await self.contract.themes.list() }
}
