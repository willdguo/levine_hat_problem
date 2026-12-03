import Levine.BookJoint.Data

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 100000000
set_option Elab.async false

private theorem part0 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 0 9 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 0 9 (by kernel_check_true)
private theorem part9 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 9 15 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 9 6 (by kernel_check_true)
private theorem part15 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 15 23 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 15 8 (by kernel_check_true)
private theorem part23 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 23 39 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 23 16 (by kernel_check_true)
private theorem part39 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 39 45 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 39 6 (by kernel_check_true)
private theorem part45 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 45 51 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 45 6 (by kernel_check_true)
private theorem part51 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 51 65 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 51 14 (by kernel_check_true)
private theorem part65 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 65 70 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 65 5 (by kernel_check_true)
private theorem part70 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 70 73 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 70 3 (by kernel_check_true)
private theorem part73 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 73 77 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 73 4 (by kernel_check_true)
private theorem part77 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 77 82 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 77 5 (by kernel_check_true)
private theorem part82 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 82 85 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 82 3 (by kernel_check_true)
private theorem part85 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 85 88 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 85 3 (by kernel_check_true)
private theorem part88 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 88 94 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 88 6 (by kernel_check_true)
private theorem part94 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 94 108 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 94 14 (by kernel_check_true)
private theorem part108 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 108 111 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 108 3 (by kernel_check_true)
private theorem part111 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 111 114 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 111 3 (by kernel_check_true)
private theorem part114 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 114 118 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 114 4 (by kernel_check_true)
private theorem part118 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 118 123 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 118 5 (by kernel_check_true)
private theorem part123 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 123 126 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 123 3 (by kernel_check_true)
private theorem part126 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 126 130 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 126 4 (by kernel_check_true)
private theorem part130 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 130 136 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 130 6 (by kernel_check_true)
private theorem part136 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 136 148 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 136 12 (by kernel_check_true)
private theorem part148 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 148 149 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 148 1 (by kernel_check_true)
private theorem part149 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 149 150 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 149 1 (by kernel_check_true)
private theorem part150 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 150 151 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 150 1 (by kernel_check_true)
private theorem part151 : Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 151 155 := @tile (fun j => run 0 9 (Fin.ofNat 155 j)) 151 4 (by kernel_check_true)

theorem checked0_9 (j : Fin 155) : run 0 9 j=true := by
  have h := (show Holds (fun j => run 0 9 (Fin.ofNat 155 j)) 0 155 from (join (join (join (join part0 (join part9 part15)) (join part23 (join part39 part45))) (join (join part51 (join part65 part70)) (join (join part73 part77) (join part82 part85)))) (join (join (join part88 (join part94 part108)) (join (join part111 part114) (join part118 part123))) (join (join part126 (join part130 part136)) (join (join part148 part149) (join part150 part151)))))) j.val (Nat.zero_le _) j.isLt
  change run 0 9 (Fin.ofNat 155 j.val)=true at h
  have eq : Fin.ofNat 155 j.val=j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  rwa [eq] at h

end Levine.BookPair.Joint
