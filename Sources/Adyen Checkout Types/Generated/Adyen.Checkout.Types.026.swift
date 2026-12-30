import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutOutgoingForwardRequest: Hashable, Sendable, JSON.Coded {
        public var body: String
        @Named("httpMethod")
        public var httpMethod: Adyen.Checkout.CheckoutOutgoingForwardRequest.HttpMethod
        public var credentials: String?
        public var headers: [String: String]?
        @Named("urlSuffix")
        public var urlSuffix: String?

        public init(body: String, httpMethod: Adyen.Checkout.CheckoutOutgoingForwardRequest.HttpMethod, credentials: String? = nil, headers: [String: String]? = nil, urlSuffix: String? = nil) {
            self.body = body
            self.httpMethod = httpMethod
            self.credentials = credentials
            self.headers = headers
            self.urlSuffix = urlSuffix
        }
    }
}

extension Adyen.Checkout.CheckoutOutgoingForwardRequest.HttpMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "post": .post
            case "put": .put
            case "patch": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "post"
        case .put: "put"
        case .patch: "patch"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.CheckoutOutgoingForwardRequest {
    public enum HttpMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case put
        case patch
        case other(String)
    }
}
