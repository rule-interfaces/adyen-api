import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payments.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoardingTokenResponse: Hashable, Sendable, JSON.Coded {
        @Named("boardingToken")
        public var boardingToken: String
        @Named("installationId")
        public var installationId: String

        public init(boardingToken: String, installationId: String) {
            self.boardingToken = boardingToken
            self.installationId = installationId
        }
    }
}

extension Adyen.Payments.App.BoardingTokenResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "boardingToken": "hidden",
                "installationId": installationId as Any,
            ],
            displayStyle: .struct
        )
    }
}
