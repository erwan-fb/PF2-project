(** Un vecteur en pixels. L'origine est en bas à gauche, [y] pointe vers le
    haut. *)

type vec2 = private { x : float; y : float }

val make : float -> float -> vec2
(** [make x y] construit un vecteur. *)

val zero : vec2
(** Le vecteur nul. *)

val ( |+| ) : vec2 -> vec2 -> vec2
(** Somme de vecteurs. *)

val ( |*| ) : float -> vec2 -> vec2
(** Multiplication par un scalaire. *)

val displace : float -> vec2 -> vec2 -> vec2
(** [displace dt p v] est le point [p] après [dt] à la vitesse [v], c'est-à-dire
    [p |+| (dt |*| v)] une fois [v] lu comme un déplacement. *)

val equal : vec2 -> vec2 -> bool
(** [equal u w] teste l'égalité de vecteurs. Égalité approchée pour tenir compte
    des variations de résultats dues aux calculs sur flottants et conversions.
*)

val dist2 : vec2 -> vec2 -> float
(** Carré de la distance entre deux points. Comparer les carrés évite une racine
    carrée et garde les comparaisons exactes. *)
