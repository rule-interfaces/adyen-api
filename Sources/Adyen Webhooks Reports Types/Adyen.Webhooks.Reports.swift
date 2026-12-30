public import Adyen

extension Adyen.Webhooks {
    public enum Reports {}
}

extension Adyen.Webhooks.Reports {
    public typealias Failure = Adyen.Failure
}
