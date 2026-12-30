public import Adyen

extension Adyen.Webhooks.Managed {
    public enum Risk {}
}

extension Adyen.Webhooks.Managed.Risk {
    public typealias Failure = Adyen.Failure
}
