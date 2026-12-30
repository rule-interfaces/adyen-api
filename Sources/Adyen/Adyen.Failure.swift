public import IETF_RFC_9110

extension Adyen {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: String?, reason: String?, reference: String?, challenge: String?)
        case unreachable
        case unreadable
    }
}
