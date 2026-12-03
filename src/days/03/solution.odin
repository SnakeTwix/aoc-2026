package three

import strings "core:strings"
import "core:strconv"
import fmt "core:fmt"

TileState :: enum {
    Empty, Tree
}

solution_a :: proc(input: string) -> string {
    lines := strings.split_lines(input)
    defer delete(lines)

    // Could initialize the inner arrays right away as well but don't feel like it
    forest_matrix := make([][]TileState, len(lines))
    defer delete(forest_matrix)

    for y := 0; y < len(lines); y += 1 {
        line := lines[y]
        forest_matrix[y] = make([]TileState, len(line))

        for x := 0; x < len(line); x += 1 {
            if line[x] == '.' {
                forest_matrix[y][x] = .Empty
            } else {
                forest_matrix[y][x] = .Tree
            }
        }
    }

    pattern_count := 0
    for y := 0; y < len(forest_matrix); y += 1 {
        line := forest_matrix[y]

        for x := 0; x < len(line); x += 1 {
            tile := line[x]
            if tile == .Empty {
                continue
            }

            for next_tile := x + 1; next_tile < len(line); next_tile += 1 {
                newTile := line[next_tile]
                if newTile == .Empty {
                    continue
                }

                side_length := next_tile - x
                if y + side_length >= len(forest_matrix) {
                    continue
                }

                if forest_matrix[y + side_length][x] == .Tree && forest_matrix[y + side_length][x + side_length] == .Tree {
                    pattern_count += 1
                }
            }
        }
    }
    for y := 0; y < len(forest_matrix); y += 1{
        delete(forest_matrix[y])
    }

    buf := make([dynamic]byte, 128)
    str := strconv.write_int(buf[:], i64(pattern_count), 10)
    return str
}

solution_b :: proc(input: string) -> string {
    lines := strings.split_lines(input)
    defer delete(lines)

    // Could initialize the inner arrays right away as well but don't feel like it
    forest_matrix := make([][]TileState, len(lines))
    defer delete(forest_matrix)

    for y := 0; y < len(lines); y += 1 {
        line := lines[y]
        forest_matrix[y] = make([]TileState, len(line))

        for x := 0; x < len(line); x += 1 {
            if line[x] == '.' {
                forest_matrix[y][x] = .Empty
            } else {
                forest_matrix[y][x] = .Tree
            }
        }
    }

    pattern_count := 0
    for y := 0; y < len(forest_matrix); y += 1 {
        line := forest_matrix[y]

        for x := 0; x < len(line); x += 1 {
            tile := line[x]
            if tile == .Empty {
                continue
            }

            for next_offset_y := y; next_offset_y < len(forest_matrix); next_offset_y += 1 {
                for next_offset_x := x + 1; next_offset_x < len(forest_matrix[next_offset_y]); next_offset_x += 1 {
                    new_tile := forest_matrix[next_offset_y][next_offset_x];
                    if new_tile == .Empty {
                        continue
                    }

                    side_length_x := next_offset_x - x
                    side_length_y := next_offset_y - y;

                    corner_3_x := next_offset_x - side_length_y
                    corner_3_y := next_offset_y + side_length_x

                    if corner_3_y < 0 || corner_3_x < 0 {
                        continue
                    }
                    if corner_3_y >= len(forest_matrix) || corner_3_x >= len(forest_matrix[corner_3_y]) {
                        continue
                    }

                    corner_3 := forest_matrix[corner_3_y][corner_3_x]
                    if corner_3 == .Empty {
                        continue
                    }

                    corner_4_x := x - side_length_y
                    corner_4_y := y + side_length_x

                    if corner_4_y < 0 || corner_4_x < 0 {
                        continue
                    }
                    if corner_4_y >= len(forest_matrix) || corner_4_x >= len(forest_matrix[corner_4_y]) {
                        continue
                    }

                    corner_4 := forest_matrix[corner_4_y][corner_4_x]
                    if corner_4 == .Empty {
                        continue
                    }

                    pattern_count += 1
                }
            }
        }
    }
    for y := 0; y < len(forest_matrix); y += 1{
        delete(forest_matrix[y])
    }

    buf := make([dynamic]byte, 128)
    str := strconv.write_int(buf[:], i64(pattern_count), 10)
    return str
}