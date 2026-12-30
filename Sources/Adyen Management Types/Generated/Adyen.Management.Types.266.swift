import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionDescriptionResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("doingBusinessAsName")
        public var doingBusinessAsName: String?
        public var type: Adyen.Management.TransactionDescriptionResponseInfo.TypeValue?

        public init(doingBusinessAsName: String? = nil, type: Adyen.Management.TransactionDescriptionResponseInfo.TypeValue? = nil) {
            self.doingBusinessAsName = doingBusinessAsName
            self.type = type
        }
    }
}

extension Adyen.Management.TransactionDescriptionResponseInfo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "dynamic": .dynamic
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .dynamic: "dynamic"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.TransactionDescriptionResponseInfo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case dynamic
        case fixed
        case other(String)
    }
}
