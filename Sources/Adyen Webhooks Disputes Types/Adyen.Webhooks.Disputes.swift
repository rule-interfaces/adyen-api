public import Adyen

extension Adyen.Webhooks {
    public enum Disputes {}
}

extension Adyen.Webhooks.Disputes {
    public typealias Failure = Adyen.Failure
}
