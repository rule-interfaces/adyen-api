import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViasName: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String?
        public var gender: Adyen.Webhooks.Platforms.ViasName.Gender?
        public var infix: String?
        @Named("lastName")
        public var lastName: String?

        public init(firstName: String? = nil, gender: Adyen.Webhooks.Platforms.ViasName.Gender? = nil, infix: String? = nil, lastName: String? = nil) {
            self.firstName = firstName
            self.gender = gender
            self.infix = infix
            self.lastName = lastName
        }
    }
}

extension Adyen.Webhooks.Platforms.ViasName.Gender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALE": .male
            case "FEMALE": .female
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .male: "MALE"
        case .female: "FEMALE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.ViasName {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case male
        case female
        case unknown
        case other(String)
    }
}
