final class ApplyDiscountEverynOrders {
    class Cashier {
        let n: Int
        let discount: Int
        var products: [Int: Int] = [:] // id: pprice
        var index = 0
        var currentDiscount: Double {
            Double(100 - (index % n == 0 ? discount : 0)) / 100
        }
        init(_ n: Int, _ discount: Int, _ products: [Int], _ prices: [Int]) {
            self.n = n
            self.discount = discount
            for (id, price) in zip(products, prices) {
                self.products[id] = price
            }
        }
        
        func getBill(_ product: [Int], _ amount: [Int]) -> Double {
            index += 1
            return zip(product, amount).reduce(0.0) {
                $0 + Double(products[$1.0]! * $1.1)
            } * currentDiscount
        }
    }

    func tests() {
        let c = Cashier(3,50,[1,2,3,4,5,6,7],[100,200,300,400,300,200,100])
        print(c.getBill([1,2],[1,2])) // 500.0
        print(c.getBill([3,7],[10,10])) // 4000.0
        print(c.getBill([1,2,3,4,5,6,7],[1,1,1,1,1,1,1])) // 800.0
        print(c.getBill([4],[10])) // 4000.0
        print(c.getBill([7,3],[10,10])) // 4000.0
        print(c.getBill([7,5,3,1,6,4,2],[10,10,10,9,9,9,7])) // 7350.0
        print(c.getBill([2,3,5],[5,3,2])) // 2500.0
    }
}
