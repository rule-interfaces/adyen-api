import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessLines: Hashable, Sendable, JSON.Coded {
        @Named("businessLines")
        public var businessLines: [Adyen.Legal.Entity.BusinessLine]

        public init(businessLines: [Adyen.Legal.Entity.BusinessLine]) {
            self.businessLines = businessLines
        }
    }
}
