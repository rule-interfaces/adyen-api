import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Raise.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtherInfo: Hashable, Sendable, JSON.Coded {
        @Named("descriptionOfIssue")
        public var descriptionOfIssue: String
        @Named("subType")
        public var subType: Adyen.Raise.Disputes.OtherInfo.SubType
        @Named("whatWasPurchased")
        public var whatWasPurchased: Adyen.Raise.Disputes.OtherInfo.WhatWasPurchased

        public init(descriptionOfIssue: String, subType: Adyen.Raise.Disputes.OtherInfo.SubType, whatWasPurchased: Adyen.Raise.Disputes.OtherInfo.WhatWasPurchased) {
            self.descriptionOfIssue = descriptionOfIssue
            self.subType = subType
            self.whatWasPurchased = whatWasPurchased
        }
    }
}

extension Adyen.Raise.Disputes.OtherInfo.SubType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atmDispute": .atmDispute
            case "cancelledGoodsServices": .cancelledGoodsServices
            case "cancelledRecurring": .cancelledRecurring
            case "creditNotProcessed": .creditNotProcessed
            case "counterfeit": .counterfeit
            case "notAsDescribed": .notAsDescribed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmDispute: "atmDispute"
        case .cancelledGoodsServices: "cancelledGoodsServices"
        case .cancelledRecurring: "cancelledRecurring"
        case .creditNotProcessed: "creditNotProcessed"
        case .counterfeit: "counterfeit"
        case .notAsDescribed: "notAsDescribed"
        case .other(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.OtherInfo.WhatWasPurchased {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "goods": .goods
            case "services": .services
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goods: "goods"
        case .services: "services"
        case .other(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.OtherInfo {
    public enum SubType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmDispute
        case cancelledGoodsServices
        case cancelledRecurring
        case creditNotProcessed
        case counterfeit
        case notAsDescribed
        case other(String)
    }
}

extension Adyen.Raise.Disputes.OtherInfo {
    public enum WhatWasPurchased: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goods
        case services
        case other(String)
    }
}
