import Levine.BookJoint.Data

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 100000000
set_option Elab.async false

private theorem part0 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 0 6 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 0 6 (by kernel_check_true)
private theorem part6 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 6 9 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 6 3 (by kernel_check_true)
private theorem part9 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 9 12 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 9 3 (by kernel_check_true)
private theorem part12 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 12 15 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 12 3 (by kernel_check_true)
private theorem part15 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 15 18 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 15 3 (by kernel_check_true)
private theorem part18 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 18 21 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 18 3 (by kernel_check_true)
private theorem part21 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 21 23 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 21 2 (by kernel_check_true)
private theorem part23 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 23 36 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 23 13 (by kernel_check_true)
private theorem part36 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 36 39 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 36 3 (by kernel_check_true)
private theorem part39 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 39 42 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 39 3 (by kernel_check_true)
private theorem part42 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 42 45 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 42 3 (by kernel_check_true)
private theorem part45 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 45 48 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 45 3 (by kernel_check_true)
private theorem part48 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 48 51 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 48 3 (by kernel_check_true)
private theorem part51 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 51 54 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 51 3 (by kernel_check_true)
private theorem part54 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 54 65 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 54 11 (by kernel_check_true)
private theorem part65 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 65 67 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 65 2 (by kernel_check_true)
private theorem part67 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 67 69 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 67 2 (by kernel_check_true)
private theorem part69 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 69 70 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 69 1 (by kernel_check_true)
private theorem part70 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 70 71 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 70 1 (by kernel_check_true)
private theorem part71 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 71 72 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 71 1 (by kernel_check_true)
private theorem part72 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 72 73 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 72 1 (by kernel_check_true)
private theorem part73 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 73 75 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 73 2 (by kernel_check_true)
private theorem part75 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 75 76 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 75 1 (by kernel_check_true)
private theorem part76 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 76 77 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 76 1 (by kernel_check_true)
private theorem part77 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 77 78 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 77 1 (by kernel_check_true)
private theorem part78 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 78 79 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 78 1 (by kernel_check_true)
private theorem part79 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 79 82 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 79 3 (by kernel_check_true)
private theorem part82 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 82 83 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 82 1 (by kernel_check_true)
private theorem part83 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 83 84 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 83 1 (by kernel_check_true)
private theorem part84 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 84 85 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 84 1 (by kernel_check_true)
private theorem part85 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 85 86 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 85 1 (by kernel_check_true)
private theorem part86 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 86 87 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 86 1 (by kernel_check_true)
private theorem part87 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 87 88 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 87 1 (by kernel_check_true)
private theorem part88 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 88 90 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 88 2 (by kernel_check_true)
private theorem part90 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 90 91 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 90 1 (by kernel_check_true)
private theorem part91 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 91 94 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 91 3 (by kernel_check_true)
private theorem part94 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 94 95 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 94 1 (by kernel_check_true)
private theorem part95 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 95 96 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 95 1 (by kernel_check_true)
private theorem part96 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 96 108 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 96 12 (by kernel_check_true)
private theorem part108 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 108 109 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 108 1 (by kernel_check_true)
private theorem part109 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 109 110 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 109 1 (by kernel_check_true)
private theorem part110 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 110 111 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 110 1 (by kernel_check_true)
private theorem part111 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 111 112 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 111 1 (by kernel_check_true)
private theorem part112 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 112 113 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 112 1 (by kernel_check_true)
private theorem part113 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 113 114 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 113 1 (by kernel_check_true)
private theorem part114 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 114 116 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 114 2 (by kernel_check_true)
private theorem part116 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 116 117 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 116 1 (by kernel_check_true)
private theorem part117 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 117 118 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 117 1 (by kernel_check_true)
private theorem part118 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 118 119 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 118 1 (by kernel_check_true)
private theorem part119 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 119 120 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 119 1 (by kernel_check_true)
private theorem part120 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 120 123 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 120 3 (by kernel_check_true)
private theorem part123 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 123 124 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 123 1 (by kernel_check_true)
private theorem part124 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 124 125 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 124 1 (by kernel_check_true)
private theorem part125 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 125 126 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 125 1 (by kernel_check_true)
private theorem part126 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 126 127 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 126 1 (by kernel_check_true)
private theorem part127 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 127 128 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 127 1 (by kernel_check_true)
private theorem part128 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 128 130 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 128 2 (by kernel_check_true)
private theorem part130 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 130 132 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 130 2 (by kernel_check_true)
private theorem part132 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 132 133 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 132 1 (by kernel_check_true)
private theorem part133 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 133 136 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 133 3 (by kernel_check_true)
private theorem part136 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 136 137 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 136 1 (by kernel_check_true)
private theorem part137 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 137 138 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 137 1 (by kernel_check_true)
private theorem part138 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 138 148 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 138 10 (by kernel_check_true)
private theorem part148 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 148 149 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 148 1 (by kernel_check_true)
private theorem part149 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 149 150 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 149 1 (by kernel_check_true)
private theorem part150 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 150 151 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 150 1 (by kernel_check_true)
private theorem part151 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 151 152 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 151 1 (by kernel_check_true)
private theorem part152 : Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 152 155 := @tile (fun j => run 0 21 (Fin.ofNat 155 j)) 152 3 (by kernel_check_true)

theorem checked0_21 (j : Fin 155) : run 0 21 j=true := by
  have h := (show Holds (fun j => run 0 21 (Fin.ofNat 155 j)) 0 155 from (join (join (join (join (join (join part0 part6) (join part9 part12)) (join (join part15 part18) (join part21 part23))) (join (join (join part36 part39) (join part42 part45)) (join (join part48 part51) (join part54 (join part65 part67))))) (join (join (join (join part69 part70) (join part71 part72)) (join (join part73 part75) (join part76 part77))) (join (join (join part78 part79) (join part82 part83)) (join (join part84 part85) (join part86 (join part87 part88)))))) (join (join (join (join (join part90 part91) (join part94 part95)) (join (join part96 part108) (join part109 part110))) (join (join (join part111 part112) (join part113 part114)) (join (join part116 part117) (join part118 (join part119 part120))))) (join (join (join (join part123 part124) (join part125 part126)) (join (join part127 part128) (join part130 part132))) (join (join (join part133 part136) (join part137 part138)) (join (join part148 part149) (join part150 (join part151 part152)))))))) j.val (Nat.zero_le _) j.isLt
  change run 0 21 (Fin.ofNat 155 j.val)=true at h
  have eq : Fin.ofNat 155 j.val=j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  rwa [eq] at h

end Levine.BookPair.Joint
