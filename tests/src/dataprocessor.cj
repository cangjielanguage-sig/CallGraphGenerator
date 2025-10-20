// 数据处理模块
package dataprocessor

// 数组处理函数
func findMax(numbers: Array<Int64>): Int64 {
    if (numbers.size() == 0) {
        return 0
    }
    
    var max = numbers[0]
    for (num in numbers) {
        if (num > max) {
            max = num
        }
    }
    return max
}

func findMin(numbers: Array<Int64>): Int64 {
    if (numbers.size() == 0) {
        return 0
    }
    
    var min = numbers[0]
    for (num in numbers) {
        if (num < min) {
            min = num
        }
    }
    return min
}

// 排序相关函数
func swap(arr: Array<Int64>, i: Int64, j: Int64): Unit {
    // 简化实现
    println("交换位置 ${i} 和 ${j}")
}

func bubbleSort(arr: Array<Int64>): Array<Int64> {
    let n = arr.size()
    for (i in 0..n) {
        for (j in 0..(n-i-1)) {
            if (arr[j] > arr[j+1]) {
                swap(arr, j, j+1)  // 调用 swap 函数
            }
        }
    }
    return arr
}

// 搜索函数
func linearSearch(arr: Array<Int64>, target: Int64): Int64 {
    for (i in 0..arr.size()) {
        if (arr[i] == target) {
            return i
        }
    }
    return -1
}

func binarySearch(arr: Array<Int64>, target: Int64): Int64 {
    let sorted = bubbleSort(arr)  // 调用 bubbleSort 函数
    
    var left = 0
    var right = sorted.size() - 1
    
    while (left <= right) {
        let mid = (left + right) / 2
        if (sorted[mid] == target) {
            return mid
        } else if (sorted[mid] < target) {
            left = mid + 1
        } else {
            right = mid - 1
        }
    }
    return -1
}

// 统计函数
func countOccurrences(arr: Array<Int64>, value: Int64): Int64 {
    var count = 0
    for (num in arr) {
        if (num == value) {
            count = count + 1
        }
    }
    return count
}

func getStatistics(numbers: Array<Int64>): String {
    let max = findMax(numbers)  // 调用 findMax 函数
    let min = findMin(numbers)  // 调用 findMin 函数
    let size = numbers.size()
    
    return "数组统计: 大小=${size}, 最大值=${max}, 最小值=${min}"
}

// 数据验证函数
func isValidArray(arr: Array<Int64>): Bool {
    return arr.size() > 0
}

func processArray(arr: Array<Int64>): String {
    if (!isValidArray(arr)) {  // 调用 isValidArray 函数
        return "无效的数组"
    }
    
    let stats = getStatistics(arr)  // 调用 getStatistics 函数
    let firstElement = arr[0]
    let position = linearSearch(arr, firstElement)  // 调用 linearSearch 函数
    
    return stats + ", 首元素位置: ${position}"
}