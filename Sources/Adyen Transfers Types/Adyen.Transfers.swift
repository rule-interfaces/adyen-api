public import Adyen

extension Adyen {
    public enum Transfers {}
}

extension Adyen.Transfers {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Transfers {
    public static var host: Adyen.Host { .balancePlatform }
}
