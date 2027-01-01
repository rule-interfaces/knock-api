public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dnsRecords: [Knock.Management.DnsRecord]
        public var domain: String
        public var environments: [String]
        public var status: Knock.Management.Domain.Status
        public var type: Knock.Management.Domain.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var linkTypes: [Knock.Management.Domain.LinkTypes]?
        public var statusReason: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dnsRecords: [Knock.Management.DnsRecord],
            domain: String,
            environments: [String],
            status: Knock.Management.Domain.Status,
            type: Knock.Management.Domain.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            linkTypes: [Knock.Management.Domain.LinkTypes]? = nil,
            statusReason: String? = nil
        ) {
            self.createdAt = createdAt
            self.dnsRecords = dnsRecords
            self.domain = domain
            self.environments = environments
            self.status = status
            self.type = type
            self.updatedAt = updatedAt
            self.linkTypes = linkTypes
            self.statusReason = statusReason
        }
    }
}

extension Knock.Management.Domain.LinkTypes {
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

extension Knock.Management.Domain.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_started": .notStarted
            case "pending": .pending
            case "verified": .verified
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notStarted: "not_started"
        case .pending: "pending"
        case .verified: "verified"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Domain.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preference_center": .preferenceCenter
            case "tracking_link": .trackingLink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preferenceCenter: "preference_center"
        case .trackingLink: "tracking_link"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Domain {
    public enum LinkTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case longlink
        case shortlink
        case trackingPixel
        case other(String)
    }
}

extension Knock.Management.Domain {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notStarted
        case pending
        case verified
        case failed
        case other(String)
    }
}

extension Knock.Management.Domain {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preferenceCenter
        case trackingLink
        case other(String)
    }
}
