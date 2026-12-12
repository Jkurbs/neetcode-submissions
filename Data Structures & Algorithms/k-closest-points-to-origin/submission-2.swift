class Solution {

    struct Heap<Element: Equatable> {
        let sort: (Element, Element) -> Bool 
        var elements: [Element] = []

        init(sort: @escaping (Element, Element) -> Bool, elements: [Element] = []) {
            self.sort = sort 
            self.elements = elements 

            if !elements.isEmpty {
                for i in stride(from: elements.count / 2 - 1, through: 0, by: -1) {
                    siftDown(from: i)
                }
            }
        }

        var isEmpty: Bool {
            elements.isEmpty
        }

        var count: Int {
            elements.count
        }

        var peek: Element? {
            elements.first
        }

        func leftChildIndex(forParentAt index: Int) -> Int {
            (index * 2) + 1
        }

        func rightChildIndex(forParentAt index: Int) -> Int {
            (index * 2) + 2
        }

        func parentIndex(forChildAt index: Int) -> Int {
            (index - 1) / 2
        }

        mutating func insert(_ element: Element) {
            elements.append(element)
            siftUp(from: elements.count - 1)
        }

        mutating func remove() -> Element? {
            guard !isEmpty else { return nil }
            elements.swapAt(0, elements.count - 1)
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

    func kClosest(_ points: [[Int]], _ k: Int) -> [[Int]] {
        var heap = Heap<[Int]>(sort: { a, b in
           a[0] * a[0] + a[1] * a[1] < b[0] * b[0] + b[1] * b[1]
        }, elements: points)

        var results: [[Int]] = []

        for _ in 0..<k {
            if let point = heap.remove() {
                results.append(point)
            }
        }

        return results
    }
}
