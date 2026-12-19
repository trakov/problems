final class CheckIfStringIsaPrefixofArray {
    func isPrefixString(_ s: String, _ words: [String]) -> Bool {
        var s = String(s.reversed())
        for w in words {
            let w = String(w.reversed())
            if s.hasSuffix(w) {
                s.removeLast(w.count)
            } else {
                return s.isEmpty
            }
        }
        return s.isEmpty
    }
    
    func tests() {
        print(isPrefixString("iloveleetcode", ["i","love","leetcode","apples"])) // true
        print(isPrefixString("iloveleetcode", ["apples","i","love","leetcode"])) // false
    }
}
