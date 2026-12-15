import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension X {
    @Coded(nulls: .omitted)
    @frozen public struct User: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: ID
        public var username: String
        public var name: String?
        @Named("confirmed_email")
        public var email: String?
        @Named("profile_image_url")
        public var picture: IETF.RFC.`3986`.URI?

        public init(id: ID, username: String, name: String?, email: String? = nil, picture: IETF.RFC.`3986`.URI? = nil) {
            self.id = id
            self.username = username
            self.name = name
            self.email = email
            self.picture = picture
        }
    }
}

extension X.User {
    public static var fields: String { "confirmed_email,profile_image_url" }
}
