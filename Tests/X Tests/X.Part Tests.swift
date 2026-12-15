import Byte
import Cardinal
import Coder
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Testing
import X

@Suite
struct `X.Part Tests` {

    @Test
    func `a page of posts reads back the user and query it prints`() throws {
        let page = X.Post.Page(user: "42", count: Cardinal(5), cursor: X.Cursor("next"))
        var request = HTTP.Router.Request(method: .get, target: .asterisk)
        try X.Post.Page.Target().serialize(page, into: &request)
        #expect(request.target.reference?.hasPrefix("/42/tweets?") == true)
        #expect(try X.Post.Page.Target().parse(&request) == page)
    }

    @Test
    func `the status command reads only the command it prints`() throws {
        var request = HTTP.Router.Request(method: .get, target: .asterisk)
        try X.Upload.Command.status.serialize((), into: &request)
        #expect(request.target.reference == "/?command=STATUS")
        try X.Upload.Command.status.parse(&request)

        var other = HTTP.Router.Request(method: .get, target: try HTTP.Target("/?command=INIT"))
        #expect(throws: HTTP.Router.Error.mismatch) { try X.Upload.Command.status.parse(&other) }
    }

    @Test
    func `a part of an upload reads back the segment and media it prints as multipart form data`() throws {
        let part = X.Upload.Part(segment: Cardinal(3), media: ([0, 1, 2, 255] as [UInt8]).map(Byte.init(bitPattern:)))
        var request = HTTP.Router.Request(method: .post, target: .asterisk)
        try X.Upload.Part.Multipart().serialize(part, into: &request)
        #expect(request.headers[.contentType].first?.text.hasPrefix("multipart/form-data") == true)
        #expect(try X.Upload.Part.Multipart().parse(&request) == part)
    }
}
