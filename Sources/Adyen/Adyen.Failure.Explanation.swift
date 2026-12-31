import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Adyen.Failure {
    @Memberwise
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var errorCode: String?
        public var message: String?
        public var detail: String?
        public var title: String?
        public var pspReference: String?
        public var requestId: String?
    }
}

extension Adyen.Failure.Explanation {
    public var reason: String? { message ?? detail ?? title }

    public var reference: String? { pspReference ?? requestId }
}
