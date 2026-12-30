import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DinersInfo: Hashable, Sendable, JSON.Coded {
        @Named("reuseMidNumber")
        public var reuseMidNumber: Bool
        @Named("midNumber")
        public var midNumber: String?
        @Named("serviceLevel")
        public var serviceLevel: Adyen.Management.DinersInfo.ServiceLevel?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionInfo?

        public init(
            reuseMidNumber: Bool,
            midNumber: String? = nil,
            serviceLevel: Adyen.Management.DinersInfo.ServiceLevel? = nil,
            transactionDescription: Adyen.Management.TransactionDescriptionInfo? = nil
        ) {
            self.reuseMidNumber = reuseMidNumber
            self.midNumber = midNumber
            self.serviceLevel = serviceLevel
            self.transactionDescription = transactionDescription
        }
    }
}

extension Adyen.Management.DinersInfo.ServiceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "noContract": .noContract
            case "gatewayContract": .gatewayContract
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noContract: "noContract"
        case .gatewayContract: "gatewayContract"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.DinersInfo {
    public enum ServiceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noContract
        case gatewayContract
        case other(String)
    }
}
