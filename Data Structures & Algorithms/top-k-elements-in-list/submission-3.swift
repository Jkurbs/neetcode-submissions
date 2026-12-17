struct Heap<Element> {
    let sort: (Element, Element) -> Bool
    var elements: [Element] = []

    init<S: Sequence>(sort: @escaping (Element, Element) -> Bool, elements: S) where S.Element == Element {
        self.sort = sort 
        self.elements = Array(elements)

        // Review this
        for i in stride(from: self.elements.count / 2 - 1, through: 0, by: -1) {
            siftDown(from: i)
        }
    }

    var isEmpty: Bool { return elements.isEmpty }
    var count: Int { return elements.count }
    
    func leftChildIndex(forParentAt index: Int) -> Int { (2 * index) + 1 }
    func rightChildIndex(forParentAt index: Int) -> Int { (2 * index) + 2 }
    func parentIndex(forChildAt index: Int) -> Int { (index - 1) / 2 }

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

            // Review later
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

class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var counter: [Int: Int] = [:]
        for num in nums { counter[num, default: 0] += 1 }
        
        var heap = Heap(sort: { $0.value > $1.value }, elements: counter)
        var result: [Int] = []

        for _ in 0..<k {
            if let element = heap.remove() {
                result.append(element.key) 
            }
        }

        return result
    }
}
