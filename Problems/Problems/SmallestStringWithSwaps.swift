final class SmallestStringWithSwaps {
    class UnionFind {
        private var rank: [Int]
        private var root: [Int]

        init(_ n: Int) {
            root = Array(0..<n)
            rank = Array(repeating: 0, count: n)
        }

        func find(_ x: Int) -> Int {
            guard x != root[x] else { return x }
            root[x] = find(root[x])
            return root[x]
        }

        func union(_ x: Int, _ y: Int) {
            let rx = find(x)
            let ry = find(y)
            if rank[rx] > rank[ry] {
                root[ry] = rx
            } else if rank[ry] > rank[rx] {
                root[rx] = ry
            } else {
                root[ry] = rx
                rank[rx] += 1
            }
        }
    }

    func smallestStringWithSwaps(_ s: String, _ pairs: [[Int]]) -> String {
        let s = Array(s)
        let n = s.count
        let uf = UnionFind(n)
        for pair in pairs {
            uf.union(pair[0], pair[1])
        }
        var groups: [Int: [Int]] = [:]
        for i in 0..<n {
            groups[uf.find(i), default: []].append(i)
        }
        var result = s
        for indices in groups.values {
            let sortedChars = indices.map { s[$0] }.sorted()
            for (j, index) in indices.enumerated() {
                result[index] = sortedChars[j]
            }
        }
        return String(result)
    }

    func tests() {
        print(smallestStringWithSwaps("dcab", [[0,3],[1,2]])) // "bacd"
        print(smallestStringWithSwaps("dcab", [[0,3],[1,2],[0,2]])) // "abcd"
        print(smallestStringWithSwaps("cba", [[0,1],[1,2]])) // "abc"
    }
}
