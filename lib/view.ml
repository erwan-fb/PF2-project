type frame = Game.frame

let project () : frame Flux.flux =
  Flux.unfold (fun (current: frame) -> 
    let next = Game.process current in Some (next, next)
  ) Game.init
let draw (_frame : frame) : unit = ()
