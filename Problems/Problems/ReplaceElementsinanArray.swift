final class ReplaceElementsinanArray {
    func arrayChange(_ nums: [Int], _ operations: [[Int]]) -> [Int] {
        var map: [Int: Int] = [:]
        for op in operations.reversed() {
            let (from, to) = (op[0], op[1])
            if let dest = map[to] {
                map[to] = nil
                map[from] = dest
            } else {
                map[from] = to
            }
        }
        return nums.map { map[$0] ?? $0 }
    }
    
    func tests() {
        print(arrayChange([1,2,4,6], [[1,3],[4,7],[6,1]])) // [3,2,7,1]
        print(arrayChange([1,2], [[1,3],[2,1],[3,2]])) // [2,1]
    }
}
