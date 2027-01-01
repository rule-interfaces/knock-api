public import JSON

extension Knock.Management {
    public enum DomainRequest: Hashable, Sendable, JSON.Coded {
        indirect case preferenceCenterDomainRequest(Knock.Management.PreferenceCenterDomainRequest)
        indirect case trackingLinkDomainRequest(Knock.Management.TrackingLinkDomainRequest)
        case other(JSON)
    }
}

extension Knock.Management.DomainRequest {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .preferenceCenterDomainRequest(try Knock.Management.PreferenceCenterDomainRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .trackingLinkDomainRequest(try Knock.Management.TrackingLinkDomainRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .preferenceCenterDomainRequest(let value): try Knock.Management.PreferenceCenterDomainRequest.coder.json(value)
                case .trackingLinkDomainRequest(let value): try Knock.Management.TrackingLinkDomainRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
