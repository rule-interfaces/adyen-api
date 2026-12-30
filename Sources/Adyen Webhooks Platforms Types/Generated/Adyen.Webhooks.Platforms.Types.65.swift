import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPayoutState: Hashable, Sendable, JSON.Coded {
        @Named("allowPayout")
        public var allowPayout: Bool?
        @Named("disableReason")
        public var disableReason: String?
        public var disabled: Bool?
        @Named("notAllowedReason")
        public var notAllowedReason: String?
        @Named("payoutLimit")
        public var payoutLimit: Adyen.Webhooks.Platforms.Amount?
        @Named("tierNumber")
        public var tierNumber: Int32?

        public init(
            allowPayout: Bool? = nil,
            disableReason: String? = nil,
            disabled: Bool? = nil,
            notAllowedReason: String? = nil,
            payoutLimit: Adyen.Webhooks.Platforms.Amount? = nil,
            tierNumber: Int32? = nil
        ) {
            self.allowPayout = allowPayout
            self.disableReason = disableReason
            self.disabled = disabled
            self.notAllowedReason = notAllowedReason
            self.payoutLimit = payoutLimit
            self.tierNumber = tierNumber
        }
    }
}
