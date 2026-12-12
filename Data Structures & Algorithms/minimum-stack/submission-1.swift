class MinStack {

    var stack: [(val: Int, minSoFar: Int)] = []

    init() {

    }

    func push(_ val: Int) {
        let currentMin = min(val, stack.last?.minSoFar ?? val) 
        stack.append((val: val, minSoFar: currentMin))
    }

    func pop() {
        stack.removeLast()
    }

    func top() -> Int {
       stack.last!.val
    }

    func getMin() -> Int {
       stack.last!.minSoFar
    }
}
