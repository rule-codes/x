import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import JSON
import Operation_Walk
import Testing
import X
import X_Test_Support

extension X.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension X.API.Test.Unit {
    @Test
    func `a code is exchanged for a token with a form`() throws {
        let verifier = try IETF.RFC.`7636`.Code.Verifier("dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk")
        let call = X.API.Call.tokens(
            .create(.authorization(code: "code-1", redirect: IETF.RFC.`3986`.URI(unchecked: "https://example.com/back"), verifier: verifier))
        )
        let request = try X.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/2/oauth2/token")
        #expect(request.headers[.contentType].first?.text == "application/x-www-form-urlencoded")
        #expect(
            text(request.content)
                == "grant_type=authorization_code&code=code-1&redirect_uri=https%3A%2F%2Fexample.com%2Fback"
                + "&code_verifier=dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk"
        )
        #expect(try X.API.Laws.reads(call))
    }

    @Test
    func `a refresh token is exchanged for a token with a form`() throws {
        let call = X.API.Call.tokens(.create(.refresh("refresh-1")))
        let request = try X.API.router.request(for: call)

        #expect(request.target.reference == "/2/oauth2/token")
        #expect(text(request.content) == "grant_type=refresh_token&refresh_token=refresh-1")
        #expect(try X.API.Laws.reads(call))
    }

    @Test
    func `the account is read at users me`() throws {
        let call = X.API.Call.users(.me())
        let request = try X.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/2/users/me?user.fields=confirmed_email,profile_image_url")
        #expect(try X.API.Laws.reads(call))
    }

    @Test
    func `an upload begins with its type, size and category as JSON`() throws {
        let call = X.API.Call.uploads(.initialize(X.Upload.Initialize(type: "video/mp4", size: 1_048_576, category: .video)))
        let request = try X.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/2/media/upload/initialize")
        #expect(text(request.content) == #"{"media_type":"video/mp4","total_bytes":1048576,"media_category":"tweet_video"}"#)
        #expect(try X.API.Laws.reads(call))
    }

    @Test
    func `a part is appended as multipart form data with its segment index`() throws {
        let part = X.Upload.Part(segment: 2, media: [0x00, 0x01, 0x02, 0xFF].map(Byte.init(bitPattern:)))
        let call = X.API.Call.uploads(.append(id: "1880028106020515840", part))
        let request = try X.API.router.request(for: call)
        let type = try #require(request.headers[.contentType].first?.text)

        #expect(request.method == .post)
        #expect(request.target.reference == "/2/media/upload/1880028106020515840/append")
        #expect(type.hasPrefix("multipart/form-data; boundary="))
        #expect(text(request.content).contains(#"Content-Disposition: form-data; name="segment_index""#))
        #expect(text(request.content).contains(#"Content-Disposition: form-data; filename="media"; name="media""#))
        #expect(try X.API.Laws.reads(call))
    }

    @Test
    func `an upload is finalized by its id`() throws {
        let call = X.API.Call.uploads(.finalize(id: "1880028106020515840"))
        let request = try X.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/2/media/upload/1880028106020515840/finalize")
        #expect(try X.API.Laws.reads(call))
    }

    @Test
    func `the state of an upload is asked with the command and the id in the query`() throws {
        let call = X.API.Call.uploads(.status(id: "1880028106020515840"))
        let request = try X.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/2/media/upload?command=STATUS&media_id=1880028106020515840")
        #expect(try X.API.Laws.reads(call))
    }

    @Test
    func `a post is created with its text and its media ids as JSON`() throws {
        let call = X.API.Call.posts(.create(X.Post.Create(text: "A film", uploads: ["1880028106020515840"])))
        let request = try X.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/2/tweets")
        #expect(text(request.content) == #"{"text":"A film","media":{"media_ids":["1880028106020515840"]}}"#)
        #expect(try X.API.Laws.reads(call))
    }

    @Test
    func `a page of the account's posts is the path and the query of a list`() throws {
        let page = X.Post.Page(user: "2244994945", start: "2026-12-10T00:00:00Z", count: 5, cursor: "7140dibdnow9c7btw3w29grvxfcgvpb9n9coehpk7xz5i")
        let call = X.API.Call.posts(.list(page))
        let request = try X.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(
            request.target.reference
                == "/2/users/2244994945/tweets?start_time=2026-12-10T00:00:00Z&max_results=5"
                + "&pagination_token=7140dibdnow9c7btw3w29grvxfcgvpb9n9coehpk7xz5i&tweet.fields=attachments&exclude=replies,retweets"
        )
        #expect(try X.API.Laws.reads(call))
    }

    @Test
    func `the consent address carries the client, the scope, the state and the S256 challenge`() throws {
        let verifier = try IETF.RFC.`7636`.Code.Verifier("dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk")
        let consent = try X.Consent(
            client: IETF.RFC.`6749`.Client.Identifier("app"),
            redirect: IETF.RFC.`3986`.URI(unchecked: "https://example.com/back"),
            scope: IETF.RFC.`6749`.Scope("tweet.read users.read"),
            state: IETF.RFC.`6749`.State("state-1"),
            verifier: verifier
        )

        #expect(
            consent.address.value
                == "https://x.com/i/oauth2/authorize?response_type=code&client_id=app&redirect_uri=https%3A%2F%2Fexample.com%2Fback"
                + "&scope=tweet.read+users.read&state=state-1&code_challenge=E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM"
                + "&code_challenge_method=S256"
        )
    }
}

extension X.API.Test.Integration {
    @Test
    func `the root built over the served fake answers each call as the implementation does`() async throws {
        let x = X.API(sending: X.API.served(.holding(.invented, posts: [.invented(1)])))

        #expect(try await x.users.me().data == .invented)
        #expect(try await x.tokens.create(.refresh("refresh-1")) == .invented(2))
        let upload = try await x.uploads.initialize(X.Upload.Initialize(type: "video/mp4", size: 3, category: .video)).data
        try await x.uploads.append(id: upload.id, X.Upload.Part(segment: 0, media: [1, 2, 3].map(Byte.init(bitPattern:))))
        #expect(try await x.uploads.finalize(id: upload.id).data.processing?.state == .pending)
        #expect(try await x.uploads.status(id: upload.id).data == .invented("3", state: .succeeded))
        let post = try await x.posts.create(X.Post.Create(text: "A film", uploads: [upload.id])).data
        #expect(post.media == ["7_3"])
        await #expect(throws: X.Failure.refused(.missing("0"), .notFound)) {
            try await x.uploads.status(id: "0")
        }
        await #expect(throws: X.Failure.refused(.grant, .badRequest)) {
            try await x.tokens.create(.refresh("spent"))
        }
    }

    @Test
    func `a call sent through the answer equals the implementation called directly`() async {
        let x = X.API.holding(.invented, posts: [.invented(1), .invented(2)])
        let uploads = Interface.Path<X.API, X.API>.root.appending(X.API.Structure.uploads.self)
        let posts = Interface.Path<X.API, X.API>.root.appending(X.API.Structure.posts.self)

        #expect(await X.API.Laws.answers(X.Uploads.Status.self, .init(id: "1"), at: uploads, as: x))
        #expect(await X.API.Laws.answers(X.Uploads.Status.self, .init(id: "0"), at: uploads, as: x))
        #expect(await X.API.Laws.answers(X.Posts.List.self, .init(X.Post.Page(user: X.User.invented.id, count: 1)), at: posts, as: x))
    }

    @Test
    func `the walk over the list of posts reads every page`() async throws {
        let all = (1...5).map { X.Post.invented(Cardinal(UInt($0))) }
        let x = X.API(sending: X.API.served(.holding(.invented, posts: all)))
        let limit = try #require(Operation.Walk.Limit(pages: 10, items: 100))
        let posts = try await X.Posts.List.walk(on: x.posts, from: X.Post.Page(user: X.User.invented.id, count: 2), limit: limit)

        #expect(posts == all)
    }

    @Test
    func `the recording double of the root records each call as the root's call`() async throws {
        let recording = Interface.Recording<X.API.Call>()
        let x = X.API(answering: Interface.Recorded(X.API.holding(.invented, posts: []), in: recording))

        _ = try await x.users.me()
        _ = try await x.uploads.status(id: "1")

        #expect(recording.calls == [.users(.me()), .uploads(.status(id: "1"))])
    }
}

extension X.API.Test.Unit {
    @Test
    func `a processing problem reads its code as a number`() throws {
        let text = #"{"code":1,"name":"InvalidMedia","message":"Unsupported"}"#
        let content = Array(text.utf8).map(Byte.init(bitPattern:))
        let problem = try X.Upload.Processing.Problem.coder.parse(content.span)

        #expect(problem == X.Upload.Processing.Problem(code: 1, name: "InvalidMedia", message: "Unsupported"))
    }

    @Test
    func `a user reads its confirmed email and its picture`() throws {
        let text = #"{"data":{"id":"1","username":"ada","name":"Ada","confirmed_email":"ada@example.com","profile_image_url":"https://pbs.twimg.com/a.jpg"}}"#
        let content = Array(text.utf8).map(Byte.init(bitPattern:))
        let user = try X.Data<X.User>.coder.parse(content.span).data

        #expect(user.email == "ada@example.com")
        #expect(user.picture?.description == "https://pbs.twimg.com/a.jpg")
    }
}
