public import Adyen

extension Adyen {
    public enum A2A {}
}

extension Adyen.A2A {
    public typealias Failure = Adyen.Failure
}

extension Adyen.A2A {
    public static var host: Adyen.Host { .balancePlatform }
}
