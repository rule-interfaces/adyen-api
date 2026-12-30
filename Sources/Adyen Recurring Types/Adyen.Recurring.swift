public import Adyen

extension Adyen {
    public enum Recurring {}
}

extension Adyen.Recurring {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Recurring {
    public static var host: Adyen.Host { .payment }
}
