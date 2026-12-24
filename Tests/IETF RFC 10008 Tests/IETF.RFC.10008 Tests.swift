import IETF_RFC
import IETF_RFC_10008
import IETF_RFC_9110
import Testing

@Suite
struct `IETF.RFC.10008 Tests` {

    typealias Method = IETF.RFC.`9110`.Method

    @Test
    func `the registration names QUERY safe and idempotent`() {
        #expect(Method.query.rawValue == "QUERY")
        #expect(Method.query.isSafe)
        #expect(Method.query.isIdempotent)
        #expect(IETF.RFC.`10008`.methods == [.query])
    }

    @Test
    func `the response to a QUERY is cacheable`() {
        #expect(Method.query.isCacheable)
    }

    @Test
    func `RFC 9110 does not define QUERY`() {
        #expect(!Method.allCases.map(\.rawValue).contains("QUERY"))
    }
}
