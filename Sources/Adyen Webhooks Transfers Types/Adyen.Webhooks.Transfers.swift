public import Adyen

extension Adyen.Webhooks {
    public enum Transfers {}
}

extension Adyen.Webhooks.Transfers {
    public typealias Failure = Adyen.Failure
}
