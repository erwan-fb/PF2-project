type 'a flux = Tick of ('a * 'a flux) option Lazy.t

let vide : 'a flux = Tick (lazy None)
let cons (t : 'a) (q : 'a flux) : 'a flux = Tick (lazy (Some (t, q)))

let uncons (flux : 'a flux) : ('a * 'a flux) option =
  match flux with Tick (lazy flux) -> flux

let rec apply (f : ('a -> 'b) flux) (x : 'a flux) : 'b flux =
  Tick
    (lazy
      (match (uncons f, uncons x) with
      | None, _ -> None
      | _, None -> None
      | Some (tf, qf), Some (tx, qx) -> Some (tf tx, apply qf qx)))

let rec unfold (f : 's -> ('a * 's) option) (e : 's) : 'a flux =
  Tick
    (lazy
      (match f e with None -> None | Some (t, e') -> Some (t, unfold f e')))

let rec filter (p : 'a -> bool) (flux : 'a flux) : 'a flux =
  Tick
    (lazy
      (match uncons flux with
      | None -> None
      | Some (t, q) -> if p t then Some (t, filter p q) else uncons (filter p q)))

let rec append (flux1 : 'a flux) (flux2 : 'a flux) : 'a flux =
  Tick
    (lazy
      (match uncons flux1 with
      | None -> uncons flux2
      | Some (t1, q1) -> Some (t1, append q1 flux2)))

let constant (c : 'a) : 'a flux = unfold (fun () -> Some (c, ())) ()
let map (f : 'a -> 'b) (i : 'a flux) : 'b flux = apply (constant f) i

let map2 (f : 'a -> 'b -> 'c) (i1 : 'a flux) (i2 : 'b flux) : 'c flux =
  apply (apply (constant f) i1) i2

let zip (i1 : 'a flux) (i2 : 'b flux) : ('a * 'b) flux =
  map2 (fun x y -> (x, y)) i1 i2

let rec fork (cond : 'a -> bool) (k : 'a -> 'a flux -> 'a flux) (flux : 'a flux)
    : 'a flux =
  Tick
    (lazy
      (match uncons flux with
      | None -> None
      | Some (t, q) ->
          if cond t then uncons (k t (cons t q)) else Some (t, fork cond k q)))

let unless (flux : 'a flux) (cond : 'a -> bool) (f_cond : 'a -> 'a flux) :
    'a flux =
  fork cond (fun t _ -> f_cond t) flux

let integre (dt : float) (init : Vec.vec2) (flux : Vec.vec2 flux) :
    Vec.vec2 flux =
  let iter (acc : Vec.vec2) (x : Vec.vec2) : Vec.vec2 = Vec.displace dt acc x in
  let rec acc = Tick (lazy (Some (init, map2 iter acc flux))) in
  acc
