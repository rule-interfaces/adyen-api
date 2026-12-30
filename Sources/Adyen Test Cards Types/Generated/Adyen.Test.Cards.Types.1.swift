import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Test.Cards {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestCardRange: Hashable, Sendable, JSON.Coded {
        @Named("cardHolderName")
        public var cardHolderName: String
        @Named("expiryMonth")
        public var expiryMonth: Adyen.Test.Cards.TestCardRange.ExpiryMonth
        @Named("expiryYear")
        public var expiryYear: Int32
        @Named("rangeEnd")
        public var rangeEnd: String
        @Named("rangeStart")
        public var rangeStart: String
        public var address: Adyen.Test.Cards.AvsAddress?
        public var cvc: String?
        @Named("threeDDirectoryServerResponse")
        public var threeDDirectoryServerResponse: Adyen.Test.Cards.TestCardRange.ThreeDDirectoryServerResponse?
        @Named("threeDPassword")
        public var threeDPassword: String?
        @Named("threeDUsername")
        public var threeDUsername: String?

        public init(
            cardHolderName: String,
            expiryMonth: Adyen.Test.Cards.TestCardRange.ExpiryMonth,
            expiryYear: Int32,
            rangeEnd: String,
            rangeStart: String,
            address: Adyen.Test.Cards.AvsAddress? = nil,
            cvc: String? = nil,
            threeDDirectoryServerResponse: Adyen.Test.Cards.TestCardRange.ThreeDDirectoryServerResponse? = nil,
            threeDPassword: String? = nil,
            threeDUsername: String? = nil
        ) {
            self.cardHolderName = cardHolderName
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.rangeEnd = rangeEnd
            self.rangeStart = rangeStart
            self.address = address
            self.cvc = cvc
            self.threeDDirectoryServerResponse = threeDDirectoryServerResponse
            self.threeDPassword = threeDPassword
            self.threeDUsername = threeDUsername
        }
    }
}

extension Adyen.Test.Cards.TestCardRange.ExpiryMonth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APRIL": .april
            case "AUGUST": .august
            case "DECEMBER": .december
            case "FEBRUARY": .february
            case "JANUARY": .january
            case "JULY": .july
            case "JUNE": .june
            case "MARCH": .march
            case "MAY": .may
            case "NOVEMBER": .november
            case "OCTOBER": .october
            case "SEPTEMBER": .september
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .april: "APRIL"
        case .august: "AUGUST"
        case .december: "DECEMBER"
        case .february: "FEBRUARY"
        case .january: "JANUARY"
        case .july: "JULY"
        case .june: "JUNE"
        case .march: "MARCH"
        case .may: "MAY"
        case .november: "NOVEMBER"
        case .october: "OCTOBER"
        case .september: "SEPTEMBER"
        case .other(let value): value
        }
    }
}

extension Adyen.Test.Cards.TestCardRange.ThreeDDirectoryServerResponse {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "N": .n
            case "U": .u
            case "Y": .y
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .n: "N"
        case .u: "U"
        case .y: "Y"
        case .other(let value): value
        }
    }
}

extension Adyen.Test.Cards.TestCardRange {
    public enum ExpiryMonth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case april
        case august
        case december
        case february
        case january
        case july
        case june
        case march
        case may
        case november
        case october
        case september
        case other(String)
    }
}

extension Adyen.Test.Cards.TestCardRange {
    public enum ThreeDDirectoryServerResponse: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case n
        case u
        case y
        case other(String)
    }
}

extension Adyen.Test.Cards.TestCardRange: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cardHolderName": cardHolderName as Any,
                "expiryMonth": expiryMonth as Any,
                "expiryYear": expiryYear as Any,
                "rangeEnd": rangeEnd as Any,
                "rangeStart": rangeStart as Any,
                "address": address as Any,
                "cvc": cvc.map { _ in "hidden" } as Any,
                "threeDDirectoryServerResponse": threeDDirectoryServerResponse as Any,
                "threeDPassword": threeDPassword.map { _ in "hidden" } as Any,
                "threeDUsername": threeDUsername as Any,
            ],
            displayStyle: .struct
        )
    }
}
