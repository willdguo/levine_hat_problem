import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part43 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 43 45 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 43 2 (by kernel_check_true)

private theorem part45 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 45 47 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 45 2 (by kernel_check_true)

private theorem part47 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 47 49 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 47 2 (by kernel_check_true)

private theorem part49 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 49 51 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 49 2 (by kernel_check_true)

private theorem part51 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 51 53 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 51 2 (by kernel_check_true)

theorem checked148From43 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 43 53 :=
  (join (join part43 part45) (join part47 (join part49 part51)))

end Levine.BookPair.Joint
