(* RIEN À RETOUCHER ICI EN PRINCIPE *)

type t = private { x : float; fire : bool }
(** Une entrée produite par la souris. [x] est l'abscisse du tank. [fire] vaut
    [true] au tick où le bouton de la souris s'enfonce. *)

val controls : t Flux.flux
(** Flux infini d'entrées lues sur la souris. [x] est borné dans
    [[Config.tank_w /. 2., Config.frame_w -. Config.tank_w /. 2.]]. [fire] vaut
    [true] quand le bouton est enfoncé et qu'il était relâché au tick précédent
    (front montant). Ne consommer qu'après l'ouverture de la fenêtre Graphics.
*)
