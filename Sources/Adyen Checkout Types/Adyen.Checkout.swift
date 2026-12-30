public import Adyen

extension Adyen {
    public enum Checkout {}
}

extension Adyen.Checkout {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Checkout {
    public static var host: Adyen.Host { .checkout }
}
