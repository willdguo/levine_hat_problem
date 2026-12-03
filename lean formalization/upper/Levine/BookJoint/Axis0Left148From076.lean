import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part76 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 76 77 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 76 1 (by kernel_check_true)

private theorem part77 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 77 78 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 77 1 (by kernel_check_true)

private theorem part78 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 78 79 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 78 1 (by kernel_check_true)

theorem checked148From76 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 76 79 :=
  (join part76 (join part77 part78))

end Levine.BookPair.Joint
