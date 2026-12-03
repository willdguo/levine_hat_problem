import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part96 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 96 97 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 96 1 (by kernel_check_true)

private theorem part97 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 97 108 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 97 11 (by kernel_check_true)

private theorem part108 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 108 109 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 108 1 (by kernel_check_true)

private theorem part109 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 109 110 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 109 1 (by kernel_check_true)

theorem checked148From96 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 96 110 :=
  (join (join part96 part97) (join part108 part109))

end Levine.BookPair.Joint
