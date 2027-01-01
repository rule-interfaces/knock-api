public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts1.V1.Commits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Promote: Promote.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery
            func callAsFunction(id: String) async throws(Knock.Management.Failure) -> KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionId
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Promote: HTTP.Interface {}

extension KnockManagementContracts1.V1.Commits.Promote.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/commits/promote"
        HTTP.Query.form(KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.Id: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/commits"
        \.id
        "promote"
    }
}

extension KnockManagementContracts1.V1.Commits.Promote {
    public enum RequestValues {}
}

extension KnockManagementContracts1.V1.Commits.Promote.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var toEnvironment: String
        public var branch: String?
        public var resourceType: KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType?
        public var resourceId: String?

        public init(
            toEnvironment: String,
            branch: String? = nil,
            resourceType: KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType? = nil,
            resourceId: String? = nil
        ) {
            self.toEnvironment = toEnvironment
            self.branch = branch
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Promote {
    public enum Reply {}
}

extension KnockManagementContracts1.V1.Commits.Promote.Reply {
    @Coded(keys: .snake)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var result: String
        public var promoteGroup: KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup?

        public init(result: String, promoteGroup: KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup? = nil) {
            self.result = result
            self.promoteGroup = promoteGroup
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionId: Hashable, Sendable, JSON.Coded {
        public var commit: Knock.Management.Commit
        public var promoteGroup: Knock.Management.PromoteGroup

        public init(commit: Knock.Management.Commit, promoteGroup: Knock.Management.PromoteGroup) {
            self.commit = commit
            self.promoteGroup = promoteGroup
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.Choice {
    public var description: String { rawValue }
}

extension KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.List {
    public var description: String { rawValue }
}

extension KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType {
    public static var fields: Knock.Management.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Knock.Management.read(KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.Choice.fields, node) { return .choice(value) }
                if let value = Knock.Management.read(Form.Repeated(KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.List.fields), node) {
                    return .list(value)
                }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audience
        case emailLayout = "email_layout"
        case guide
        case messageType = "message_type"
        case partial
        case reusableRequest = "reusable_request"
        case translation
        case workflow
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audience
        case emailLayout = "email_layout"
        case guide
        case messageType = "message_type"
        case partial
        case reusableRequest = "reusable_request"
        case translation
        case workflow
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery {
    public indirect enum ResourceType: Hashable, Sendable, Form.Coded {
        case choice(KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.Choice)
        case list([KnockManagementContracts1.V1.Commits.Promote.RequestValues.CallAsFunctionQuery.ResourceType.List])
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "environment": .environment
            case "branch": .branch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .environment: "environment"
        case .branch: "branch"
        case .other(let value): value
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?

        public init(email: String? = nil, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environment
        case branch
        case other(String)
    }
}

extension KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromoteGroup: Hashable, Sendable, JSON.Coded {
        public var commitCount: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var source: String
        public var sourceType: KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup.SourceType
        public var toEnvironment: String
        public var actor: KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup.Actor?

        public init(
            commitCount: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            source: String,
            sourceType: KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup.SourceType,
            toEnvironment: String,
            actor: KnockManagementContracts1.V1.Commits.Promote.Reply.CallAsFunctionQuery.PromoteGroup.Actor? = nil
        ) {
            self.commitCount = commitCount
            self.createdAt = createdAt
            self.id = id
            self.source = source
            self.sourceType = sourceType
            self.toEnvironment = toEnvironment
            self.actor = actor
        }
    }
}
