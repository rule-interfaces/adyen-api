import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportingEntityCapability: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool?
        public var id: String?
        public var requested: Bool?
        @Named("verificationStatus")
        public var verificationStatus: String?

        public init(allowed: Bool? = nil, id: String? = nil, requested: Bool? = nil, verificationStatus: String? = nil) {
            self.allowed = allowed
            self.id = id
            self.requested = requested
            self.verificationStatus = verificationStatus
        }
    }
}
