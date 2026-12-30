public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConnectivityCellular: Hashable, Sendable, JSON.Coded {
        public var iccid: String?
        public var iccid2: String?
        public var status: Adyen.Management.TerminalConnectivityCellular.Status?

        public init(iccid: String? = nil, iccid2: String? = nil, status: Adyen.Management.TerminalConnectivityCellular.Status? = nil) {
            self.iccid = iccid
            self.iccid2 = iccid2
            self.status = status
        }
    }
}

extension Adyen.Management.TerminalConnectivityCellular.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "activated": .activated
            case "deactivated": .deactivated
            case "deprecated": .deprecated
            case "inventory": .inventory
            case "readyForActivation": .readyForActivation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activated: "activated"
        case .deactivated: "deactivated"
        case .deprecated: "deprecated"
        case .inventory: "inventory"
        case .readyForActivation: "readyForActivation"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.TerminalConnectivityCellular {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activated
        case deactivated
        case deprecated
        case inventory
        case readyForActivation
        case other(String)
    }
}
