import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JCBInfo: Hashable, Sendable, JSON.Coded {
        @Named("midNumber")
        public var midNumber: String?
        @Named("reuseMidNumber")
        public var reuseMidNumber: Bool?
        @Named("serviceLevel")
        public var serviceLevel: Adyen.Management.JCBInfo.ServiceLevel?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionInfo?

        public init(
            midNumber: String? = nil,
            reuseMidNumber: Bool? = nil,
            serviceLevel: Adyen.Management.JCBInfo.ServiceLevel? = nil,
            transactionDescription: Adyen.Management.TransactionDescriptionInfo? = nil
        ) {
            self.midNumber = midNumber
            self.reuseMidNumber = reuseMidNumber
            self.serviceLevel = serviceLevel
            self.transactionDescription = transactionDescription
        }
    }
}

extension Adyen.Management.JCBInfo.ServiceLevel {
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

extension Adyen.Management.JCBInfo {
    public enum ServiceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noContract
        case gatewayContract
        case paymentDesignatorContract
        case other(String)
    }
}
