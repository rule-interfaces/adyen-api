public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPayoutConfigWebhookData: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("balanceAccountPayoutScheduleId")
        public var balanceAccountPayoutScheduleId: String?
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var currency: String?
        public var description: String?
        public var enabled: Bool?
        public var frequency: String?
        @Named("frequencyValue")
        public var frequencyValue: Int32?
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
        public var salesDayClosingTime: Coder::Coder.Text<IETF.RFC.`3339`.FullTime>?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(
            balanceAccountId: String? = nil,
            balanceAccountPayoutScheduleId: String? = nil,
            balancePlatform: String? = nil,
            currency: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            frequency: String? = nil,
            frequencyValue: Int32? = nil,
            maxPayoutAmount: Int64? = nil,
            minPayoutAmount: Int64? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            retainedAmount: Int64? = nil,
            salesDayClosingTime: Coder::Coder.Text<IETF.RFC.`3339`.FullTime>? = nil,
            transferInstrumentId: String? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.balanceAccountPayoutScheduleId = balanceAccountPayoutScheduleId
            self.balancePlatform = balancePlatform
            self.currency = currency
            self.description = description
            self.enabled = enabled
            self.frequency = frequency
            self.frequencyValue = frequencyValue
            self.maxPayoutAmount = maxPayoutAmount
            self.minPayoutAmount = minPayoutAmount
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.retainedAmount = retainedAmount
            self.salesDayClosingTime = salesDayClosingTime
            self.transferInstrumentId = transferInstrumentId
        }
    }
}
