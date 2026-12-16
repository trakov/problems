final class LongestNonDecreasingSubarrayAfterReplacingatMostOneElement {
    func longestSubarray(_ nums: [Int]) -> Int {
        let n = nums.count
        var (result, pre) = (1, 0)
        var l = 0
        while l < n {
            var r = l
            while r + 1 < n && nums[r] <= nums[r + 1] {
                r += 1
            }
            let length = r - l + 1
            result = max(result, min(n, length + 1))
            if l > 0 && (pre == 1 || length == 1 || nums[l - 2] <= nums[l] || nums[l - 1] <= nums[l + 1]) {
                result = max(result, pre + length)
            }
            pre = length
            l = r + 1
        }
        return result
    }
    
    func tests() {
        print(longestSubarray([1,2,3,1,2])) // 4
        print(longestSubarray([2,2,2,2,2])) // 5
    }
}
