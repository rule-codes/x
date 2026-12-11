import Byte
public import Coder
public import HTTP
public import HTTP_Router
import IETF_RFC_2045
import IETF_RFC_2046
import IETF_RFC_2183
import IETF_RFC_7578
public import IETF_RFC_9110

extension X.Upload.Part {
    @frozen public struct Multipart: Sendable {
        public init() {}
    }
}

extension X.Upload.Part.Multipart: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = X.Upload.Part

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Request) throws(HTTP.Router.Error) -> X.Upload.Part {
        guard
            let content = input.content,
            let declared = input.headers[.contentType].first,
            let type = HTTP.MediaType(parsing: declared.text),
            type.type == "multipart", type.subtype == "form-data"
        else { throw .mismatch }
        let form: IETF.RFC.`7578`.Form.Data.Decoded
        do throws(IETF.RFC.`7578`.Form.Data.Decoded.Error) {
            form = try IETF.RFC.`7578`.Form.Data.Decoded(content.map(\.bitPattern), mediaType: type)
        } catch {
            throw .malformed
        }
        guard let index = form["segment_index"], let segment = UInt(index).map(Cardinal.init), let media = form.file(named: "media") else {
            throw .malformed
        }
        input.headers.remove(.contentType)
        input.content = nil
        return X.Upload.Part(segment: segment, media: media.content.map(Byte.init(bitPattern:)))
    }

    public func serialize(_ output: X.Upload.Part, into buffer: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
        let multipart: IETF.RFC.`2046`.Multipart
        let field: HTTP.Field
        do {
            let file = try IETF.RFC.`7578`.Form.Data.File(
                fieldName: "media",
                filename: try IETF.RFC.`2183`.Filename("media"),
                contentType: .applicationOctetStream,
                content: output.media.map(\.bitPattern)
            )
            multipart = try .formData(fields: ["segment_index": "\(output.segment)"], files: [file])
            field = try HTTP.Field(
                contentType: HTTP.MediaType("multipart", "form-data", parameters: ["boundary": multipart.boundary.description])
            )
        } catch {
            throw .unprintable
        }
        buffer.headers.remove(.contentType)
        buffer.headers.append(field)
        buffer.content = [Byte](multipart)
    }
}
