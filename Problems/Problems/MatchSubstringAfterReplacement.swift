final class MatchSubstringAfterReplacement {
    func matchReplacement(_ s: String, _ sub: String, _ mappings: [[Character]]) -> Bool {
        let s = Array(s)
        let n = s.count
        let m = sub.count
        var mapping: [Character: Set<Character>] = [:]
        for p in mappings {
            mapping[p[0], default: []].insert(p[1])
        }
        for i in 0..<n - m + 1 {
            for (j, subc) in sub.enumerated() {
                if s[i + j] != subc && (mapping[subc] == nil || !mapping[subc]!.contains(s[i + j]) ) {
                    break
                }
                if j == m - 1 { return true }
            }
        }
        return false;
    }
    
    func tests() {
        print(matchReplacement("fool3e7bar", "leet", [["e","3"],["t","7"],["t","8"]])) // true
        print(matchReplacement("fooleetbar", "f00l", [["o","0"]])) // false
        print(matchReplacement("Fool33tbaR", "leetd", [["e","3"],["t","7"],["t","8"],["d","b"],["p","b"]])) // true
    }
}
