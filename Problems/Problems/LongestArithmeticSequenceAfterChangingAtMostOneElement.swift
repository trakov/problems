final class LongestArithmeticSequenceAfterChangingAtMostOneElement {
    func longestArithmetic(_ nums: [Int]) -> Int {
        let n = nums.count
        guard n > 3 else { return n }
        var pre = Array(repeating: [0, 0], count: n)
        pre[0][0] = 1
        var result = 1
        for i in 1..<n {
            let d = nums[i] - nums[i - 1]
            if i > 1 && pre[i - 1][1] == d {
                pre[i][0] = pre[i - 1][0] + 1
            } else {
                pre[i][0] = 2
            }
            pre[i][1] = d
            result = max(result, pre[i][0])
        }
        if result == n { return n }
        result += 1
        var suf = Array(repeating: [0, 0], count: n)
        suf[n - 1][0] = 1
        for i in stride(from: n - 2, through: 0, by: -1) {
            let d = nums[i + 1] - nums[i]
            if i < n - 2 && suf[i + 1][1] == d {
                suf[i][0] = suf[i + 1][0] + 1
            } else {
                suf[i][0] = 2
            }
            suf[i][1] = d
        }
        for i in 1..<n - 1 {
            let d = nums[i + 1] - nums[i - 1]
            guard d % 2 == 0 else { continue }
            let diff = d / 2
            if pre[i - 1][1] == diff {
                result = max(result, pre[i - 1][0] + 2)
            }
            if suf[i + 1][1] == diff {
                result = max(result, suf[i + 1][0] + 2)
            }
            if pre[i - 1][1] == diff && suf[i + 1][1] == diff {
                result = max(result, pre[i - 1][0] + suf[i + 1][0] + 1)
            }
        }
        return result
    }
    
    func tests() {
        print(longestArithmetic([9,7,5,10,1])) // 5
        print(longestArithmetic([1,2,6,7])) // 3
    }
}
