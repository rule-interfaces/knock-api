public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Knock_Management_Types

extension KnockManagementContracts2.V1.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func get(_ query: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery) async throws(Knock.Management.Failure) -> Knock.Management.MessageAnalytics
        }
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages: HTTP.Interface {}

extension KnockManagementContracts2.V1.Analytics.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/analytics/messages"
        HTTP.Query.form(KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.self)
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timezone: String?
        public var workflow: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Workflow?
        public var broadcast: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Broadcast?
        public var guide: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Guide?
        public var channel: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Channel?
        public var channelType: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType?
        public var tenant: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Tenant?
        public var deliveryStatus: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus?

        public init(
            environment: String? = nil,
            branch: String? = nil,
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timezone: String? = nil,
            workflow: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Workflow? = nil,
            broadcast: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Broadcast? = nil,
            guide: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Guide? = nil,
            channel: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Channel? = nil,
            channelType: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType? = nil,
            tenant: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Tenant? = nil,
            deliveryStatus: KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus? = nil
        ) {
            self.environment = environment
            self.branch = branch
            self.startingAt = startingAt
            self.endingAt = endingAt
            self.timezone = timezone
            self.workflow = workflow
            self.broadcast = broadcast
            self.guide = guide
            self.channel = channel
            self.channelType = channelType
            self.tenant = tenant
            self.deliveryStatus = deliveryStatus
        }
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Workflow {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Knock.Management.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Broadcast {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Knock.Management.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Guide {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Knock.Management.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Channel {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Knock.Management.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType.Choice {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType.List {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType.Choice.fields, node) { return .choice(value) }
                if let value = Knock.Management.read(Form.Repeated(KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case email
        case inAppFeed = "in_app_feed"
        case push
        case sms
        case chat
        case inAppGuide = "in_app_guide"
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case email
        case inAppFeed = "in_app_feed"
        case push
        case sms
        case chat
        case inAppGuide = "in_app_guide"
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.Tenant {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Knock.Management.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus.Choice {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus.List {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus.Choice.fields, node) { return .choice(value) }
                if let value = Knock.Management.read(Form.Repeated(KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sent
        case delivered
        case deliveryAttempted = "delivery_attempted"
        case undelivered
        case notSent = "not_sent"
        case bounced
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sent
        case delivered
        case deliveryAttempted = "delivery_attempted"
        case undelivered
        case notSent = "not_sent"
        case bounced
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery {
    public indirect enum Workflow: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery {
    public indirect enum Broadcast: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery {
    public indirect enum Guide: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery {
    public indirect enum Channel: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery {
    public indirect enum ChannelType: Hashable, Sendable, Form.Coded {
        case choice(KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType.Choice)
        case list([KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.ChannelType.List])
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery {
    public indirect enum Tenant: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery {
    public indirect enum DeliveryStatus: Hashable, Sendable, Form.Coded {
        case choice(KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus.Choice)
        case list([KnockManagementContracts2.V1.Analytics.Messages.Request.GetQuery.DeliveryStatus.List])
    }
}
