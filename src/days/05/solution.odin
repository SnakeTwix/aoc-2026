package five

import strings "core:strings"
import "core:strconv"
import fmt "core:fmt"

parse_available_operations :: proc(calc: ^Calculator, ops: []string) {
    operation_index := 0
    for op in ops {
        switch op[1] {
        case '/':
            calc.available_operations[operation_index] = Divide {
                number = strconv.parse_int(op[2:len(op) - 1], 10) or_continue,
            }
        case '0' ..= '9':
            arrow_index := strings.index(op, "->");
            if arrow_index != -1 {
                number_a := op[1:arrow_index]
                number_b := op[arrow_index + 2:len(op) - 1]

                calc.available_operations[operation_index] = Convert{
                    from = number_a,
                    to = number_b
                }
            } else {
                calc.available_operations[operation_index] = Append{
                    number = strconv.parse_int(op[1:len(op) - 1], 10) or_continue,
                }
            }
        case '*':
            calc.available_operations[operation_index] = Multiply{
                number = strconv.parse_int(op[2:len(op) - 1], 10) or_continue,
            }
        case 'o':
            calc.available_operations[operation_index] = Octal{ }
        case 'b':
            calc.available_operations[operation_index] = Delete{ }
        }
        operation_index += 1
    }
}

solution_a :: proc(input: string) -> string {
    ops := strings.split(input, " ")
    calculator := Calculator{
        available_operations = make([]Operation, len(ops))
    }
    defer delete(calculator.available_operations)
    parse_available_operations(&calculator, ops)
    delete(ops)

    // Number reached -> Amount of times reached it
    reachable_numbers : map[int]int
    defer delete(reachable_numbers)
    reachable_numbers[0] = 1

    last_buffer := make([dynamic]int, 1)
    defer delete(last_buffer)
    new_buffer := make([dynamic]int)
    defer delete(new_buffer)

    for button_presses := 0; button_presses < 3; button_presses += 1 {
        for op in calculator.available_operations {
            for num in last_buffer {
                num :=apply_op(num, op)
                append(&new_buffer, num)
                reachable_numbers[num] += 1
            }
        }

        clear(&last_buffer)
        append(&last_buffer, ..new_buffer[:])
        clear(&new_buffer)
    }

    answer := 0
    for num, amount in reachable_numbers {
        answer += num
    }

    buf := make([dynamic]byte, 128)
    str := strconv.write_int(buf[:], i64(answer), 10)
    return str
}

solution_b :: proc(input: string) -> string {
    ops := strings.split(input, " ")
    calculator := Calculator{
        available_operations = make([]Operation, len(ops))
    }
    defer delete(calculator.available_operations)
    parse_available_operations(&calculator, ops)
    delete(ops)

    // Number reached -> Amount of times reached it
    reachable_numbers : map[int]int
    defer delete(reachable_numbers)
    reachable_numbers[0] = 1

    last_buffer := make([dynamic]int, 1)
    defer delete(last_buffer)
    new_buffer := make([dynamic]int)
    defer delete(new_buffer)

    // What are the chances it takes more than 30 button presses
    for button_presses := 0; button_presses < 30; button_presses += 1 {
        for op in calculator.available_operations {
            for num in last_buffer {
                num := apply_op(num, op)
                if num >= 10000 || num in reachable_numbers {
                    continue;
                }

                append(&new_buffer, num)
                reachable_numbers[num] += 1
            }
        }

        clear(&last_buffer)
        append(&last_buffer, ..new_buffer[:])
        clear(&new_buffer)
    }

    answer := 0
    for num, amount in reachable_numbers {
        answer += num
    }

    buf := make([dynamic]byte, 128)
    str := strconv.write_int(buf[:], i64(answer), 10)
    return str
}

Calculator :: struct {
    available_operations: []Operation
}

Operation :: union {
    Octal,
    Divide,
    Multiply,
    Convert,
    Append,
    Delete
}

apply_op :: proc(number: int, op: Operation) -> int {
    switch resolved_op in op {
    case Octal:
        return apply_octal(number, resolved_op)
    case Divide:
        return apply_divide(number, resolved_op)
    case Multiply:
        return apply_multiply(number, resolved_op)
    case Convert:
        return apply_convert(number, resolved_op)
    case Append:
        return apply_append(number, resolved_op)
    case Delete:
        return apply_delete(number, resolved_op)
    }

    unreachable()
}

Octal :: struct {
}

apply_octal :: proc(number: int, op: Octal) -> int {
    buf : [32]byte
    str_number := strconv.write_int(buf[:], i64(number), 8)
    new_num, _ := strconv.parse_int(str_number, 10)
    return new_num
}

Divide :: struct {
    number: int
}

apply_divide :: proc(number: int, op: Divide) -> int {
    return number / op.number
}

Multiply :: struct {
    number: int
}

apply_multiply :: proc(number: int, op: Multiply) -> int {
    return number * op.number
}

// ;)
Convert :: struct {
    from: string,
    to: string
}

apply_convert :: proc(number: int, op: Convert) -> int {
    buf : [32]byte
    str_number := strconv.write_int(buf[:], i64(number), 10)

    out, was_alloc := strings.replace_all(str_number, op.from, op.to)
    new_num, _ := strconv.parse_int(out, 10)
    if was_alloc {
        delete(out)
    }
    return new_num
}

Append :: struct {
    number: int
}

apply_append :: proc(number: int, op: Append) -> int {
    return number * 10 + op.number
}

Delete :: struct {
}

apply_delete :: proc(number: int, op: Delete) -> int {
    return number / 10
}
