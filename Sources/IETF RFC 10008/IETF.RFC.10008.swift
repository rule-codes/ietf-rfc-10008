public import IETF_RFC
public import IETF_RFC_9110

extension IETF.RFC {
    @frozen public enum `10008` {}
}

extension IETF.RFC.`10008` {

    public static var methods: [IETF.RFC.`9110`.Method] {
        [.query]
    }
}
