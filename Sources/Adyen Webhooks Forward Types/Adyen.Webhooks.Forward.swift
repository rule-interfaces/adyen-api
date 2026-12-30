public import Adyen

extension Adyen.Webhooks {
    public enum Forward {}
}

extension Adyen.Webhooks.Forward {
    public typealias Failure = Adyen.Failure
}
