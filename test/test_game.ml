open Libspin

let%test "test de [Game.game_hello]" =
  String.equal (Game.game_hello ()) "Hello!"
