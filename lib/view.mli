(** La projection du jeu sur une image. Aucune règle de jeu ici. *)

type frame = Game.frame
(*
  score:          int
  pos tank:       float
  pos missile:    x: float, y: float

  etat briques: x y
  etat ennemis: x y
    -> direction calculee selon y
  etat bombes: x y dx dy
*)

val project : unit -> frame Flux.flux
(** [project ()] produit le flux des éléments du jeu qui ont vocation à être
  affichés. Le résultat s'arrête quand l'un de ces flux s'arrête. *)

val draw : frame -> unit
(** [draw frame] dessine les entités de [frame]. *)
