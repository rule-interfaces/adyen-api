import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalAssignment: Hashable, Sendable, JSON.Coded {
        @Named("companyId")
        public var companyId: String
        public var status: Adyen.Management.TerminalAssignment.Status
        @Named("merchantId")
        public var merchantId: String?
        @Named("reassignmentTarget")
        public var reassignmentTarget: Adyen.Management.TerminalReassignmentTarget?
        @Named("storeId")
        public var storeId: String?

        public init(
            companyId: String,
            status: Adyen.Management.TerminalAssignment.Status,
            merchantId: String? = nil,
            reassignmentTarget: Adyen.Management.TerminalReassignmentTarget? = nil,
            storeId: String? = nil
        ) {
            self.companyId = companyId
            self.status = status
            self.merchantId = merchantId
            self.reassignmentTarget = reassignmentTarget
            self.storeId = storeId
        }
    }
}

extension Adyen.Management.TerminalAssignment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boarded": .boarded
            case "deployed": .deployed
            case "inventory": .inventory
            case "reassignmentInProgress": .reassignmentInProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boarded: "boarded"
        case .deployed: "deployed"
        case .inventory: "inventory"
        case .reassignmentInProgress: "reassignmentInProgress"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.TerminalAssignment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boarded
        case deployed
        case inventory
        case reassignmentInProgress
        case other(String)
    }
}
