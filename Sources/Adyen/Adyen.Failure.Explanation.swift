import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var errorCode: String?
        public var message: String?
        public var detail: String?
        public var title: String?
        public var pspReference: String?
        public var requestId: String?

        public init(
            errorCode: String? = nil,
            message: String? = nil,
            detail: String? = nil,
            title: String? = nil,
            pspReference: String? = nil,
            requestId: String? = nil
        ) {
            self.errorCode = errorCode
            self.message = message
            self.detail = detail
            self.title = title
            self.pspReference = pspReference
            self.requestId = requestId
        }
    }
}

extension Adyen.Failure.Explanation {
    public var reason: String? { message ?? detail ?? title }

    public var reference: String? { pspReference ?? requestId }
}
