public import Adyen

extension Adyen.Webhooks.Relayed {
    public enum Authorisation {}
}

extension Adyen.Webhooks.Relayed.Authorisation {
    public typealias Failure = Adyen.Failure
}
