import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentPage: Hashable, Sendable, JSON.Coded {
        @Named("pageName")
        public var pageName: String?
        @Named("pageNumber")
        public var pageNumber: Int32?
        public var type: Adyen.Legal.Entity.DocumentPage.TypeValue?

        public init(pageName: String? = nil, pageNumber: Int32? = nil, type: Adyen.Legal.Entity.DocumentPage.TypeValue? = nil) {
            self.pageName = pageName
            self.pageNumber = pageNumber
            self.type = type
        }
    }
}

extension Adyen.Legal.Entity.DocumentPage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BACK": .back
            case "FRONT": .front
            case "UNDEFINED": .undefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .back: "BACK"
        case .front: "FRONT"
        case .undefined: "UNDEFINED"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.DocumentPage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case back
        case front
        case undefined
        case other(String)
    }
}
