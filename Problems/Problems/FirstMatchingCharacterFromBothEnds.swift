final class FirstMatchingCharacterFromBothEnds {
    func firstMatchingIndex(_ s: String) -> Int {
        let s = Array(s)
        let n = s.count
        for i in 0...n/2 {
            if s[i] == s[n - i - 1] {
                return i
            }
        }
        return -1
    }
    
    func tests() {
        print(firstMatchingIndex("abcacbd")) // 1
        print(firstMatchingIndex("abc")) // 1
        print(firstMatchingIndex("abcdab")) // -1
        print(firstMatchingIndex("q")) // 0
        print(firstMatchingIndex("qq")) // 0
        print(firstMatchingIndex("qw")) // -1
    }
}
