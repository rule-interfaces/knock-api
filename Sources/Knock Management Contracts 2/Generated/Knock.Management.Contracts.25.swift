public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func upsert(name: String, _ request: KnockManagementContracts2.V1.Tags.Request.Upsert) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Tags.Reply.Upsert
            func delete(name: String) async throws(Knock.Management.Failure)
            func list() async throws(Knock.Management.Failure) -> Knock.Management.TagsResponse
        }
    }
}

extension KnockManagementContracts2.V1.Tags: HTTP.Interface {}

extension KnockManagementContracts2.V1.Tags.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/tags"
        \.name
        HTTP.Body.json(KnockManagementContracts2.V1.Tags.Request.Upsert.self)
    }
}

extension KnockManagementContracts2.V1.Tags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/tags"
        \.name
    }
}

extension KnockManagementContracts2.V1.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tags"
    }
}

extension KnockManagementContracts2.V1.Tags {
    public enum Request {}
}

extension KnockManagementContracts2.V1.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var tag: Knock.Management.TagRequest

        public init(tag: Knock.Management.TagRequest) {
            self.tag = tag
        }
    }
}

extension KnockManagementContracts2.V1.Tags {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Tags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var tag: Knock.Management.Tag

        public init(tag: Knock.Management.Tag) {
            self.tag = tag
        }
    }
}
