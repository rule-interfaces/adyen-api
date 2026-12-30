import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Test.Cards {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestCardRangeCreationResult: Hashable, Sendable, JSON.Coded {
        @Named("cardNumberRangeEnd")
        public var cardNumberRangeEnd: String
        @Named("cardNumberRangeStart")
        public var cardNumberRangeStart: String
        @Named("creationResultCode")
        public var creationResultCode: Adyen.Test.Cards.TestCardRangeCreationResult.CreationResultCode
        public var message: String?

        public init(cardNumberRangeEnd: String, cardNumberRangeStart: String, creationResultCode: Adyen.Test.Cards.TestCardRangeCreationResult.CreationResultCode, message: String? = nil) {
            self.cardNumberRangeEnd = cardNumberRangeEnd
            self.cardNumberRangeStart = cardNumberRangeStart
            self.creationResultCode = creationResultCode
            self.message = message
        }
    }
}

extension Adyen.Test.Cards.TestCardRangeCreationResult.CreationResultCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALREADY_EXISTS": .alreadyExists
            case "CREATED": .created
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alreadyExists: "ALREADY_EXISTS"
        case .created: "CREATED"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Adyen.Test.Cards.TestCardRangeCreationResult {
    public enum CreationResultCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alreadyExists
        case created
        case error
        case other(String)
    }
}

extension Adyen.Test.Cards.TestCardRangeCreationResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "cardNumberRangeEnd": "hidden",
                "cardNumberRangeStart": "hidden",
                "creationResultCode": creationResultCode as Any,
                "message": message as Any,
            ],
            displayStyle: .struct
        )
    }
}
