public import Adyen

extension Adyen.Payments {
    public enum App {}
}

extension Adyen.Payments.App {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Payments.App {
    public static var host: Adyen.Host { .management }
}
