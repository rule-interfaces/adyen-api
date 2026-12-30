import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnableServiceRequest: Hashable, Sendable, JSON.Coded {
        @Named("TransactionAction")
        public var transactionAction: Adyen.Cloud.Device.EnableServiceRequest.TransactionAction
        @Named("ServicesEnabled")
        public var servicesEnabled: [Adyen.Cloud.Device.EnableServiceRequest.ServicesEnabled]?
        @Named("DisplayOutput")
        public var displayOutput: Adyen.Cloud.Device.DisplayOutput?

        public init(
            transactionAction: Adyen.Cloud.Device.EnableServiceRequest.TransactionAction,
            servicesEnabled: [Adyen.Cloud.Device.EnableServiceRequest.ServicesEnabled]? = nil,
            displayOutput: Adyen.Cloud.Device.DisplayOutput? = nil
        ) {
            self.transactionAction = transactionAction
            self.servicesEnabled = servicesEnabled
            self.displayOutput = displayOutput
        }
    }
}

extension Adyen.Cloud.Device.EnableServiceRequest.TransactionAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "StartTransaction": .startTransaction
            case "AbortTransaction": .abortTransaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .startTransaction: "StartTransaction"
        case .abortTransaction: "AbortTransaction"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.EnableServiceRequest.ServicesEnabled {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CardAcquisition": .cardAcquisition
            case "Payment": .payment
            case "Loyalty": .loyalty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardAcquisition: "CardAcquisition"
        case .payment: "Payment"
        case .loyalty: "Loyalty"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.EnableServiceRequest {
    public enum TransactionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startTransaction
        case abortTransaction
        case other(String)
    }
}

extension Adyen.Cloud.Device.EnableServiceRequest {
    public enum ServicesEnabled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardAcquisition
        case payment
        case loyalty
        case other(String)
    }
}
