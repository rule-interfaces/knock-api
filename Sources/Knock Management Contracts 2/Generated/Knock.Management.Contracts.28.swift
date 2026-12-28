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
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                localeCode: String,
                _ query: KnockManagementContracts2.V1.Translations.Validate.RequestValues.CallAsFunctionQuery,
                _ request: KnockManagementContracts2.V1.Translations.Validate.RequestValues.CallAsFunction
            ) async throws(Knock.Management.Failure) -> KnockManagementContracts2.V1.Translations.Validate.Reply.CallAsFunction
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Validate: HTTP.Interface {}

extension KnockManagementContracts2.V1.Translations.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/translations"
        \.localeCode
        "validate"
        HTTP.Query.form(KnockManagementContracts2.V1.Translations.Validate.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(KnockManagementContracts2.V1.Translations.Validate.RequestValues.CallAsFunction.self)
    }
}

extension KnockManagementContracts2.V1.Translations.Validate {
    public enum RequestValues {}
}

extension KnockManagementContracts2.V1.Translations.Validate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?
        public var branch: String?

        public init(environment: String? = nil, branch: String? = nil) {
            self.environment = environment
            self.branch = branch
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var translation: Knock.Management.TranslationRequest

        public init(translation: Knock.Management.TranslationRequest) {
            self.translation = translation
        }
    }
}

extension KnockManagementContracts2.V1.Translations.Validate {
    public enum Reply {}
}

extension KnockManagementContracts2.V1.Translations.Validate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var translation: Knock.Management.Translation

        public init(translation: Knock.Management.Translation) {
            self.translation = translation
        }
    }
}
