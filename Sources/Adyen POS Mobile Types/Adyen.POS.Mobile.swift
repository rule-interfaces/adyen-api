public import Adyen

extension Adyen.POS {
    public enum Mobile {}
}

extension Adyen.POS.Mobile {
    public typealias Failure = Adyen.Failure
}

extension Adyen.POS.Mobile {
    public static var host: Adyen.Host { .checkout }
}
