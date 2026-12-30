import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Adyen.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Adyen.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Adyen.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Adyen.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Adyen.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Adyen.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(
            input.status,
            code: explanation?.errorCode,
            reason: explanation?.reason.map(Adyen.Failure.redacting),
            reference: explanation?.reference,
            challenge: input.headers[.wwwAuthenticate].first?.text
        )
    }

    public func serialize(_ output: Adyen.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason, let reference, let challenge) = output else { throw .unprintable }
        buffer.status = status
        if let challenge {
            do throws(IETF.RFC.`9110`.Field.Error) {
                buffer.headers.append(IETF.RFC.`9110`.Field(name: .wwwAuthenticate, value: try .init(challenge)))
            } catch {
                throw .unprintable
            }
        }
        guard code != nil || reason != nil || reference != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Adyen.Failure.Explanation.coder.serialize(
                .init(errorCode: code, message: reason, pspReference: reference),
                into: &text
            )
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Adyen.Failure.Refusal: Swift.Equatable {}
extension Adyen.Failure.Refusal: Swift.Hashable {}
