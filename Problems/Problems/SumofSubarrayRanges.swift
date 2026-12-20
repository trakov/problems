final class SumofSubarrayRanges {
    func subArrayRanges(_ nums: [Int]) -> Int {
        var result = 0
        var stack: [Int] = []
        for right in 0...nums.count {
            while !stack.isEmpty && (right == nums.count || nums[stack.last!] >= nums[right]) {
                let mid = stack.removeLast()
                let left = stack.isEmpty ? -1 : stack.last!
                result -= nums[mid] * (right - mid) * (mid - left)
            }
            stack.append(right)
        }
        stack.removeAll()
        for right in 0...nums.count {
            while !stack.isEmpty && (right == nums.count || nums[stack.last!] <= nums[right]) {
                let mid = stack.removeLast()
                let left = stack.isEmpty ? -1 : stack.last!
                result += nums[mid] * (right - mid) * (mid - left)
            }
            stack.append(right)
        }
        return result
    }
    
    func tests() {
        print(subArrayRanges([1,2,3])) // 4
        print(subArrayRanges([1,3,3])) // 4
        print(subArrayRanges([4,-2,-3,4,1])) // 59
    }
}
