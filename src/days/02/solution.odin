package two

import strings "core:strings"
import "core:strconv"
import fmt "core:fmt"
import "core:log"
import "core:math"

solution_a :: proc(input: string) -> string {
    full_loop_distance :: 6
    current_waypoint := get_index('r')
    total_travel := 0

    for waypoint in input {
        waypoint_index := get_index(waypoint)

        if current_waypoint == waypoint_index {
            total_travel += full_loop_distance
            continue
        }

        if current_waypoint > waypoint_index {
            total_travel += full_loop_distance
        }

        // No need to invernt sign, because we loop basically
        current_travel := waypoint_index - current_waypoint
        total_travel += current_travel

        current_waypoint = waypoint_index
    }

    buf := make([dynamic]byte, 128)
    str := strconv.write_int(buf[:], i64(total_travel), 10)
    return str
}

solution_b :: proc(input: string) -> string {
    full_loop_distance :: 6
    current_waypoint := get_index('r')
    waypoint_counts : [full_loop_distance]int;

    for waypoint in input {
        waypoint_index := get_index(waypoint)
        waypoint_counts[waypoint_index] += 1
    }

    amount_travelled_when_changing_to_other_waypoints := 0

    // We want to start at red so we start iterating from 0, and red = 0
    for i := 0; i < full_loop_distance; i += 1 {

    // We don't care about orange because it'll be the last one either way
        if i == get_index('o') {
            continue
        }

        // If there are no waypoints we shouldn't count
        if waypoint_counts[i] == 0 {
            continue
        }

        // There could theoretically be a case, where we don't have ALL the waypoints
        // Currently, we have a representation of the path like this roygbv => [1, 1, 1, 1, 1, 1] being the amount of waypoints
        // Or it could be something like this rrygbb => [2, 0, 1, 1, 1, 1]
        // Because of this we can't assume that every waypoints exists and we need a loop to figure out what would actually be the jump between waypoints
        for j := 1; j < full_loop_distance - 1; j += 1 {
            previous_waypoint_index := (i - j + full_loop_distance) % full_loop_distance
            if previous_waypoint_index == get_index('r') {
                break
            };

            previous_waypoint_count := waypoint_counts[previous_waypoint_index]
            if previous_waypoint_count != 0 {
                change_travel := previous_waypoint_index - i
                if change_travel < 0 {
                    amount_travelled_when_changing_to_other_waypoints += full_loop_distance
                }

                amount_travelled_when_changing_to_other_waypoints += change_travel
                break
            }
        }

    }

    for i := 1; i < full_loop_distance; i += 1 {
        if waypoint_counts[i] == 0 {
            continue
        }

        amount_travelled_when_changing_to_other_waypoints += (waypoint_counts[i] - 1) * full_loop_distance
    }

    amount_travelled_when_changing_to_other_waypoints += waypoint_counts[0] * full_loop_distance

    buf := make([dynamic]byte, 128)
    str := strconv.write_int(buf[:], i64(amount_travelled_when_changing_to_other_waypoints), 10)
    return str
}

get_index :: proc(waypoint: rune) -> int {
    switch waypoint {
    case 'r':
        return 0
    case 'o':
        return 1
    case 'y':
        return 2
    case 'g':
        return 3
    case 'b':
        return 4
    case 'v':
        return 5
    }

    log.fatal("Unknown waypoint passed:", waypoint)
    return -1
}