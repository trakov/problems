final class SubsequenceAfterOneReplacement {
    func canMakeSubsequence(_ s: String, _ t: String) -> Bool {
        let n = s.count
        guard n <= t.count else { return false }
        let s = Array(s)
        var (a, b) = (0, 0)
        for c in t {
            b = max(a + 1, b < n && c == s[b] ? b + 1 : b)
            if a < n && c == s[a] {
                a += 1
            }
        }
        return b >= n
    }
    
    func tests() {
        print(canMakeSubsequence("cat", "chat")) // true
        print(canMakeSubsequence("plane", "apple")) // false
    }
}
