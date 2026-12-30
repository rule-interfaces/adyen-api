public import Adyen

extension Adyen.Webhooks {
    public enum Payments {}
}

extension Adyen.Webhooks.Payments {
    public typealias Failure = Adyen.Failure
}
