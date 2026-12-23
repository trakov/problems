final class TotalAppealofAString {
    func appealSum(_ s: String) -> Int {
        var last = Array(repeating: -1, count: 26)
        let n = s.count
        var result = 0
        for (i, c) in s.enumerated() {
            let index = Int(c.asciiValue! - Character("a").asciiValue!)
            result += (i - last[index]) * (n - i)
            last[index] = i
        }
        return result
    }
    
    func tests() {
        print(appealSum("abbca")) // 28
        print(appealSum("code")) // 20
    }
}
