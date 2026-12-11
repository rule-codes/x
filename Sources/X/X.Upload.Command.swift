public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension X.Upload {
    @frozen public enum Command: String, Hashable, Sendable {
        case status = "STATUS"
    }
}

extension X.Upload.Command: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = Void

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
        guard try HTTP.Query.Field<String>("command").parse(&input) == rawValue else { throw .mismatch }
    }

    public func serialize(_ output: Void, into buffer: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
        try HTTP.Query.Field<String>("command").serialize(rawValue, into: &buffer)
    }
}
