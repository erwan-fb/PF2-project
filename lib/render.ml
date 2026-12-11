open Graphics
(* RIEN À RETOUCHER ICI EN PRINCIPE *)

let disarm_graphics () : unit =
  ignore
    (Unix.setitimer Unix.ITIMER_REAL { Unix.it_interval = 0.; it_value = 0. })

let quit_requested () : bool =
  let rec drain (quit : bool) : bool =
    match key_pressed () with
    | false -> quit
    | true -> (
        match read_key () with
        | 'q' | 'Q' | '\027' -> drain true
        | _ -> drain quit)
  in
  drain false

let render (graphic_format : string) (dt : float)
    (frames : View.frame Flux.flux) : int =
  let rec loop (last : int) (flux : View.frame Flux.flux) : int =
    match Flux.uncons flux with
    | None -> last
    | Some (frame, rest) -> (
        match quit_requested () with
        | true -> last
        | false ->
            set_color black;
            fill_rect 0 0 (size_x ()) (size_y ());
            View.draw frame;
            synchronize ();
            Unix.sleepf dt;
            loop frame.score rest)
  in
  open_graph graphic_format;
  auto_synchronize false;
  disarm_graphics ();
  let final_score = try loop 0 frames with Graphic_failure _ -> 0 in
  close_graph ();
  final_score
