import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataReviewConfirmationResponse: Hashable, Sendable, JSON.Coded {
        @Named("dataReviewedAt")
        public var dataReviewedAt: String?

        public init(dataReviewedAt: String? = nil) {
            self.dataReviewedAt = dataReviewedAt
        }
    }
}
