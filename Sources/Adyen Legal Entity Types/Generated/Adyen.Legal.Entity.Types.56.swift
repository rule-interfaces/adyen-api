import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferInstrumentReference: Hashable, Sendable, JSON.Coded {
        @Named("accountIdentifier")
        public var accountIdentifier: String
        public var id: String
        @Named("realLastFour")
        public var realLastFour: String?
        @Named("trustedSource")
        public var trustedSource: Bool?

        public init(accountIdentifier: String, id: String, realLastFour: String? = nil, trustedSource: Bool? = nil) {
            self.accountIdentifier = accountIdentifier
            self.id = id
            self.realLastFour = realLastFour
            self.trustedSource = trustedSource
        }
    }
}
