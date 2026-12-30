import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HULocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public let type: Adyen.Transfers.HULocalAccountIdentification.TypeValue

        public init(accountNumber: String) {
            self.accountNumber = accountNumber
            self.type = .huLocal
        }

        private init(accountNumber: String, type: Adyen.Transfers.HULocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.type = type
        }
    }
}

extension Adyen.Transfers.HULocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.HULocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case huLocal
    }
}
