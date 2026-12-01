package one

import strings "core:strings"
import "core:strconv"
import fmt "core:fmt"

solution_a :: proc(input: string) -> string {
    lines := strings.split_lines(input)
    defer delete(lines)

    id_count := make(map[string]uint)
    defer delete(id_count)
    for line in lines {
        id_count[line] += 1
    }

    top_three_ids := [3]string{ }


    for i := 0; i < 3; i += 1 {
        top_id : string
        first_time := true

        for id, current_id_count in id_count {
        // If it's the first cycle of the next number we need to find
            if first_time {
                top_three_ids[i] = id
                top_id = id
                first_time = false
                continue
            }

            if id_count[top_three_ids[i]] < current_id_count {
                top_three_ids[i] = id
                top_id = id
            }
        }

        delete_key(&id_count, top_id)
    }

    x, ok_x := strconv.parse_u64(top_three_ids.x)
    y, ok_y := strconv.parse_u64(top_three_ids.y)
    z, ok_z := strconv.parse_u64(top_three_ids.z)
    assert(ok_x && ok_y && ok_z)

    result := x * y * z
    buf := make([dynamic]byte, 128)
    str := strconv.write_uint(buf[:], u64(result), 10)
    return str
}

solution_b :: proc(input: string) -> string {
    lines := strings.split_lines(input)
    defer delete(lines)

    id_count := make(map[string]uint)
    defer delete(id_count)
    for line in lines {
        id_count[line] += 1
    }

    top_three_ids := [3]string{ }


    for i := 0; i < 3; i += 1 {
        top_id : string
        first_time := true

        for id, current_id_count in id_count {
        // If it's the first cycle of the next number we need to find
            if first_time {
                top_three_ids[i] = id
                top_id = id
                first_time = false
                continue
            }

            if id_count[top_three_ids[i]] >= current_id_count {
                top_three_ids[i] = id
                top_id = id
            }
        }

        delete_key(&id_count, top_id)
    }

    fmt.println(top_three_ids)

    x, ok_x := strconv.parse_u64(top_three_ids.x)
    y, ok_y := strconv.parse_u64(top_three_ids.y)
    z, ok_z := strconv.parse_u64(top_three_ids.z)
    assert(ok_x && ok_y && ok_z)

    result := x * y * z
    buf := make([dynamic]byte, 128)
    str := strconv.write_uint(buf[:], u64(result), 10)
    return str
}