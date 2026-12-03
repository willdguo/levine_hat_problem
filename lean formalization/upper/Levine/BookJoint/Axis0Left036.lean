import Levine.BookJoint.Data

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 100000000
set_option Elab.async false

private theorem part0 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 0 16 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 0 16 (by kernel_check_true)
private theorem part16 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 16 32 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 16 16 (by kernel_check_true)
private theorem part32 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 32 41 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 32 9 (by kernel_check_true)
private theorem part41 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 41 47 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 41 6 (by kernel_check_true)
private theorem part47 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 47 53 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 47 6 (by kernel_check_true)
private theorem part53 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 53 69 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 53 16 (by kernel_check_true)
private theorem part69 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 69 85 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 69 16 (by kernel_check_true)
private theorem part85 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 85 101 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 85 16 (by kernel_check_true)
private theorem part101 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 101 117 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 101 16 (by kernel_check_true)
private theorem part117 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 117 133 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 117 16 (by kernel_check_true)
private theorem part133 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 133 149 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 133 16 (by kernel_check_true)
private theorem part149 : Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 149 155 := @tile (fun j => run 0 36 (Fin.ofNat 155 j)) 149 6 (by kernel_check_true)

theorem checked0_36 (j : Fin 155) : run 0 36 j=true := by
  have h := (show Holds (fun j => run 0 36 (Fin.ofNat 155 j)) 0 155 from (join (join (join part0 (join part16 part32)) (join part41 (join part47 part53))) (join (join part69 (join part85 part101)) (join part117 (join part133 part149))))) j.val (Nat.zero_le _) j.isLt
  change run 0 36 (Fin.ofNat 155 j.val)=true at h
  have eq : Fin.ofNat 155 j.val=j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  rwa [eq] at h

end Levine.BookPair.Joint
