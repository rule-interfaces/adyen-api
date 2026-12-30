import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloseAccountResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Account.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?
        public var status: Adyen.Platforms.Account.CloseAccountResponse.Status?

        public init(
            accountCode: String? = nil,
            invalidFields: [Adyen.Platforms.Account.ErrorFieldType]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil,
            status: Adyen.Platforms.Account.CloseAccountResponse.Status? = nil
        ) {
            self.accountCode = accountCode
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.resultCode = resultCode
            self.status = status
        }
    }
}

extension Adyen.Platforms.Account.CloseAccountResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Closed": .closed
            case "Inactive": .inactive
            case "Suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .closed: "Closed"
        case .inactive: "Inactive"
        case .suspended: "Suspended"
        case .other(let value): value
        }
    }
}

extension Adyen.Platforms.Account.CloseAccountResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}
