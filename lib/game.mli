val game_hello : unit -> string

type tank = { x: float }
type missile = { x: float; y: float }

(* TODO: aliens, bunkers *)
type frame = { score: int; tank: tank; missile: missile }
val init: frame

(*
  En considerant 'frame' comme 'etat en un tick'
  Calcule la frame suivante en fonction de la frame actuelle
  Parametres supplémentaires (ie Input) à voir plus tard
*)
val process : frame -> frame