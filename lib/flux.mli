type 'a flux = Tick of ('a * 'a flux) option Lazy.t

val vide : 'a flux
val cons : 'a -> 'a flux -> 'a flux
val unfold : ('s -> ('a * 's) option) -> 's -> 'a flux
val filter : ('a -> bool) -> 'a flux -> 'a flux
val append : 'a flux -> 'a flux -> 'a flux
val constant : 'a -> 'a flux
val map : ('a -> 'b) -> 'a flux -> 'b flux
val uncons : 'a flux -> ('a * 'a flux) option
val apply : ('a -> 'b) flux -> 'a flux -> 'b flux
val map2 : ('a -> 'b -> 'c) -> 'a flux -> 'b flux -> 'c flux

val zip : 'a flux -> 'b flux -> ('a * 'b) flux
(** [zip a b] émet les paires de ticks alignés, comme
    [map2 (fun x y -> (x, y))]. *)

val unless : 'a flux -> ('a -> bool) -> ('a -> 'a flux) -> 'a flux

val fork : ('a -> bool) -> ('a -> 'a flux -> 'a flux) -> 'a flux -> 'a flux
(** [fork cond k flux] généralise [unless] : il émet [flux] tant que [cond] est
    faux. Le premier élément [t] pour lequel [cond t] vaut n'est pas émis. À
    partir de cet élément, le flux est [k t suffixe] (où [suffixe] est le
    sous-flux de [flux] commençant par [t] *)

val integre : float -> Vec.vec2 -> Vec.vec2 flux -> Vec.vec2 flux
