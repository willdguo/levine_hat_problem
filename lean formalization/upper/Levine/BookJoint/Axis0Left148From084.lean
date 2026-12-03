import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part84 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 84 85 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 84 1 (by kernel_check_true)

private theorem part85 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 85 86 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 85 1 (by kernel_check_true)

private theorem part86 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 86 87 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 86 1 (by kernel_check_true)

theorem checked148From84 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 84 87 :=
  (join part84 (join part85 part86))

end Levine.BookPair.Joint
