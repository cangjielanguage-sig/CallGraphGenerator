package test

main(): Unit {
    println("Hello")
    let result = add(5, 3)
    multiply(result, 2)
}

func add(x: Int64, y: Int64): Int64 {
    return x + y
}

func multiply(x: Int64, y: Int64): Int64 {
    return x * y
}