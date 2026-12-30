public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Instalment: Hashable, Sendable, JSON.Coded {
        @Named("InstalmentType")
        public var instalmentType: Adyen.Cloud.Device.Instalment.InstalmentType?
        @Named("SequenceNumber")
        public var sequenceNumber: Int64?
        @Named("PlanID")
        public var planId: String?
        @Named("Period")
        public var period: Int64?
        @Named("PeriodUnit")
        public var periodUnit: Adyen.Cloud.Device.Instalment.PeriodUnit?
        @Named("FirstPaymentDate")
        public var firstPaymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("TotalNbOfPayments")
        public var totalNbOfPayments: Int64?
        @Named("CumulativeAmount")
        public var cumulativeAmount: JSON.Decimal?
        @Named("FirstAmount")
        public var firstAmount: JSON.Decimal?
        @Named("Charges")
        public var charges: JSON.Decimal?

        public init(
            instalmentType: Adyen.Cloud.Device.Instalment.InstalmentType? = nil,
            sequenceNumber: Int64? = nil,
            planId: String? = nil,
            period: Int64? = nil,
            periodUnit: Adyen.Cloud.Device.Instalment.PeriodUnit? = nil,
            firstPaymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            totalNbOfPayments: Int64? = nil,
            cumulativeAmount: JSON.Decimal? = nil,
            firstAmount: JSON.Decimal? = nil,
            charges: JSON.Decimal? = nil
        ) {
            self.instalmentType = instalmentType
            self.sequenceNumber = sequenceNumber
            self.planId = planId
            self.period = period
            self.periodUnit = periodUnit
            self.firstPaymentDate = firstPaymentDate
            self.totalNbOfPayments = totalNbOfPayments
            self.cumulativeAmount = cumulativeAmount
            self.firstAmount = firstAmount
            self.charges = charges
        }
    }
}

extension Adyen.Cloud.Device.Instalment.InstalmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DeferredInstalments": .deferredInstalments
            case "EqualInstalments": .equalInstalments
            case "InequalInstalments": .inequalInstalments
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deferredInstalments: "DeferredInstalments"
        case .equalInstalments: "EqualInstalments"
        case .inequalInstalments: "InequalInstalments"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.Instalment.PeriodUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Daily": .daily
            case "Weekly": .weekly
            case "Monthly": .monthly
            case "Annual": .annual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "Daily"
        case .weekly: "Weekly"
        case .monthly: "Monthly"
        case .annual: "Annual"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.Instalment {
    public enum InstalmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deferredInstalments
        case equalInstalments
        case inequalInstalments
        case other(String)
    }
}

extension Adyen.Cloud.Device.Instalment {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case annual
        case other(String)
    }
}
