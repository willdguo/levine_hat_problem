import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part69 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 69 70 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 69 1 (by kernel_check_true)

private theorem part70 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 70 71 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 70 1 (by kernel_check_true)

private theorem part71 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 71 72 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 71 1 (by kernel_check_true)

theorem checked148From69 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 69 72 :=
  (join part69 (join part70 part71))

end Levine.BookPair.Joint
