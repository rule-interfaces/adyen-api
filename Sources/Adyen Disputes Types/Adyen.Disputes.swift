public import Adyen

extension Adyen {
    public enum Disputes {}
}

extension Adyen.Disputes {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Disputes {
    public static var host: Adyen.Host { .customerArea }
}
