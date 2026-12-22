final class MinimumDeletionsforAtMostKDistinctCharacters {
    func minDeletion(_ s: String, _ k: Int) -> Int {
        var map: [Character: Int] = [:]
        for c in s {
            map[c, default: 0] += 1
        }
        let sortedValues = map.values.sorted()
        var result = 0
        for i in stride(from: 0, to: sortedValues.count - k, by: 1) {
            result += sortedValues[i]
        }
        return result
    }
    
    func tests() {
        print(minDeletion("abc", 2)) // 1
        print(minDeletion("aabb", 2)) // 0
        print(minDeletion("yyyzz", 1)) // 2
        print(minDeletion("yyyzz", 5)) // 0
    }
}
