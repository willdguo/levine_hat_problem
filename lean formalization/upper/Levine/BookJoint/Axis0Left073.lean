import Levine.BookJoint.Data

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 100000000
set_option Elab.async false

private theorem part0 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 0 16 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 0 16 (by kernel_check_true)
private theorem part16 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 16 32 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 16 16 (by kernel_check_true)
private theorem part32 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 32 38 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 32 6 (by kernel_check_true)
private theorem part38 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 38 41 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 38 3 (by kernel_check_true)
private theorem part41 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 41 44 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 41 3 (by kernel_check_true)
private theorem part44 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 44 47 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 44 3 (by kernel_check_true)
private theorem part47 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 47 50 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 47 3 (by kernel_check_true)
private theorem part50 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 50 53 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 50 3 (by kernel_check_true)
private theorem part53 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 53 56 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 53 3 (by kernel_check_true)
private theorem part56 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 56 65 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 56 9 (by kernel_check_true)
private theorem part65 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 65 67 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 65 2 (by kernel_check_true)
private theorem part67 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 67 69 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 67 2 (by kernel_check_true)
private theorem part69 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 69 70 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 69 1 (by kernel_check_true)
private theorem part70 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 70 71 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 70 1 (by kernel_check_true)
private theorem part71 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 71 72 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 71 1 (by kernel_check_true)
private theorem part72 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 72 73 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 72 1 (by kernel_check_true)
private theorem part73 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 73 75 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 73 2 (by kernel_check_true)
private theorem part75 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 75 76 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 75 1 (by kernel_check_true)
private theorem part76 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 76 77 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 76 1 (by kernel_check_true)
private theorem part77 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 77 78 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 77 1 (by kernel_check_true)
private theorem part78 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 78 79 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 78 1 (by kernel_check_true)
private theorem part79 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 79 82 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 79 3 (by kernel_check_true)
private theorem part82 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 82 83 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 82 1 (by kernel_check_true)
private theorem part83 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 83 84 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 83 1 (by kernel_check_true)
private theorem part84 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 84 85 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 84 1 (by kernel_check_true)
private theorem part85 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 85 86 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 85 1 (by kernel_check_true)
private theorem part86 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 86 87 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 86 1 (by kernel_check_true)
private theorem part87 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 87 88 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 87 1 (by kernel_check_true)
private theorem part88 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 88 90 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 88 2 (by kernel_check_true)
private theorem part90 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 90 91 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 90 1 (by kernel_check_true)
private theorem part91 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 91 94 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 91 3 (by kernel_check_true)
private theorem part94 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 94 95 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 94 1 (by kernel_check_true)
private theorem part95 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 95 96 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 95 1 (by kernel_check_true)
private theorem part96 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 96 108 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 96 12 (by kernel_check_true)
private theorem part108 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 108 109 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 108 1 (by kernel_check_true)
private theorem part109 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 109 110 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 109 1 (by kernel_check_true)
private theorem part110 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 110 111 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 110 1 (by kernel_check_true)
private theorem part111 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 111 112 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 111 1 (by kernel_check_true)
private theorem part112 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 112 113 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 112 1 (by kernel_check_true)
private theorem part113 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 113 114 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 113 1 (by kernel_check_true)
private theorem part114 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 114 116 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 114 2 (by kernel_check_true)
private theorem part116 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 116 117 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 116 1 (by kernel_check_true)
private theorem part117 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 117 118 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 117 1 (by kernel_check_true)
private theorem part118 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 118 119 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 118 1 (by kernel_check_true)
private theorem part119 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 119 120 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 119 1 (by kernel_check_true)
private theorem part120 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 120 123 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 120 3 (by kernel_check_true)
private theorem part123 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 123 124 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 123 1 (by kernel_check_true)
private theorem part124 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 124 125 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 124 1 (by kernel_check_true)
private theorem part125 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 125 126 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 125 1 (by kernel_check_true)
private theorem part126 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 126 127 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 126 1 (by kernel_check_true)
private theorem part127 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 127 128 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 127 1 (by kernel_check_true)
private theorem part128 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 128 130 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 128 2 (by kernel_check_true)
private theorem part130 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 130 132 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 130 2 (by kernel_check_true)
private theorem part132 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 132 133 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 132 1 (by kernel_check_true)
private theorem part133 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 133 136 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 133 3 (by kernel_check_true)
private theorem part136 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 136 137 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 136 1 (by kernel_check_true)
private theorem part137 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 137 138 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 137 1 (by kernel_check_true)
private theorem part138 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 138 154 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 138 16 (by kernel_check_true)
private theorem part154 : Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 154 155 := @tile (fun j => run 0 73 (Fin.ofNat 155 j)) 154 1 (by kernel_check_true)

theorem checked0_73 (j : Fin 155) : run 0 73 j=true := by
  have h := (show Holds (fun j => run 0 73 (Fin.ofNat 155 j)) 0 155 from (join (join (join (join (join part0 (join part16 part32)) (join (join part38 part41) (join part44 part47))) (join (join part50 (join part53 part56)) (join (join part65 part67) (join part69 part70)))) (join (join (join part71 (join part72 part73)) (join (join part75 part76) (join part77 part78))) (join (join (join part79 part82) (join part83 part84)) (join (join part85 part86) (join part87 part88))))) (join (join (join (join part90 (join part91 part94)) (join (join part95 part96) (join part108 part109))) (join (join (join part110 part111) (join part112 part113)) (join (join part114 part116) (join part117 part118)))) (join (join (join part119 (join part120 part123)) (join (join part124 part125) (join part126 part127))) (join (join (join part128 part130) (join part132 part133)) (join (join part136 part137) (join part138 part154))))))) j.val (Nat.zero_le _) j.isLt
  change run 0 73 (Fin.ofNat 155 j.val)=true at h
  have eq : Fin.ofNat 155 j.val=j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  rwa [eq] at h

end Levine.BookPair.Joint
