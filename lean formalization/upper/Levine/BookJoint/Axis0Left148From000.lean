import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part0 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 0 16 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 0 16 (by kernel_check_true)

private theorem part16 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 16 32 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 16 16 (by kernel_check_true)

private theorem part32 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 32 37 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 32 5 (by kernel_check_true)

private theorem part37 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 37 39 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 37 2 (by kernel_check_true)

private theorem part39 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 39 41 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 39 2 (by kernel_check_true)

private theorem part41 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 41 43 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 41 2 (by kernel_check_true)

theorem checked148From0 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 0 43 :=
  (join (join part0 (join part16 part32)) (join part37 (join part39 part41)))

end Levine.BookPair.Joint
