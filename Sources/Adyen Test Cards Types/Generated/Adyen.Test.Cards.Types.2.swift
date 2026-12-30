import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Test.Cards {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTestCardRangesResult: Hashable, Sendable, JSON.Coded {
        @Named("rangeCreationResults")
        public var rangeCreationResults: [Adyen.Test.Cards.TestCardRangeCreationResult]

        public init(rangeCreationResults: [Adyen.Test.Cards.TestCardRangeCreationResult]) {
            self.rangeCreationResults = rangeCreationResults
        }
    }
}
