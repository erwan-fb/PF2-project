(* RIEN À RETOUCHER ICI EN PRINCIPE *)

type t = { x : float; fire : bool }

let make (x : float) (fire : bool) : t = { x; fire }

let clamp_x (mx : float) : float =
  let lo = Config.tank_w /. 2. in
  let hi = Config.frame_w -. (Config.tank_w /. 2.) in
  if mx < lo then lo else if mx > hi then hi else mx

let decode (raw : (float * bool) Flux.flux) : t Flux.flux =
  let xs = Flux.map (fun (mx, _) -> clamp_x mx) raw in
  let down = Flux.map (fun (_, d) -> d) raw in
  let prev = Flux.cons false down in
  let fire = Flux.map2 (fun p d -> d && not p) prev down in
  Flux.map2 (fun x fire -> make x fire) xs fire

let raw_mouse : (float * bool) Flux.flux =
  Flux.unfold
    (fun () ->
      let x, _ = Graphics.mouse_pos () in
      Some ((float_of_int x, Graphics.button_down ()), ()))
    ()

let controls : t Flux.flux = decode raw_mouse
