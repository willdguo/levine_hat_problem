import Levine.BookJoint.Data

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 100000000
set_option Elab.async false

private theorem part0 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 0 16 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 0 16 (by kernel_check_true)
private theorem part16 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 16 32 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 16 16 (by kernel_check_true)
private theorem part32 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 32 38 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 32 6 (by kernel_check_true)
private theorem part38 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 38 41 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 38 3 (by kernel_check_true)
private theorem part41 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 41 44 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 41 3 (by kernel_check_true)
private theorem part44 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 44 47 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 44 3 (by kernel_check_true)
private theorem part47 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 47 50 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 47 3 (by kernel_check_true)
private theorem part50 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 50 53 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 50 3 (by kernel_check_true)
private theorem part53 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 53 56 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 53 3 (by kernel_check_true)
private theorem part56 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 56 72 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 56 16 (by kernel_check_true)
private theorem part72 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 72 88 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 72 16 (by kernel_check_true)
private theorem part88 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 88 104 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 88 16 (by kernel_check_true)
private theorem part104 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 104 109 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 104 5 (by kernel_check_true)
private theorem part109 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 109 110 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 109 1 (by kernel_check_true)
private theorem part110 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 110 111 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 110 1 (by kernel_check_true)
private theorem part111 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 111 112 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 111 1 (by kernel_check_true)
private theorem part112 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 112 113 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 112 1 (by kernel_check_true)
private theorem part113 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 113 114 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 113 1 (by kernel_check_true)
private theorem part114 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 114 116 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 114 2 (by kernel_check_true)
private theorem part116 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 116 117 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 116 1 (by kernel_check_true)
private theorem part117 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 117 118 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 117 1 (by kernel_check_true)
private theorem part118 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 118 119 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 118 1 (by kernel_check_true)
private theorem part119 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 119 120 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 119 1 (by kernel_check_true)
private theorem part120 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 120 123 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 120 3 (by kernel_check_true)
private theorem part123 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 123 124 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 123 1 (by kernel_check_true)
private theorem part124 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 124 125 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 124 1 (by kernel_check_true)
private theorem part125 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 125 126 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 125 1 (by kernel_check_true)
private theorem part126 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 126 127 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 126 1 (by kernel_check_true)
private theorem part127 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 127 128 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 127 1 (by kernel_check_true)
private theorem part128 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 128 130 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 128 2 (by kernel_check_true)
private theorem part130 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 130 132 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 130 2 (by kernel_check_true)
private theorem part132 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 132 133 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 132 1 (by kernel_check_true)
private theorem part133 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 133 136 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 133 3 (by kernel_check_true)
private theorem part136 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 136 137 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 136 1 (by kernel_check_true)
private theorem part137 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 137 138 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 137 1 (by kernel_check_true)
private theorem part138 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 138 154 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 138 16 (by kernel_check_true)
private theorem part154 : Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 154 155 := @tile (fun j => run 0 114 (Fin.ofNat 155 j)) 154 1 (by kernel_check_true)

theorem checked0_114 (j : Fin 155) : run 0 114 j=true := by
  have h := (show Holds (fun j => run 0 114 (Fin.ofNat 155 j)) 0 155 from (join (join (join (join (join part0 part16) (join part32 part38)) (join (join part41 part44) (join part47 (join part50 part53)))) (join (join (join part56 part72) (join part88 part104)) (join (join part109 part110) (join part111 (join part112 part113))))) (join (join (join (join part114 part116) (join part117 part118)) (join (join part119 part120) (join part123 (join part124 part125)))) (join (join (join part126 part127) (join part128 (join part130 part132))) (join (join part133 part136) (join part137 (join part138 part154))))))) j.val (Nat.zero_le _) j.isLt
  change run 0 114 (Fin.ofNat 155 j.val)=true at h
  have eq : Fin.ofNat 155 j.val=j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  rwa [eq] at h

end Levine.BookPair.Joint
