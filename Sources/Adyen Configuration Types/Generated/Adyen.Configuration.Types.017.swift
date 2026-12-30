public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceAccountConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String
        @Named("balancePlatformPayoutScheduleId")
        public var balancePlatformPayoutScheduleId: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("transferInstrumentId")
        public var transferInstrumentId: String
        public var currency: String?
        public var description: String?
        public var enabled: Bool?
        public var frequency: String?
        @Named("frequencyValue")
        public var frequencyValue: Int32?
        public var id: String?
        @Named("maxPayoutAmount")
        public var maxPayoutAmount: Int64?
        @Named("minPayoutAmount")
        public var minPayoutAmount: Int64?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        @Named("retainedAmount")
        public var retainedAmount: Int64?
        @Named("salesDayClosingTime")
        public var salesDayClosingTime: String?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            balanceAccountId: String,
            balancePlatformPayoutScheduleId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            transferInstrumentId: String,
            currency: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            frequency: String? = nil,
            frequencyValue: Int32? = nil,
            id: String? = nil,
            maxPayoutAmount: Int64? = nil,
            minPayoutAmount: Int64? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            retainedAmount: Int64? = nil,
            salesDayClosingTime: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.balancePlatformPayoutScheduleId = balancePlatformPayoutScheduleId
            self.createdAt = createdAt
            self.transferInstrumentId = transferInstrumentId
            self.currency = currency
            self.description = description
            self.enabled = enabled
            self.frequency = frequency
            self.frequencyValue = frequencyValue
            self.id = id
            self.maxPayoutAmount = maxPayoutAmount
            self.minPayoutAmount = minPayoutAmount
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.retainedAmount = retainedAmount
            self.salesDayClosingTime = salesDayClosingTime
            self.updatedAt = updatedAt
        }
    }
}
