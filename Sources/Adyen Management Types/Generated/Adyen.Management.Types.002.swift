import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidApp: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Adyen.Management.AndroidApp.Status
        public var description: String?
        @Named("errorCode")
        public var errorCode: String?
        public var errors: [Adyen.Management.AndroidAppError]?
        public var label: String?
        @Named("packageName")
        public var packageName: String?
        @Named("versionCode")
        public var versionCode: Int32?
        @Named("versionName")
        public var versionName: String?

        public init(
            id: String,
            status: Adyen.Management.AndroidApp.Status,
            description: String? = nil,
            errorCode: String? = nil,
            errors: [Adyen.Management.AndroidAppError]? = nil,
            label: String? = nil,
            packageName: String? = nil,
            versionCode: Int32? = nil,
            versionName: String? = nil
        ) {
            self.id = id
            self.status = status
            self.description = description
            self.errorCode = errorCode
            self.errors = errors
            self.label = label
            self.packageName = packageName
            self.versionCode = versionCode
            self.versionName = versionName
        }
    }
}

extension Adyen.Management.AndroidApp.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "archived": .archived
            case "error": .error
            case "invalid": .invalid
            case "processing": .processing
            case "ready": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archived: "archived"
        case .error: "error"
        case .invalid: "invalid"
        case .processing: "processing"
        case .ready: "ready"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.AndroidApp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case archived
        case error
        case invalid
        case processing
        case ready
        case other(String)
    }
}
