public import Coder
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import IETF_RFC_9110

extension X.Post.Page {
    @frozen public struct Target: Sendable {
        public init() {}
    }
}

extension X.Post.Page.Target: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = X.Post.Page

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Request) throws(HTTP.Router.Error) -> X.Post.Page {
        let user = try HTTP.Segment.Value<X.User.ID>().parse(&input)
        try HTTP.Segments("tweets").parse(&input)
        let query = try HTTP.Query.form(X.Post.Page.Query.self).parse(&input)
        return X.Post.Page(
            user: user,
            start: query.start,
            count: query.count,
            cursor: query.cursor,
            fields: query.fields,
            exclude: query.exclude
        )
    }

    public func serialize(_ output: X.Post.Page, into buffer: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
        try HTTP.Segment.Value<X.User.ID>().serialize(output.user, into: &buffer)
        try HTTP.Segments("tweets").serialize((), into: &buffer)
        let query = X.Post.Page.Query(
            start: output.start,
            count: output.count,
            cursor: output.cursor,
            fields: output.fields,
            exclude: output.exclude
        )
        try HTTP.Query.form(X.Post.Page.Query.self).serialize(query, into: &buffer)
    }
}
