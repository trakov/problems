final class ProcessRestrictedFriendRequests {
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
        
        func isConnected(_ x: Int, _ y: Int) -> Bool {
            find(x) == find(y)
        }
    }

    func friendRequests(_ n: Int, _ restrictions: [[Int]], _ requests: [[Int]]) -> [Bool] {
        let uf = UnionFind(n)
        var result = Array(repeating: false, count: requests.count)
        for (i, r) in requests.enumerated() {
            let (x, y) = (uf.find(r[0]), uf.find(r[1]))
            guard x != y else { result[i] = true; continue }
            var check = true
            for res in restrictions {
                let (u, v) = (uf.find(res[0]), uf.find(res[1]))
                if (x == u && y == v) || (x == v && y == u) {
                    check = false
                    break
                }
            }
            if check {
                result[i] = true
                uf.union(x, y)
            } else {
                result[i] = false
            }
        }
        return result
    }
    
    func tests() {
        print(friendRequests(3, [[0,1]], [[0,2],[2,1]])) // [true,false]
        print(friendRequests(3, [[0,1]], [[1,2],[0,2]])) // [true,false]
        print(friendRequests(5, [[0,1],[1,2],[2,3]], [[0,4],[1,2],[3,1],[3,4]])) // [true,false,true,false]
    }
}
