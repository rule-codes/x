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

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>

    public var body: some HTTP.Router.`Protocol`<X.Post.Page> {
        Coder.Witness(HTTP.Router.Request.self, HTTP.Router.Request.self) {
            HTTP.Segment.Value<X.User.ID>()
            "tweets"
            HTTP.Query.form(X.Post.Page.Query.self)
        }
        .map(
            to: { parts in
                X.Post.Page(
                    user: parts.first,
                    start: parts.second.start,
                    count: parts.second.count,
                    cursor: parts.second.cursor,
                    fields: parts.second.fields,
                    exclude: parts.second.exclude
                )
            },
            from: { page in
                Pair(
                    page.user,
                    X.Post.Page.Query(
                        start: page.start,
                        count: page.count,
                        cursor: page.cursor,
                        fields: page.fields,
                        exclude: page.exclude
                    )
                )
            }
        )
    }
}
