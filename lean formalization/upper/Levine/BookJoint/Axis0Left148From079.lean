import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part79 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 79 80 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 79 1 (by kernel_check_true)

private theorem part80 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 80 82 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 80 2 (by kernel_check_true)

private theorem part82 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 82 83 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 82 1 (by kernel_check_true)

private theorem part83 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 83 84 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 83 1 (by kernel_check_true)

theorem checked148From79 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 79 84 :=
  (join (join part79 part80) (join part82 part83))

end Levine.BookPair.Joint
