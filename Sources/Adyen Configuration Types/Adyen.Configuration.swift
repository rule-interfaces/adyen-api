public import Adyen

extension Adyen {
    public enum Configuration {}
}

extension Adyen.Configuration {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Configuration {
    public static var host: Adyen.Host { .balancePlatform }
}
