public import Adyen

extension Adyen.Webhooks {
    public enum Accounting {}
}

extension Adyen.Webhooks.Accounting {
    public typealias Failure = Adyen.Failure
}
