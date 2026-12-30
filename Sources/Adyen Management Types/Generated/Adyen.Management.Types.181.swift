import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var category: Adyen.Management.Notification.Category?
        public var details: String?
        public var enabled: Bool?
        @Named("showButton")
        public var showButton: Bool?
        public var title: String?

        public init(category: Adyen.Management.Notification.Category? = nil, details: String? = nil, enabled: Bool? = nil, showButton: Bool? = nil, title: String? = nil) {
            self.category = category
            self.details = details
            self.enabled = enabled
            self.showButton = showButton
            self.title = title
        }
    }
}

extension Adyen.Management.Notification.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SaleWakeUp": .saleWakeUp
            case "KeyPressed": .keyPressed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saleWakeUp: "SaleWakeUp"
        case .keyPressed: "KeyPressed"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.Notification {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saleWakeUp
        case keyPressed
        case other(String)
    }
}
