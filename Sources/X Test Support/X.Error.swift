public import X

extension X.Error {
    public static var grant: Self {
        Self(error: "invalid_request", reason: "Value passed for the authorization code was invalid.")
    }

    public static func missing(_ id: String) -> Self {
        Self(title: "Not Found Error", detail: "Could not find media with id: [\(id)].", type: "https://api.twitter.com/2/problems/resource-not-found")
    }
}
