public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Knock_Management_Types

extension KnockManagementContracts2.V1.Translations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discard: Discard.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                localeCode: String,
                _ query: KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Discard.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Discard: HTTP.Interface {}

extension KnockManagementContracts2.V1.Translations.Discard.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/translations"
        \.localeCode
        "discard"
        HTTP.Query.form(KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery.self)
    }
}

extension KnockManagementContracts2.V1.Translations.Discard {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.Translations.Discard.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?
        public var namespace: String?
        public var tenant: String?
        public var format: KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery.Format?

        public init(
            environment: String? = nil,
            branch: String? = nil,
            namespace: String? = nil,
            tenant: String? = nil,
            format: KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery.Format? = nil
        ) {
            self.environment = environment
            self.branch = branch
            self.namespace = namespace
            self.tenant = tenant
            self.format = format
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Discard {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Translations.Discard.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var translation: Knock.Management.Translation

        public init(translation: Knock.Management.Translation) {
            self.translation = translation
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery.Format {
    public var description: String { rawValue }
}

extension KnockManagementContracts2.V1.Translations.Discard.RequestValues.CallAsFunctionQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case po
    }
}
