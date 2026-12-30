public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPciQuestionnaireInfosResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Legal.Entity.PciDocumentInfo]?

        public init(data: [Adyen.Legal.Entity.PciDocumentInfo]? = nil) {
            self.data = data
        }
    }
}
