val frequence : float
(** 60, en hertz. *)

val dt : float
(** [1 / frequence], en secondes. *)

val frame_w : float
(** Largeur de la fenêtre, en pixels. *)

val frame_h : float
(** Hauteur de la fenêtre, en pixels. *)

val tank_w : float
(** Largeur du tank, en pixels. [Input.controls] borne l'abscisse de la souris
    pour qu'un tank de cette largeur reste dans le cadre. *)
