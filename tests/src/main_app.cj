// 主程序 - 调用各个模块的函数
package testapp

// 导入其他模块的函数（这里简化，实际需要正确的导入语法）

// 模拟计算器函数
func add(a: Int64, b: Int64): Int64 {
    return a + b
}

func multiply(a: Int64, b: Int64): Int64 {
    return a * b
}

func factorial(n: Int64): Int64 {
    if (n <= 1) {
        return 1
    }
    return multiply(n, factorial(n - 1))
}

// 模拟字符串工具函数
func getLength(s: String): Int64 {
    return s.size()
}

func isEmpty(s: String): Bool {
    return getLength(s) == 0
}

func formatMessage(template: String, value: String): String {
    return template + ": " + value
}

// 应用程序逻辑函数
func processUserInput(input: String): String {
    if (isEmpty(input)) {  // 调用 isEmpty 函数
        return "输入不能为空"
    }
    
    let len = getLength(input)  // 调用 getLength 函数
    let message = formatMessage("处理结果", input)  // 调用 formatMessage 函数
    return message
}

func calculateResult(x: Int64, y: Int64): Int64 {
    let sum = add(x, y)  // 调用 add 函数
    let product = multiply(x, y)  // 调用 multiply 函数
    return add(sum, product)  // 再次调用 add 函数
}

func runDemo(): Unit {
    println("=== 函数调用图测试程序 ===")
    
    // 测试数学运算
    let result1 = calculateResult(5, 3)  // 调用 calculateResult 函数
    let message1 = formatMessage("计算结果", "${result1}")  // 调用 formatMessage 函数
    println(message1)
    
    // 测试阶乘计算
    let fact5 = factorial(5)  // 调用 factorial 函数（递归）
    let message2 = formatMessage("5的阶乘", "${fact5}")  // 调用 formatMessage 函数
    println(message2)
    
    // 测试字符串处理
    let userInput = "Hello World"
    let processed = processUserInput(userInput)  // 调用 processUserInput 函数
    println(processed)
}

func initializeApp(): Unit {
    println("初始化应用程序...")
    runDemo()  // 调用 runDemo 函数
}

func cleanup(): Unit {
    println("清理资源...")
}

// 主函数 - 程序入口点  
main(): Int64 {
    initializeApp()  // 调用 initializeApp 函数
    cleanup()  // 调用 cleanup 函数
    println("程序执行完成")
    return 0
}