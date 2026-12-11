import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension X.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension X.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = X.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> X.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        guard let content = input.content else { throw .malformed }
        let error: X.Error
        do throws(JSON.Error) {
            error = try X.Error.coder.parse(content.span)
        } catch {
            throw .malformed
        }
        input.content = nil
        return .refused(error, input.status)
    }

    public func serialize(_ output: X.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let error, let status) = output else { throw .unprintable }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try X.Error.coder.serialize(error, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.status = status
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}
