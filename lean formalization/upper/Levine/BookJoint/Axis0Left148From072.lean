import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part72 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 72 73 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 72 1 (by kernel_check_true)

private theorem part73 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 73 74 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 73 1 (by kernel_check_true)

private theorem part74 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 74 75 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 74 1 (by kernel_check_true)

private theorem part75 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 75 76 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 75 1 (by kernel_check_true)

theorem checked148From72 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 72 76 :=
  (join (join part72 part73) (join part74 part75))

end Levine.BookPair.Joint
