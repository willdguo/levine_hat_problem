import Levine.BookJoint.Data

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 100000000
set_option Elab.async false

private theorem part0 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 0 16 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 0 16 (by kernel_check_true)
private theorem part16 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 16 32 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 16 16 (by kernel_check_true)
private theorem part32 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 32 48 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 32 16 (by kernel_check_true)
private theorem part48 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 48 64 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 48 16 (by kernel_check_true)
private theorem part64 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 64 80 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 64 16 (by kernel_check_true)
private theorem part80 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 80 96 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 80 16 (by kernel_check_true)
private theorem part96 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 96 112 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 96 16 (by kernel_check_true)
private theorem part112 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 112 128 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 112 16 (by kernel_check_true)
private theorem part128 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 128 142 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 128 14 (by kernel_check_true)
private theorem part142 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 142 152 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 142 10 (by kernel_check_true)
private theorem part152 : Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 152 155 := @tile (fun j => run 0 152 (Fin.ofNat 155 j)) 152 3 (by kernel_check_true)

theorem checked0_152 (j : Fin 155) : run 0 152 j=true := by
  have h := (show Holds (fun j => run 0 152 (Fin.ofNat 155 j)) 0 155 from (join (join (join part0 part16) (join part32 (join part48 part64))) (join (join part80 (join part96 part112)) (join part128 (join part142 part152))))) j.val (Nat.zero_le _) j.isLt
  change run 0 152 (Fin.ofNat 155 j.val)=true at h
  have eq : Fin.ofNat 155 j.val=j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  rwa [eq] at h

end Levine.BookPair.Joint
