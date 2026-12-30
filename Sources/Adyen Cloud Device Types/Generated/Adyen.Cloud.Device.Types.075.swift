import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        @Named("Result")
        public var result: Adyen.Cloud.Device.Response.Result
        @Named("ErrorCondition")
        public var errorCondition: Adyen.Cloud.Device.Response.ErrorCondition?
        @Named("AdditionalResponse")
        public var additionalResponse: String?

        public init(result: Adyen.Cloud.Device.Response.Result, errorCondition: Adyen.Cloud.Device.Response.ErrorCondition? = nil, additionalResponse: String? = nil) {
            self.result = result
            self.errorCondition = errorCondition
            self.additionalResponse = additionalResponse
        }
    }
}

extension Adyen.Cloud.Device.Response.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Success": .success
            case "Failure": .failure
            case "Partial": .partial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "Success"
        case .failure: "Failure"
        case .partial: "Partial"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.Response.ErrorCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Aborted": .aborted
            case "Busy": .busy
            case "Cancel": .cancel
            case "DeviceOut": .deviceOut
            case "InsertedCard": .insertedCard
            case "InProgress": .inProgress
            case "LoggedOut": .loggedOut
            case "MessageFormat": .messageFormat
            case "NotAllowed": .notAllowed
            case "NotFound": .notFound
            case "PaymentRestriction": .paymentRestriction
            case "Refusal": .refusal
            case "UnavailableDevice": .unavailableDevice
            case "UnavailableService": .unavailableService
            case "InvalidCard": .invalidCard
            case "UnreachableHost": .unreachableHost
            case "WrongPIN": .wrongPin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aborted: "Aborted"
        case .busy: "Busy"
        case .cancel: "Cancel"
        case .deviceOut: "DeviceOut"
        case .insertedCard: "InsertedCard"
        case .inProgress: "InProgress"
        case .loggedOut: "LoggedOut"
        case .messageFormat: "MessageFormat"
        case .notAllowed: "NotAllowed"
        case .notFound: "NotFound"
        case .paymentRestriction: "PaymentRestriction"
        case .refusal: "Refusal"
        case .unavailableDevice: "UnavailableDevice"
        case .unavailableService: "UnavailableService"
        case .invalidCard: "InvalidCard"
        case .unreachableHost: "UnreachableHost"
        case .wrongPin: "WrongPIN"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.Response {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case partial
        case other(String)
    }
}

extension Adyen.Cloud.Device.Response {
    public enum ErrorCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aborted
        case busy
        case cancel
        case deviceOut
        case insertedCard
        case inProgress
        case loggedOut
        case messageFormat
        case notAllowed
        case notFound
        case paymentRestriction
        case refusal
        case unavailableDevice
        case unavailableService
        case invalidCard
        case unreachableHost
        case wrongPin
        case other(String)
    }
}
