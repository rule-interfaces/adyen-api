public import Adyen

extension Adyen {
    public enum Devices {}
}

extension Adyen.Devices {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Devices {
    public static var host: Adyen.Host { .management }
}
