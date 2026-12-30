import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationData: Hashable, Sendable, JSON.Coded {
        @Named("attemptAuthentication")
        public var attemptAuthentication: Adyen.Checkout.AuthenticationData.AttemptAuthentication?
        @Named("authenticationOnly")
        public var authenticationOnly: Bool?
        @Named("threeDSRequestData")
        public var threeDsRequestData: Adyen.Checkout.ThreeDSRequestData?

        public init(
            attemptAuthentication: Adyen.Checkout.AuthenticationData.AttemptAuthentication? = nil,
            authenticationOnly: Bool? = nil,
            threeDsRequestData: Adyen.Checkout.ThreeDSRequestData? = nil
        ) {
            self.attemptAuthentication = attemptAuthentication
            self.authenticationOnly = authenticationOnly
            self.threeDsRequestData = threeDsRequestData
        }
    }
}

extension Adyen.Checkout.AuthenticationData.AttemptAuthentication {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AuthenticationData {
    public enum AttemptAuthentication: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}
