#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Knock_Access

    extension Knock {
        public static func origin(in region: Knock.Region = .us) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            switch region {
            case .us: try IETF.RFC.`3986`.URI("https://api.knock.app")
            case .eu: try IETF.RFC.`3986`.URI("https://api.eu.knock.app")
            }
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Knock.Key,
            user: Knock.Token? = nil,
            branch: Knock.Branch? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            var client = try authorized(client.origin(origin), with: key.description)
            if let user {
                client = client.header(IETF.RFC.`9110`.Field(name: Knock.Token.field, value: try .init(user.description)))
            }
            if let branch {
                client = client.header(IETF.RFC.`9110`.Field(name: Knock.Branch.field, value: try .init(branch.description)))
            }
            return client
        }

        static func authorized(
            _ client: HTTP.Client,
            with credential: String
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: credential)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.bearer(bearer)
        }
    }
#endif
