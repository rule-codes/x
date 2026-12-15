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

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<Void> {
        HTTP.Query.Field<String>("command").map(
            to: { text throws(HTTP.Router.Error) in
                guard text == rawValue else { throw .mismatch }
            },
            from: { rawValue }
        )
    }
}
