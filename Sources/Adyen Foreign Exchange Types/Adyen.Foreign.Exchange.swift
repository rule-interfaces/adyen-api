public import Adyen

extension Adyen.Foreign {
    public enum Exchange {}
}

extension Adyen.Foreign.Exchange {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Foreign.Exchange {
    public static var host: Adyen.Host { .balancePlatform }
}
