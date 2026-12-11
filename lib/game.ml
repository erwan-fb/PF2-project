let game_hello () = "Hello SPIN World!"

type tank = { x: float }
type missile = { x: float; y: float }

(* TODO: aliens, bunkers *)
type frame = { score: int; tank: tank; missile: missile }
let init = {
  score = 0;
  tank = { x = 0. };
  missile = { x = 0.; y = 0. }
}

(*
  En considerant 'frame' comme 'etat en un tick'
  Calcule la frame suivante en fonction de la frame actuelle
  Parametres supplémentaires (ie Input) à voir plus tard
*)
let process (current: frame): frame =
  current