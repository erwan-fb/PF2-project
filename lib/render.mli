(* RIEN À RETOUCHER ICI EN PRINCIPE *)

(** La fenêtre Graphics. Aucune règle de jeu ici. *)

val render : string -> float -> View.frame Flux.flux -> int
(** [render graphic_format dt frames] ouvre une fenêtre de format
    [graphic_format] et dessine chaque image toutes les [dt] secondes. Chaque
    image est dessinée par [View.draw].

    Renvoie le score de la dernière image dessinée, ou [0] si aucune image n'a
    été dessinée. S'arrête quand le flux finit, ou quand le joueur appuie sur
    [q], [Q], Échap, ou ferme la fenêtre. *)
