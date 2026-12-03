package main

import os "core:os"
import log "core:log"
import filepath "core:path/filepath"
import fmt "core:fmt"
import strings "core:strings"
import "core:debug/trace"
import time "core:time"

// Solutions

import one "./days/01"
import two "./days/02"
import three "./days/03"

cwd_global : string;

DAY_ONE :: false
DAY_TWO :: false
DAY_THREE :: true

main :: proc() {
// https://pkg.odin-lang.org/core/debug/trace/
    track: trace.Tracking_Allocator
    trace.tracking_allocator_init(&track, context.allocator)
    context.allocator = trace.tracking_allocator(&track)

    defer trace.tracking_allocator_destroy(&track)
    defer trace.tracking_allocator_print_results(&track)

    // https://github.com/odin-lang/examples/blob/4f38f96d3f09cb7f0ab73232b3506a6552375916/dir_info/main.odin#L10
    cwd, wd_err := os.get_working_directory(context.allocator)
    if wd_err != nil {
        log.fatal("Could not get working directory: %v", wd_err)
    }
    defer delete(cwd)

    // Is this okay? idk
    cwd_global = cwd;

    when DAY_ONE {
        fmt.println("-----")
        fmt.println("Day 01 A")
        run_solution("./src/days/01/input.txt", one.solution_a)

        fmt.println("-----")
        fmt.println("Day 01 B")
        run_solution("./src/days/01/input.txt", one.solution_b)
    }

    when DAY_TWO {
        fmt.println("-----")
        fmt.println("Day 02 A")
        run_solution("./src/days/02/input.txt", two.solution_a)

        fmt.println("-----")
        fmt.println("Day 02 B")
        run_solution("./src/days/02/input.txt", two.solution_b)
    }

    when DAY_THREE {
        fmt.println("-----")
        fmt.println("Day 03 A")
        run_solution("./src/days/03/input.txt", three.solution_a)

        fmt.println("-----")
        fmt.println("Day 03 B")
        run_solution("./src/days/03/input.txt", three.solution_b)
    }
}

run_solution :: proc(path: string, func: proc(string) -> string) {
    input := get_input(path)
    defer delete(input)

    start_time := time.tick_now()
    output := func(input)
    fmt.println("Solution output:", output)
    fmt.println("Took time:", time.tick_since(start_time))

    delete(output)
}

get_input :: proc(file_path: string) -> string {
    assert(cwd_global != "")

    file_path, err_path_join := filepath.join({ cwd_global, file_path })
    defer delete(file_path)
    if err_path_join != .None {
        log.fatal("Couldn't join the path: ", err_path_join)
    }

    // Could use read from file, but this seems a bit more fun!
    file, err_open_file := os.open(file_path)
    if err_open_file != os.ERROR_NONE {
        log.fatal("Couldn't open file: ", file_path)
    }

    content, err_read_file := os.read_entire_file(file, context.allocator)
    defer delete(content)
    if err_read_file != os.ERROR_NONE {
        log.fatal("Couldn't read file: ", file_path)
    }

    str := transmute(string)content

    // TRIM BOM. ALL MY HOMIES HATE BOM
    str = strings.trim_prefix(str, "\xEF\xBB\xBF")

    return strings.clone(str)
}
