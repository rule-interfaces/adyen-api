import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AchNotificationOfChangeNotificationRequestDataNoc: Hashable, Sendable, JSON.Coded {
        @Named("reasonCode")
        public var reasonCode: Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc.ReasonCode
        @Named("newBankAccountNumber")
        public var newBankAccountNumber: String?
        @Named("newBankAccountType")
        public var newBankAccountType: Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc.NewBankAccountType?
        @Named("newBranchCode")
        public var newBranchCode: String?

        public init(
            reasonCode: Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc.ReasonCode,
            newBankAccountNumber: String? = nil,
            newBankAccountType: Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc.NewBankAccountType? = nil,
            newBranchCode: String? = nil
        ) {
            self.reasonCode = reasonCode
            self.newBankAccountNumber = newBankAccountNumber
            self.newBankAccountType = newBankAccountType
            self.newBranchCode = newBranchCode
        }
    }
}

extension Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc.NewBankAccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Checking": .checking
            case "Savings": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "Checking"
        case .savings: "Savings"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc.ReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "C01": .c01
            case "C02": .c02
            case "C03": .c03
            case "C04": .c04
            case "C05": .c05
            case "C06": .c06
            case "C07": .c07
            case "C09": .c09
            case "C10": .c10
            case "C11": .c11
            case "C12": .c12
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .c01: "C01"
        case .c02: "C02"
        case .c03: "C03"
        case .c04: "C04"
        case .c05: "C05"
        case .c06: "C06"
        case .c07: "C07"
        case .c09: "C09"
        case .c10: "C10"
        case .c11: "C11"
        case .c12: "C12"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc {
    public enum NewBankAccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequestDataNoc {
    public enum ReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case c01
        case c02
        case c03
        case c04
        case c05
        case c06
        case c07
        case c09
        case c10
        case c11
        case c12
        case other(String)
    }
}
