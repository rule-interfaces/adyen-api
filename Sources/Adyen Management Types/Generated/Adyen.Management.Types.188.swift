import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedCardTypes: Hashable, Sendable, JSON.Coded {
        public var credit: Bool?
        public var debit: Bool?
        @Named("deferredDebit")
        public var deferredDebit: Bool?
        public var prepaid: Bool?
        public var unknown: Bool?

        public init(credit: Bool? = nil, debit: Bool? = nil, deferredDebit: Bool? = nil, prepaid: Bool? = nil, unknown: Bool? = nil) {
            self.credit = credit
            self.debit = debit
            self.deferredDebit = deferredDebit
            self.prepaid = prepaid
            self.unknown = unknown
        }
    }
}
