public import Adyen

extension Adyen {
    public enum Capital {}
}

extension Adyen.Capital {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Capital {
    public static var host: Adyen.Host { .balancePlatform }
}
