public import Adyen

extension Adyen.Webhooks.Negative {
    public enum Balance {}
}

extension Adyen.Webhooks.Negative.Balance {
    public typealias Failure = Adyen.Failure
}
