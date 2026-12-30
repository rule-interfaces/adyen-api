import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Raise.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchableDuplicateInfo: Hashable, Sendable, JSON.Coded {
        @Named("duplicateTransactionId")
        public var duplicateTransactionId: String?
        @Named("sameCard")
        public var sameCard: Bool?
        @Named("sameIssuer")
        public var sameIssuer: Bool?

        public init(duplicateTransactionId: String? = nil, sameCard: Bool? = nil, sameIssuer: Bool? = nil) {
            self.duplicateTransactionId = duplicateTransactionId
            self.sameCard = sameCard
            self.sameIssuer = sameIssuer
        }
    }
}
