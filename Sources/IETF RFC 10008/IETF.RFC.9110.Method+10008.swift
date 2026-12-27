public import IETF_RFC
public import IETF_RFC_9110

extension IETF.RFC.`9110`.Method {

    public static var query: Self {
        Self(IETF.RFC.`9110`.Token(unchecked: "QUERY"), isSafe: true, isIdempotent: true, isCacheable: true)
    }
}
