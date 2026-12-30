public import Adyen

extension Adyen.Webhooks {
    public enum Transactions {}
}

extension Adyen.Webhooks.Transactions {
    public typealias Failure = Adyen.Failure
}
