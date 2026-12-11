type vec2 = { x : float; y : float }

let make x y = { x; y }
let zero : vec2 = make 0. 0.
let ( |+| ) (u : vec2) (w : vec2) : vec2 = make (u.x +. w.x) (u.y +. w.y)
let ( |*| ) (s : float) (u : vec2) : vec2 = make (s *. u.x) (s *. u.y)

let displace (dt : float) (p : vec2) (v : vec2) : vec2 =
  p |+| make (dt *. v.x) (dt *. v.y)

let equal (u : vec2) (w : vec2) : bool =
  let tolerance : float = 1e-6 in
  abs_float (u.x -. w.x) < tolerance && abs_float (u.y -. w.y) < tolerance

let dist2 (u : vec2) (w : vec2) : float =
  let dx = u.x -. w.x in
  let dy = u.y -. w.y in
  (dx *. dx) +. (dy *. dy)
