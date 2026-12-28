#if HTTPClient
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Knock_Access

    extension Knock.Service {
        public static func origin(in region: Knock.Region = .us) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            switch region {
            case .us: try IETF.RFC.`3986`.URI("https://control.knock.app")
            case .eu: try IETF.RFC.`3986`.URI("https://control.eu.knock.app")
            }
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Knock.Service.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try Knock.authorized(client.origin(origin), with: token.description)
        }
    }
#endif
