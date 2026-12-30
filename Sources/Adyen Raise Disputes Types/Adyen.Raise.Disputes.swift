public import Adyen

extension Adyen.Raise {
    public enum Disputes {}
}

extension Adyen.Raise.Disputes {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Raise.Disputes {
    public static var host: Adyen.Host { .balancePlatform }
}
