public import Adyen

extension Adyen.Webhooks {
    public enum Tokenization {}
}

extension Adyen.Webhooks.Tokenization {
    public typealias Failure = Adyen.Failure
}
