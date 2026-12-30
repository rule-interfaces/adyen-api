public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity {
    public struct Path: Sendable {
        package let contract: AdyenLegalEntityContracts.API

        public init(_ api: AdyenLegalEntityContracts.API) { contract = api }
    }
}
