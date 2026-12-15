#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_6749
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import X
    import X_HTTP_Client
    import X_Test_Support

    extension X.Consent {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension X.Consent.Test.Integration {
        @Test
        func `the account's client sends each call to X's origin with the access token as bearer`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = X.API.served(.holding(.invented, posts: []))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let x = X.API(over: try X.client(access: "access-1", over: network))

            #expect(try await x.users.me().data == .invented)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.x.com/2/users/me?user.fields=confirmed_email,profile_image_url")
            #expect(request.headers[.authorization].first?.text == "Bearer access-1")
        }

        @Test
        func `the app's client asks for a token with the app's id and secret as Basic`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = X.API.served(.holding(.invented, posts: []))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let password = IETF.RFC.`6749`.Client.Password(
                identifier: try IETF.RFC.`6749`.Client.Identifier("app"),
                secret: try IETF.RFC.`6749`.Client.Secret("secret")
            )
            let tokens = X.Tokens(over: try X.client(app: password, over: network))

            #expect(try await tokens.create(.refresh("refresh-1")) == .invented(2))
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.x.com/2/oauth2/token")
            #expect(request.headers[.authorization].first?.text == "Basic YXBwOnNlY3JldA==")
        }
    }
#endif
