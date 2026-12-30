import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HKLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("clearingCode")
        public var clearingCode: String
        public let type: Adyen.Webhooks.Transfers.HKLocalAccountIdentification.TypeValue

        public init(accountNumber: String, clearingCode: String) {
            self.accountNumber = accountNumber
            self.clearingCode = clearingCode
            self.type = .hkLocal
        }

        private init(accountNumber: String, clearingCode: String, type: Adyen.Webhooks.Transfers.HKLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.clearingCode = clearingCode
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Transfers.HKLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transfers.HKLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hkLocal
    }
}
