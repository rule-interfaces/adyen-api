import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayAtTable: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMethod")
        public var authenticationMethod: Adyen.Management.PayAtTable.AuthenticationMethod?
        @Named("enablePayAtTable")
        public var enablePayAtTable: Bool?
        @Named("paymentInstrument")
        public var paymentInstrument: Adyen.Management.PayAtTable.PaymentInstrument?

        public init(
            authenticationMethod: Adyen.Management.PayAtTable.AuthenticationMethod? = nil,
            enablePayAtTable: Bool? = nil,
            paymentInstrument: Adyen.Management.PayAtTable.PaymentInstrument? = nil
        ) {
            self.authenticationMethod = authenticationMethod
            self.enablePayAtTable = enablePayAtTable
            self.paymentInstrument = paymentInstrument
        }
    }
}

extension Adyen.Management.PayAtTable.AuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MAGSWIPE": .magswipe
            case "MKE": .mke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .magswipe: "MAGSWIPE"
        case .mke: "MKE"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.PayAtTable.PaymentInstrument {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Cash": .cash
            case "Card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cash: "Cash"
        case .card: "Card"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.PayAtTable {
    public enum AuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case magswipe
        case mke
        case other(String)
    }
}

extension Adyen.Management.PayAtTable {
    public enum PaymentInstrument: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cash
        case card
        case other(String)
    }
}
