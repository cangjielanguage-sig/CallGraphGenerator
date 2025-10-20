// 计算器模块 - 基础数学运算
package calculator

// 基础运算函数
func add(a: Int64, b: Int64): Int64 {
    return a + b
}

func subtract(a: Int64, b: Int64): Int64 {
    return a - b
}

func multiply(a: Int64, b: Int64): Int64 {
    return a * b
}

func divide(a: Int64, b: Int64): Int64 {
    if (b == 0) {
        println("错误: 除数不能为零")
        return 0
    }
    return a / b
}

// 复合运算函数
func square(x: Int64): Int64 {
    return multiply(x, x)  // 调用 multiply 函数
}

func power(base: Int64, exponent: Int64): Int64 {
    if (exponent == 0) {
        return 1
    }
    var result = base
    var i = 1
    while (i < exponent) {
        result = multiply(result, base)  // 调用 multiply 函数
        i = add(i, 1)  // 调用 add 函数
    }
    return result
}

// 工具函数
func isEven(n: Int64): Bool {
    let remainder = n % 2
    return remainder == 0
}

func factorial(n: Int64): Int64 {
    if (n <= 1) {
        return 1
    }
    return multiply(n, factorial(n - 1))  // 递归调用自己，同时调用 multiply
}

// 统计函数
func sum(numbers: Array<Int64>): Int64 {
    var total = 0
    for (num in numbers) {
        total = add(total, num)  // 调用 add 函数
    }
    return total
}

func average(numbers: Array<Int64>): Int64 {
    let total = sum(numbers)  // 调用 sum 函数
    let count = numbers.size()
    return divide(total, count)  // 调用 divide 函数
}