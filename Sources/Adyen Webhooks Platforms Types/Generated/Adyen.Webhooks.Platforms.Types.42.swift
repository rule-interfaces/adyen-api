public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutScheduleResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextScheduledPayout")
        public var nextScheduledPayout: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var schedule: Adyen.Webhooks.Platforms.PayoutScheduleResponse.Schedule?

        public init(nextScheduledPayout: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, schedule: Adyen.Webhooks.Platforms.PayoutScheduleResponse.Schedule? = nil) {
            self.nextScheduledPayout = nextScheduledPayout
            self.schedule = schedule
        }
    }
}

extension Adyen.Webhooks.Platforms.PayoutScheduleResponse.Schedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BIWEEKLY_ON_1ST_AND_15TH_AT_MIDNIGHT": .biweeklyOn1StAnd15ThAtMidnight
            case "DAILY": .daily
            case "DAILY_AU": .dailyAu
            case "DAILY_EU": .dailyEu
            case "DAILY_SG": .dailySg
            case "DAILY_US": .dailyUs
            case "HOLD": .hold
            case "MONTHLY": .monthly
            case "WEEKLY": .weekly
            case "WEEKLY_MON_TO_FRI_AU": .weeklyMonToFriAu
            case "WEEKLY_MON_TO_FRI_EU": .weeklyMonToFriEu
            case "WEEKLY_MON_TO_FRI_US": .weeklyMonToFriUs
            case "WEEKLY_ON_TUE_FRI_MIDNIGHT": .weeklyOnTueFriMidnight
            case "WEEKLY_SUN_TO_THU_AU": .weeklySunToThuAu
            case "WEEKLY_SUN_TO_THU_US": .weeklySunToThuUs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .biweeklyOn1StAnd15ThAtMidnight: "BIWEEKLY_ON_1ST_AND_15TH_AT_MIDNIGHT"
        case .daily: "DAILY"
        case .dailyAu: "DAILY_AU"
        case .dailyEu: "DAILY_EU"
        case .dailySg: "DAILY_SG"
        case .dailyUs: "DAILY_US"
        case .hold: "HOLD"
        case .monthly: "MONTHLY"
        case .weekly: "WEEKLY"
        case .weeklyMonToFriAu: "WEEKLY_MON_TO_FRI_AU"
        case .weeklyMonToFriEu: "WEEKLY_MON_TO_FRI_EU"
        case .weeklyMonToFriUs: "WEEKLY_MON_TO_FRI_US"
        case .weeklyOnTueFriMidnight: "WEEKLY_ON_TUE_FRI_MIDNIGHT"
        case .weeklySunToThuAu: "WEEKLY_SUN_TO_THU_AU"
        case .weeklySunToThuUs: "WEEKLY_SUN_TO_THU_US"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.PayoutScheduleResponse {
    public enum Schedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case biweeklyOn1StAnd15ThAtMidnight
        case daily
        case dailyAu
        case dailyEu
        case dailySg
        case dailyUs
        case hold
        case monthly
        case weekly
        case weeklyMonToFriAu
        case weeklyMonToFriEu
        case weeklyMonToFriUs
        case weeklyOnTueFriMidnight
        case weeklySunToThuAu
        case weeklySunToThuUs
        case other(String)
    }
}
