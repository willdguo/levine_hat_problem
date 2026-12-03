import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part110 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 110 111 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 110 1 (by kernel_check_true)

private theorem part111 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 111 112 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 111 1 (by kernel_check_true)

private theorem part112 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 112 113 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 112 1 (by kernel_check_true)

theorem checked148From110 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 110 113 :=
  (join part110 (join part111 part112))

end Levine.BookPair.Joint
