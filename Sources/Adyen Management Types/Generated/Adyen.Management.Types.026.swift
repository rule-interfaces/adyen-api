import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connectivity: Hashable, Sendable, JSON.Coded {
        @Named("sim2Apn")
        public var sim2Apn: String?
        @Named("simcardStatus")
        public var simcardStatus: Adyen.Management.Connectivity.SimcardStatus?
        @Named("terminalIPAddressURL")
        public var terminalIpAddressUrl: Adyen.Management.EventUrl?

        public init(sim2Apn: String? = nil, simcardStatus: Adyen.Management.Connectivity.SimcardStatus? = nil, terminalIpAddressUrl: Adyen.Management.EventUrl? = nil) {
            self.sim2Apn = sim2Apn
            self.simcardStatus = simcardStatus
            self.terminalIpAddressUrl = terminalIpAddressUrl
        }
    }
}

extension Adyen.Management.Connectivity.SimcardStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVATED": .activated
            case "INVENTORY": .inventory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activated: "ACTIVATED"
        case .inventory: "INVENTORY"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.Connectivity {
    public enum SimcardStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activated
        case inventory
        case other(String)
    }
}
