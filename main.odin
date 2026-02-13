package main

import "core:c"
import "core:fmt"
import rl "vendor:raylib"

W_HEIGHT :: 450
W_WIDTH :: 800

Position :: struct {
	x, y: c.int,
}

Coordinate :: struct {
	x, y: c.int,
}

Paddle :: struct {
	size:  Coordinate,
	pos:   Position,
	color: rl.Color,
}

Ball :: struct {
	size:  Coordinate,
	pos:   Position,
	color: rl.Color,
}

GameState :: struct {
	in_progress:      bool,
	player, opponent: Paddle,
	ball:             Ball,
}

draw :: proc(game_state: ^GameState) {
	rl.DrawRectangle(
		game_state.player.pos.x,
		game_state.player.pos.y,
		game_state.player.size.x,
		game_state.player.size.y,
		game_state.player.color,
	)
	rl.DrawRectangle(
		game_state.opponent.pos.x,
		game_state.opponent.pos.y,
		game_state.opponent.size.x,
		game_state.opponent.size.y,
		game_state.opponent.color,
	)
	rl.DrawRectangle(
		game_state.ball.pos.x,
		game_state.ball.pos.y,
		game_state.ball.size.x,
		game_state.ball.size.y,
		game_state.ball.color,
	)
}

update :: proc(game_state: ^GameState) {
	rl.ClearBackground(rl.BLACK)
	if rl.IsKeyDown(.W) || rl.IsKeyDown(.UP) {
		game_state.player.pos.y -= 7
	}
	if rl.IsKeyDown(.S) || rl.IsKeyDown(.DOWN) {
		game_state.player.pos.y += 7
	}
}

main :: proc() {
	player := Paddle{{10, 50}, {30, W_HEIGHT / 2 - 25}, rl.WHITE}
	opponent := Paddle{{10, 50}, {W_WIDTH - 30, W_HEIGHT / 2 - 25}, rl.WHITE}
	ball := Ball{{15, 15}, {W_WIDTH / 2 - 15, W_HEIGHT / 2 - 15}, rl.WHITE}
	game_state := GameState {
		in_progress = true,
		player      = player,
		opponent    = opponent,
		ball        = ball,
	}

	rl.InitWindow(W_WIDTH, W_HEIGHT, "Pong")
	rl.SetTargetFPS(60)

	for !rl.WindowShouldClose() {
		update(&game_state)

		rl.BeginDrawing()
		defer rl.EndDrawing()

		draw(&game_state)
	}
}
