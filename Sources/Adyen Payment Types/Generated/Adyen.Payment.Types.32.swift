import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcctInfo: Hashable, Sendable, JSON.Coded {
        @Named("chAccAgeInd")
        public var chAccAgeInd: Adyen.Payment.AcctInfo.ChAccAgeInd?
        @Named("chAccChange")
        public var chAccChange: String?
        @Named("chAccChangeInd")
        public var chAccChangeInd: Adyen.Payment.AcctInfo.ChAccChangeInd?
        @Named("chAccPwChange")
        public var chAccPwChange: String?
        @Named("chAccPwChangeInd")
        public var chAccPwChangeInd: Adyen.Payment.AcctInfo.ChAccPwChangeInd?
        @Named("chAccString")
        public var chAccString: String?
        @Named("nbPurchaseAccount")
        public var nbPurchaseAccount: String?
        @Named("paymentAccAge")
        public var paymentAccAge: String?
        @Named("paymentAccInd")
        public var paymentAccInd: Adyen.Payment.AcctInfo.PaymentAccInd?
        @Named("provisionAttemptsDay")
        public var provisionAttemptsDay: String?
        @Named("shipAddressUsage")
        public var shipAddressUsage: String?
        @Named("shipAddressUsageInd")
        public var shipAddressUsageInd: Adyen.Payment.AcctInfo.ShipAddressUsageInd?
        @Named("shipNameIndicator")
        public var shipNameIndicator: Adyen.Payment.AcctInfo.ShipNameIndicator?
        @Named("suspiciousAccActivity")
        public var suspiciousAccActivity: Adyen.Payment.AcctInfo.SuspiciousAccActivity?
        @Named("txnActivityDay")
        public var txnActivityDay: String?
        @Named("txnActivityYear")
        public var txnActivityYear: String?

        public init(
            chAccAgeInd: Adyen.Payment.AcctInfo.ChAccAgeInd? = nil,
            chAccChange: String? = nil,
            chAccChangeInd: Adyen.Payment.AcctInfo.ChAccChangeInd? = nil,
            chAccPwChange: String? = nil,
            chAccPwChangeInd: Adyen.Payment.AcctInfo.ChAccPwChangeInd? = nil,
            chAccString: String? = nil,
            nbPurchaseAccount: String? = nil,
            paymentAccAge: String? = nil,
            paymentAccInd: Adyen.Payment.AcctInfo.PaymentAccInd? = nil,
            provisionAttemptsDay: String? = nil,
            shipAddressUsage: String? = nil,
            shipAddressUsageInd: Adyen.Payment.AcctInfo.ShipAddressUsageInd? = nil,
            shipNameIndicator: Adyen.Payment.AcctInfo.ShipNameIndicator? = nil,
            suspiciousAccActivity: Adyen.Payment.AcctInfo.SuspiciousAccActivity? = nil,
            txnActivityDay: String? = nil,
            txnActivityYear: String? = nil
        ) {
            self.chAccAgeInd = chAccAgeInd
            self.chAccChange = chAccChange
            self.chAccChangeInd = chAccChangeInd
            self.chAccPwChange = chAccPwChange
            self.chAccPwChangeInd = chAccPwChangeInd
            self.chAccString = chAccString
            self.nbPurchaseAccount = nbPurchaseAccount
            self.paymentAccAge = paymentAccAge
            self.paymentAccInd = paymentAccInd
            self.provisionAttemptsDay = provisionAttemptsDay
            self.shipAddressUsage = shipAddressUsage
            self.shipAddressUsageInd = shipAddressUsageInd
            self.shipNameIndicator = shipNameIndicator
            self.suspiciousAccActivity = suspiciousAccActivity
            self.txnActivityDay = txnActivityDay
            self.txnActivityYear = txnActivityYear
        }
    }
}

extension Adyen.Payment.AcctInfo.ChAccAgeInd {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._05: "05"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.AcctInfo.ChAccChangeInd {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.AcctInfo.ChAccPwChangeInd {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._05: "05"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.AcctInfo.PaymentAccInd {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._05: "05"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.AcctInfo.ShipAddressUsageInd {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.AcctInfo.ShipNameIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.AcctInfo.SuspiciousAccActivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.AcctInfo {
    public enum ChAccAgeInd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case other(String)
    }
}

extension Adyen.Payment.AcctInfo {
    public enum ChAccChangeInd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case other(String)
    }
}

extension Adyen.Payment.AcctInfo {
    public enum ChAccPwChangeInd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case other(String)
    }
}

extension Adyen.Payment.AcctInfo {
    public enum PaymentAccInd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case other(String)
    }
}

extension Adyen.Payment.AcctInfo {
    public enum ShipAddressUsageInd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case other(String)
    }
}

extension Adyen.Payment.AcctInfo {
    public enum ShipNameIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case other(String)
    }
}

extension Adyen.Payment.AcctInfo {
    public enum SuspiciousAccActivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case other(String)
    }
}
