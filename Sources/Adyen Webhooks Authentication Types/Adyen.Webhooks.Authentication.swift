public import Adyen

extension Adyen.Webhooks {
    public enum Authentication {}
}

extension Adyen.Webhooks.Authentication {
    public typealias Failure = Adyen.Failure
}
