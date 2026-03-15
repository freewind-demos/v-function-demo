// 简单的加法函数
fn add(a int, b int) int {
    return a + b
}

// 递归计算阶乘
fn factorial(n int) int {
    if n <= 1 {
        return 1
    }
    return n * factorial(n - 1)
}

// 多返回值函数
fn divide(a int, b int) (int, int) {
    return a / b, a % b
}

// 可变参数函数
fn sum(nums ...int) int {
    mut total := 0
    for num in nums {
        total += num
    }
    return total
}

// 匿名函数
fn apply(callback fn(int, int) int, a int, b int) int {
    return callback(a, b)
}

fn main() {
    // 测试加法函数
    result := add(5, 3)
    println('5 + 3 = ${result}')

    // 测试递归函数
    println('5! = ${factorial(5)}')

    // 测试多返回值
    quotient, remainder := divide(17, 5)
    println('17 / 5 = ${quotient}...${remainder}')

    // 测试可变参数
    println('sum(1,2,3,4,5) = ${sum(1, 2, 3, 4, 5)}')

    // 测试匿名函数
    mul := fn(a int, b int) int {
        return a * b
    }
    println('apply(mul, 6, 7) = ${apply(mul, 6, 7)}')
}
