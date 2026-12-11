import IETF_RFC_9110
public import X

extension X.Tokens {
    public static var holding: Self {
        Self(create: { input throws(X.Failure) in
            switch input.request.grant {
            case .authorization:
                guard input.request.code == "code-1", input.request.verifier != nil else {
                    throw .refused(.grant, .badRequest)
                }
                return .invented(1)

            case .refresh:
                guard let refresh = input.request.refresh, refresh.hasPrefix("refresh-") else {
                    throw .refused(.grant, .badRequest)
                }
                return .invented((UInt(refresh.dropFirst("refresh-".count)).map(Cardinal.init) ?? .zero) + .one)
            }
        })
    }
}
