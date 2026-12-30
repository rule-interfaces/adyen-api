public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalancePlatformConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatformId")
        public var balancePlatformId: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("payoutScheduleDescription")
        public var payoutScheduleDescription: String
        @Named("userSettlementDelay")
        public var userSettlementDelay: Int32
        @Named("userSettlementTime")
        public var userSettlementTime: String
        @Named("automaticApplication")
        public var automaticApplication: Bool?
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
        public var enabled: Bool?
        public var id: String?
        @Named("maxPayoutAmount")
        public var maxPayoutAmount: Int64?
        @Named("minPayoutAmount")
        public var minPayoutAmount: Int64?
        @Named("retainedAmount")
        public var retainedAmount: Int64?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("userSettlementTimeZone")
        public var userSettlementTimeZone: String?

        public init(
            balancePlatformId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            payoutScheduleDescription: String,
            userSettlementDelay: Int32,
            userSettlementTime: String,
            automaticApplication: Bool? = nil,
            countryCode: String? = nil,
            currency: String? = nil,
            defaultDescription: String? = nil,
            defaultFrequency: String? = nil,
            defaultFrequencyValue: Int32? = nil,
            defaultReference: String? = nil,
            defaultReferenceForBeneficiary: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            maxPayoutAmount: Int64? = nil,
            minPayoutAmount: Int64? = nil,
            retainedAmount: Int64? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userSettlementTimeZone: String? = nil
        ) {
            self.balancePlatformId = balancePlatformId
            self.createdAt = createdAt
            self.payoutScheduleDescription = payoutScheduleDescription
            self.userSettlementDelay = userSettlementDelay
            self.userSettlementTime = userSettlementTime
            self.automaticApplication = automaticApplication
            self.countryCode = countryCode
            self.currency = currency
            self.defaultDescription = defaultDescription
            self.defaultFrequency = defaultFrequency
            self.defaultFrequencyValue = defaultFrequencyValue
            self.defaultReference = defaultReference
            self.defaultReferenceForBeneficiary = defaultReferenceForBeneficiary
            self.enabled = enabled
            self.id = id
            self.maxPayoutAmount = maxPayoutAmount
            self.minPayoutAmount = minPayoutAmount
            self.retainedAmount = retainedAmount
            self.updatedAt = updatedAt
            self.userSettlementTimeZone = userSettlementTimeZone
        }
    }
}
