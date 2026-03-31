package main

import rl "vendor:raylib"
import "core:math/rand"

main :: proc() {
	// sim setup
	grid_w : i32 : 100
	grid_h : i32 : 100

 	daisy_chance_w :: 0.05
 	daisy_chance_b :: 0.05

	CellType :: enum{Empty, BlackDaisy, WhiteDaisy}

	grid : [grid_h][grid_w]CellType

	for i in 0..<grid_h {
		for j in 0..<grid_w {
			r : f32 = rand.float32()

			if r < daisy_chance_b {
				grid[i][j] = .BlackDaisy
			} else if r < daisy_chance_w + daisy_chance_b {
				grid[i][j] = .WhiteDaisy
			} else {
				grid[i][j] = .Empty
			}
		}
	}

	// rl setup
	px_per_cell :: 8
	rl.InitWindow(grid_w * px_per_cell, grid_h * px_per_cell, "welcome to daisy world")
	defer rl.CloseWindow()

	for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		defer rl.EndDrawing()

		// simulate

		// draw
		rl.ClearBackground({160, 200, 255, 255})

		// 	draw daisies
		for i in 0..<grid_h {
			for j in 0..<grid_w {
				#partial switch grid[i][j] {
					case .BlackDaisy:
						rl.DrawRectangle(j * px_per_cell, i * px_per_cell, px_per_cell, px_per_cell, rl.BLACK)
					case .WhiteDaisy:
						rl.DrawRectangle(j * px_per_cell, i * px_per_cell, px_per_cell, px_per_cell, rl.WHITE)
				}
			}
		}
	}
}
