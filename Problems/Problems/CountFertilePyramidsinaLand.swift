final class CountFertilePyramidsinaLand {
    func countPyramids(_ grid: [[Int]]) -> Int {
        let (m, n) = (grid.count, grid[0].count)
        var f: [[Int]] = Array(repeating: Array(repeating: 0, count: n), count: m)
        var result = 0
        for i in (0..<m).reversed() {
            for j in 0..<n {
                if grid[i][j] == 0 {
                    f[i][j] = -1
                } else if i == m - 1 || j == 0 || j == n - 1 {
                    f[i][j] = 0
                } else {
                    f[i][j] = min(f[i + 1][j - 1], f[i + 1][j], f[i + 1][j + 1]) + 1
                    result += f[i][j]
                }
            }
        }
        for i in 0..<m {
            for j in 0..<n {
                if grid[i][j] == 0 {
                    f[i][j] = -1
                } else if i == 0 || j == 0 || j == n - 1 {
                    f[i][j] = 0
                } else {
                    f[i][j] = min(f[i - 1][j - 1], f[i - 1][j], f[i - 1][j + 1]) + 1
                    result += f[i][j]
                }
            }
        }
        return result
    }
    
    func tests() {
        print(countPyramids([[0,1,1,0],[1,1,1,1]])) // 2
        print(countPyramids([[1,1,1],[1,1,1]])) // 2
        print(countPyramids([[1,1,1,1,0],[1,1,1,1,1],[1,1,1,1,1],[0,1,0,0,1]])) // 13
    }
}
