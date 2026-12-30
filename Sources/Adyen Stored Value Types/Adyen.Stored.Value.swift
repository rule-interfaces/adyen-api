public import Adyen

extension Adyen.Stored {
    public enum Value {}
}

extension Adyen.Stored.Value {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Stored.Value {
    public static var host: Adyen.Host { .payment }
}
