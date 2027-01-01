public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingLinkDomainRequest: Hashable, Sendable, JSON.Coded {
        public var environments: [String]?
        public var linkTypes: [Knock.Management.TrackingLinkDomainRequest.LinkTypes]?
        public var type: String?

        public init(environments: [String]? = nil, linkTypes: [Knock.Management.TrackingLinkDomainRequest.LinkTypes]? = nil, type: String? = nil) {
            self.environments = environments
            self.linkTypes = linkTypes
            self.type = type
        }
    }
}

extension Knock.Management.TrackingLinkDomainRequest.LinkTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "longlink": .longlink
            case "shortlink": .shortlink
            case "tracking_pixel": .trackingPixel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .longlink: "longlink"
        case .shortlink: "shortlink"
        case .trackingPixel: "tracking_pixel"
        case .other(let value): value
        }
    }
}

extension Knock.Management.TrackingLinkDomainRequest {
    public enum LinkTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlink
        case shortlink
        case trackingPixel
        case other(String)
    }
}
