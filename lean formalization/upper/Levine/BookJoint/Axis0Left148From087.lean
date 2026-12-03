import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part87 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 87 88 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 87 1 (by kernel_check_true)

private theorem part88 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 88 89 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 88 1 (by kernel_check_true)

private theorem part89 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 89 90 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 89 1 (by kernel_check_true)

private theorem part90 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 90 91 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 90 1 (by kernel_check_true)

theorem checked148From87 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 87 91 :=
  (join (join part87 part88) (join part89 part90))

end Levine.BookPair.Joint
