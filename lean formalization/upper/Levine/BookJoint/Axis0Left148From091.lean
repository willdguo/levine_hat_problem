import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part91 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 91 92 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 91 1 (by kernel_check_true)

private theorem part92 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 92 94 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 92 2 (by kernel_check_true)

private theorem part94 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 94 95 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 94 1 (by kernel_check_true)

private theorem part95 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 95 96 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 95 1 (by kernel_check_true)

theorem checked148From91 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 91 96 :=
  (join (join part91 part92) (join part94 part95))

end Levine.BookPair.Joint
