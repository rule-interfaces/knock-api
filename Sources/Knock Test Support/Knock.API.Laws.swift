public import Knock

extension Knock.API {
    public enum Laws {}
}

extension Knock.API.Laws {
    public static func reads(_ call: Knock.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Knock.API.router)
    }
}
