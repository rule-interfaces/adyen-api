public import Adyen

extension Adyen {
    public enum Payment {}
}

extension Adyen.Payment {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Payment {
    public static var host: Adyen.Host { .payment }
}
