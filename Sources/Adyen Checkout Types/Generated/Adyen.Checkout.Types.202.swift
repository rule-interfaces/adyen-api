import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LrsContext: Hashable, Sendable, JSON.Coded {
        @Named("remittancePurpose")
        public var remittancePurpose: Adyen.Checkout.LrsContext.RemittancePurpose
        @Named("sublimitStatus")
        public var sublimitStatus: Adyen.Checkout.LrsContext.SublimitStatus

        public init(remittancePurpose: Adyen.Checkout.LrsContext.RemittancePurpose, sublimitStatus: Adyen.Checkout.LrsContext.SublimitStatus) {
            self.remittancePurpose = remittancePurpose
            self.sublimitStatus = sublimitStatus
        }
    }
}

extension Adyen.Checkout.LrsContext.RemittancePurpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tourProgramme": .tourProgramme
            case "travelNonTour": .travelNonTour
            case "education": .education
            case "digital": .digital
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tourProgramme: "tourProgramme"
        case .travelNonTour: "travelNonTour"
        case .education: "education"
        case .digital: "digital"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.LrsContext.SublimitStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exceeded": .exceeded
            case "notExceeded": .notExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exceeded: "exceeded"
        case .notExceeded: "notExceeded"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.LrsContext {
    public enum RemittancePurpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tourProgramme
        case travelNonTour
        case education
        case digital
        case other(String)
    }
}

extension Adyen.Checkout.LrsContext {
    public enum SublimitStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exceeded
        case notExceeded
        case other(String)
    }
}
