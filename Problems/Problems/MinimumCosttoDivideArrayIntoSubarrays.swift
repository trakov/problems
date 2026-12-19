final class MinimumCosttoDivideArrayIntoSubarrays {
    func minimumCost(_ nums: [Int], _ cost: [Int], _ k: Int) -> Int {
        let n = nums.count
        var s = Array(repeating: 0, count: n + 1)
        var c = Array(repeating: 0, count: n + 1)
        for i in 0..<n {
            s[i + 1] = s[i] + nums[i]
            c[i + 1] = c[i] + cost[i]
        }
        var f = Array(repeating: 0, count: n + 1)
        var q = Array(repeating: 0, count: n + 1)
        var head = 0
        var tail = 0
        q[tail] = 0
        tail += 1
        for i in 1...n {
            let slope = s[i] + k
            while tail - head >= 2 {
                let a = q[head]
                let b = q[head + 1]
                if f[b] - f[a] <= slope * (c[b] - c[a]) {
                    head += 1
                } else {
                    break
                }
            }
            let j = q[head]
            f[i] = f[j] + s[i] * (c[i] - c[j]) + k * (c[n] - c[j])
            while tail - head >= 2 {
                let a = q[tail - 2]
                let b = q[tail - 1]
                if (f[b] - f[a]) * (c[i] - c[b]) >=
                    (f[i] - f[b]) * (c[b] - c[a]) {
                    tail -= 1
                } else {
                    break
                }
            }
            q[tail] = i
            tail += 1
        }
        return f[n]
    }
    
    func tests() {
        print(minimumCost([3,1,4], [4,6,6], 1)) // 110
        print(minimumCost([4,8,5,1,14,2,2,12,1], [7,2,8,4,2,2,1,1,2], 7)) // 985
    }
}
