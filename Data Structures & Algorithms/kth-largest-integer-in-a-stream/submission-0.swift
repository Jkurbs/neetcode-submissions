class KthLargest {

    struct Heap<Element: Equatable> {
        let sort: (Element, Element) -> Bool
        var elements: [Element] = []

        init(sort: @escaping (Element, Element) -> Bool, elements: [Element]) {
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

        var count: Int {
            return elements.count
        }

        var peek: Element? {
            return elements.first 
        }

        func leftChildIndex(forParentAt index: Int) -> Int {
            return (2 * index) + 1
        }

        func rightChildIndex(forParentAt index: Int) -> Int {
            return (2 * index) + 2
        }

        func parentIndex(forChildtAt index: Int) -> Int {
            return (index - 1) / 2
        }

        mutating func insert(_ element: Element) {
            elements.append(element)
            siftUp(from: count - 1)
        }

        mutating func remove() -> Element? {
            guard !isEmpty else { return nil }
            elements.swapAt(0, count - 1)
            defer { siftDown(from: 0) }
            return elements.removeLast() 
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

                elements.swapAt(parent, candidate)
                parent = candidate
            }
        }

        mutating func siftUp(from index: Int) {
            var child = index 
            var parent = parentIndex(forChildtAt: child) 

            while child > 0 && sort(elements[child], elements[parent]) {
                elements.swapAt(child, parent)
                child = parent 
                parent = parentIndex(forChildtAt: child) 
            }
        }
    }
    
    var heap: Heap<Int>
    var kLargest: Int

    init(_ k: Int, _ nums: [Int]) {
        heap = Heap<Int>(sort: <, elements: [])
        kLargest = k
        for num in nums {
            _ = add(num)
        }
    }

    func add(_ val: Int) -> Int {
        heap.insert(val)
        if heap.count > kLargest {
            _ = heap.remove()
        }
        return heap.peek ?? 0
    }
}
