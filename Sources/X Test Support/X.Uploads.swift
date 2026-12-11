import IETF_RFC_9110
public import X

extension X.Uploads {
    public static var holding: Self {
        Self(
            initialize: { input throws(X.Failure) in
                X.Data(data: X.Upload(id: X.Upload.ID("\(input.upload.size)"), key: X.Upload.Key("7_\(input.upload.size)"), processing: nil))
            },
            append: { input throws(X.Failure) in
                guard !input.part.media.isEmpty else {
                    throw .refused(X.Error(title: "Invalid Request", detail: "segment_index"), .badRequest)
                }
            },
            finalize: { input throws(X.Failure) in
                X.Data(data: .invented(input.id, state: .pending))
            },
            status: { input throws(X.Failure) in
                guard input.id != "0" else { throw .refused(.missing(input.id.description), .notFound) }
                return X.Data(data: .invented(input.id, state: .succeeded))
            }
        )
    }
}
