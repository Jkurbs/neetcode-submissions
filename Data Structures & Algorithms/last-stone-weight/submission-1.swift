class Solution {
    
    struct Heap {
        let sort: (Int, Int) -> Bool 
        var elements: [Int] = []

        init(sort: @escaping (Int, Int) -> Bool, elements: [Int]) {
            self.sort = sort 
            self.elements = elements

            if !elements.isEmpty {
                for i in stride(from: elements.count / 2 - 1, through: 0, by: -1) {
                    siftDown(from: i)
                }
            }
        }

        var isEmpty: Bool {
            return elements.isEmpty
        }

        var peek: Int? {
            return elements.first
        }

        var count: Int {
            return elements.count
        }

        func leftChildIndex(forParentAt index: Int) -> Int {
            (2 * index) + 1
        }

        func rightChildIndex(forParentAt index: Int) -> Int {
            (2 * index) + 2
        }

        func parentIndex(forChildAt index: Int) -> Int {
            (index - 1) / 2
        }

        mutating func insert(_ element: Int) {
            elements.append(element)
            siftUp(from: elements.count - 1)
        }

        mutating func remove() -> Int? {
            guard !isEmpty else { return nil }
            elements.swapAt(0, count - 1)
            defer {
                siftDown(from: 0)
            }
            return elements.removeLast()
        }

        mutating func siftUp(from index: Int) {
            var child = index 
            var parent = parentIndex(forChildAt: child)

            while child > 0 && sort(elements[child], elements[parent]) {
                elements.swapAt(child, parent)
                child = parent 
                parent = parentIndex(forChildAt: child)
            }
        }

        mutating func siftDown(from index: Int) {
            var parent = index 
            while true {
                let left = leftChildIndex(forParentAt: parent)
                let right = rightChildIndex(forParentAt: parent)
                var candidate = parent
                if left < count && sort(elements[left], elements[candidate]) {
                    candidate = left
                }
                if right < count && sort(elements[right], elements[candidate]) {
                    candidate = right
                }

                if candidate == parent {
                    return 
                }

                elements.swapAt(candidate, parent)
                parent = candidate
            }
        }
    }

    
    func lastStoneWeight(_ stones: [Int]) -> Int {
        var heap = Heap(sort: >, elements: stones)

        while heap.count > 1 {
            if let first = heap.remove(),
            let second = heap.remove() { 
                if first != second {
                    heap.insert(first - second)
                }
            }
        }
    
        return heap.peek ?? 0 
    }
}
