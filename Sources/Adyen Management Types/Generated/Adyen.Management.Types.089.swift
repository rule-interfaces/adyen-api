import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmexInfo: Hashable, Sendable, JSON.Coded {
        @Named("serviceLevel")
        public var serviceLevel: Adyen.Management.AmexInfo.ServiceLevel
        @Named("midNumber")
        public var midNumber: String?
        @Named("reuseMidNumber")
        public var reuseMidNumber: Bool?

        public init(serviceLevel: Adyen.Management.AmexInfo.ServiceLevel, midNumber: String? = nil, reuseMidNumber: Bool? = nil) {
            self.serviceLevel = serviceLevel
            self.midNumber = midNumber
            self.reuseMidNumber = reuseMidNumber
        }
    }
}

extension Adyen.Management.AmexInfo.ServiceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "noContract": .noContract
            case "gatewayContract": .gatewayContract
            case "paymentDesignatorContract": .paymentDesignatorContract
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noContract: "noContract"
        case .gatewayContract: "gatewayContract"
        case .paymentDesignatorContract: "paymentDesignatorContract"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.AmexInfo {
    public enum ServiceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noContract
        case gatewayContract
        case paymentDesignatorContract
        case other(String)
    }
}
