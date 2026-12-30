public import Adyen

extension Adyen.Webhooks {
    public enum Standard {}
}

extension Adyen.Webhooks.Standard {
    public typealias Failure = Adyen.Failure
}
