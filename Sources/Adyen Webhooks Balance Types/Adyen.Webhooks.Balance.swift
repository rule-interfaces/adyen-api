public import Adyen

extension Adyen.Webhooks {
    public enum Balance {}
}

extension Adyen.Webhooks.Balance {
    public typealias Failure = Adyen.Failure
}
