import Levine.BookJoint.Quick

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem part53 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 53 55 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 53 2 (by kernel_check_true)

private theorem part55 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 55 65 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 55 10 (by kernel_check_true)

private theorem part65 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 65 66 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 65 1 (by kernel_check_true)

private theorem part66 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 66 67 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 66 1 (by kernel_check_true)

private theorem part67 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 67 68 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 67 1 (by kernel_check_true)

private theorem part68 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 68 69 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 68 1 (by kernel_check_true)

theorem checked148From53 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 53 69 :=
  (join (join part53 (join part55 part65)) (join part66 (join part67 part68)))

end Levine.BookPair.Joint
