import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformPayoutConfigWebhookData: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("balancePlatformPayoutScheduleId")
        public var balancePlatformPayoutScheduleId: String?
        @Named("countryCode")
        public var countryCode: String?
        public var currency: String?
        @Named("defaultDescription")
        public var defaultDescription: String?
        @Named("defaultFrequency")
        public var defaultFrequency: String?
        @Named("defaultFrequencyValue")
        public var defaultFrequencyValue: Int32?
        @Named("defaultReference")
        public var defaultReference: String?
        @Named("defaultReferenceForBeneficiary")
        public var defaultReferenceForBeneficiary: String?
        @Named("maxPayoutAmount")
        public var maxPayoutAmount: Int64?
        @Named("minPayoutAmount")
        public var minPayoutAmount: Int64?
        @Named("retainedAmount")
        public var retainedAmount: Int64?

        public init(
            balancePlatform: String? = nil,
            balancePlatformPayoutScheduleId: String? = nil,
            countryCode: String? = nil,
            currency: String? = nil,
            defaultDescription: String? = nil,
            defaultFrequency: String? = nil,
            defaultFrequencyValue: Int32? = nil,
            defaultReference: String? = nil,
            defaultReferenceForBeneficiary: String? = nil,
            maxPayoutAmount: Int64? = nil,
            minPayoutAmount: Int64? = nil,
            retainedAmount: Int64? = nil
        ) {
            self.balancePlatform = balancePlatform
            self.balancePlatformPayoutScheduleId = balancePlatformPayoutScheduleId
            self.countryCode = countryCode
            self.currency = currency
            self.defaultDescription = defaultDescription
            self.defaultFrequency = defaultFrequency
            self.defaultFrequencyValue = defaultFrequencyValue
            self.defaultReference = defaultReference
            self.defaultReferenceForBeneficiary = defaultReferenceForBeneficiary
            self.maxPayoutAmount = maxPayoutAmount
            self.minPayoutAmount = minPayoutAmount
            self.retainedAmount = retainedAmount
        }
    }
}
