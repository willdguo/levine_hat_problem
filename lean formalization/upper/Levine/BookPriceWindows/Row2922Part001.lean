import Levine.BookPairClassNumbers.Part056
import Levine.BookPairPriceData.Part056
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false


private theorem join_windows {n : Nat} {a : Fin 3} {b : Int} {L : PriceSearch.PriceLedger}
    {step j : Nat}
    (x : Projected.window n a b L step (2*j) = true)
    (y : Projected.window n a b L step (2*j+1) = true) :
    Projected.window n a b L (2*step) j = true := by
  simp only [Projected.window, List.all_eq_true, List.mem_range] at x y ⊢
  intro i hi
  by_cases h : i < step
  · rw [show 2*step*j = step*(2*j) by rw [Nat.mul_comm 2 step, Nat.mul_assoc]]
    exact x i h
  · rw [show 2*step*j+i = step*(2*j+1)+(i-step) by
          rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm step 2]
          omega]
    exact y (i-step) (by omega)


private theorem batch2922Part001_initial : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 0 = true := rfl
private theorem batch2922Part001_window0_piece168 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 168=true := by kernel_check_true
private theorem batch2922Part001_window0_piece169 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 169=true := by kernel_check_true
private theorem batch2922Part001_window0_piece170 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 170=true := by kernel_check_true
private theorem batch2922Part001_window0_piece171 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 171=true := by kernel_check_true
private theorem batch2922Part001_window0 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 = true :=
  (join_windows (step := 48) (j := 42) (join_windows (step := 24) (j := 84) batch2922Part001_window0_piece168 batch2922Part001_window0_piece169) (join_windows (step := 24) (j := 85) batch2922Part001_window0_piece170 batch2922Part001_window0_piece171))
private theorem batch2922Part001_through0 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 1 = true := Projected.grow batch2922Part001_initial batch2922Part001_window0
private theorem batch2922Part001_window1_piece172 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 172=true := by kernel_check_true
private theorem batch2922Part001_window1_piece173 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 173=true := by kernel_check_true
private theorem batch2922Part001_window1_piece174 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 174=true := by kernel_check_true
private theorem batch2922Part001_window1_piece175 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 175=true := by kernel_check_true
private theorem batch2922Part001_window1 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 43 = true :=
  (join_windows (step := 48) (j := 43) (join_windows (step := 24) (j := 86) batch2922Part001_window1_piece172 batch2922Part001_window1_piece173) (join_windows (step := 24) (j := 87) batch2922Part001_window1_piece174 batch2922Part001_window1_piece175))
private theorem batch2922Part001_through1 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 2 = true := Projected.grow batch2922Part001_through0 batch2922Part001_window1
private theorem batch2922Part001_window2_piece176 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 176=true := by kernel_check_true
private theorem batch2922Part001_window2_piece177 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 177=true := by kernel_check_true
private theorem batch2922Part001_window2_piece178 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 178=true := by kernel_check_true
private theorem batch2922Part001_window2_piece179 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 179=true := by kernel_check_true
private theorem batch2922Part001_window2 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 44 = true :=
  (join_windows (step := 48) (j := 44) (join_windows (step := 24) (j := 88) batch2922Part001_window2_piece176 batch2922Part001_window2_piece177) (join_windows (step := 24) (j := 89) batch2922Part001_window2_piece178 batch2922Part001_window2_piece179))
private theorem batch2922Part001_through2 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 3 = true := Projected.grow batch2922Part001_through1 batch2922Part001_window2
private theorem batch2922Part001_window3_piece180 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 180=true := by kernel_check_true
private theorem batch2922Part001_window3_piece181 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 181=true := by kernel_check_true
private theorem batch2922Part001_window3_piece182 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 182=true := by kernel_check_true
private theorem batch2922Part001_window3_piece183 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 183=true := by kernel_check_true
private theorem batch2922Part001_window3 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 45 = true :=
  (join_windows (step := 48) (j := 45) (join_windows (step := 24) (j := 90) batch2922Part001_window3_piece180 batch2922Part001_window3_piece181) (join_windows (step := 24) (j := 91) batch2922Part001_window3_piece182 batch2922Part001_window3_piece183))
private theorem batch2922Part001_through3 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 4 = true := Projected.grow batch2922Part001_through2 batch2922Part001_window3
private theorem batch2922Part001_window4_piece184 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 184=true := by kernel_check_true
private theorem batch2922Part001_window4_piece185 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 185=true := by kernel_check_true
private theorem batch2922Part001_window4_piece186 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 186=true := by kernel_check_true
private theorem batch2922Part001_window4_piece187 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 187=true := by kernel_check_true
private theorem batch2922Part001_window4 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 46 = true :=
  (join_windows (step := 48) (j := 46) (join_windows (step := 24) (j := 92) batch2922Part001_window4_piece184 batch2922Part001_window4_piece185) (join_windows (step := 24) (j := 93) batch2922Part001_window4_piece186 batch2922Part001_window4_piece187))
private theorem batch2922Part001_through4 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 5 = true := Projected.grow batch2922Part001_through3 batch2922Part001_window4
private theorem batch2922Part001_window5_piece188 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 188=true := by kernel_check_true
private theorem batch2922Part001_window5_piece189 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 189=true := by kernel_check_true
private theorem batch2922Part001_window5_piece190 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 190=true := by kernel_check_true
private theorem batch2922Part001_window5_piece191 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 191=true := by kernel_check_true
private theorem batch2922Part001_window5 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 47 = true :=
  (join_windows (step := 48) (j := 47) (join_windows (step := 24) (j := 94) batch2922Part001_window5_piece188 batch2922Part001_window5_piece189) (join_windows (step := 24) (j := 95) batch2922Part001_window5_piece190 batch2922Part001_window5_piece191))
private theorem batch2922Part001_through5 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 6 = true := Projected.grow batch2922Part001_through4 batch2922Part001_window5
private theorem batch2922Part001_window6_piece192 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 192=true := by kernel_check_true
private theorem batch2922Part001_window6_piece193 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 193=true := by kernel_check_true
private theorem batch2922Part001_window6_piece194 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 194=true := by kernel_check_true
private theorem batch2922Part001_window6_piece195 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 195=true := by kernel_check_true
private theorem batch2922Part001_window6 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 48 = true :=
  (join_windows (step := 48) (j := 48) (join_windows (step := 24) (j := 96) batch2922Part001_window6_piece192 batch2922Part001_window6_piece193) (join_windows (step := 24) (j := 97) batch2922Part001_window6_piece194 batch2922Part001_window6_piece195))
private theorem batch2922Part001_through6 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 7 = true := Projected.grow batch2922Part001_through5 batch2922Part001_window6
private theorem batch2922Part001_window7_piece196 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 196=true := by kernel_check_true
private theorem batch2922Part001_window7_piece197 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 197=true := by kernel_check_true
private theorem batch2922Part001_window7_piece198 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 198=true := by kernel_check_true
private theorem batch2922Part001_window7_piece199 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 199=true := by kernel_check_true
private theorem batch2922Part001_window7 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 49 = true :=
  (join_windows (step := 48) (j := 49) (join_windows (step := 24) (j := 98) batch2922Part001_window7_piece196 batch2922Part001_window7_piece197) (join_windows (step := 24) (j := 99) batch2922Part001_window7_piece198 batch2922Part001_window7_piece199))
private theorem batch2922Part001_through7 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 8 = true := Projected.grow batch2922Part001_through6 batch2922Part001_window7
private theorem batch2922Part001_window8_piece200 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 200=true := by kernel_check_true
private theorem batch2922Part001_window8_piece201 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 201=true := by kernel_check_true
private theorem batch2922Part001_window8_piece202 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 202=true := by kernel_check_true
private theorem batch2922Part001_window8_piece203 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 203=true := by kernel_check_true
private theorem batch2922Part001_window8 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 50 = true :=
  (join_windows (step := 48) (j := 50) (join_windows (step := 24) (j := 100) batch2922Part001_window8_piece200 batch2922Part001_window8_piece201) (join_windows (step := 24) (j := 101) batch2922Part001_window8_piece202 batch2922Part001_window8_piece203))
private theorem batch2922Part001_through8 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 9 = true := Projected.grow batch2922Part001_through7 batch2922Part001_window8
private theorem batch2922Part001_window9_piece204 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 204=true := by kernel_check_true
private theorem batch2922Part001_window9_piece205 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 205=true := by kernel_check_true
private theorem batch2922Part001_window9_piece206 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 206=true := by kernel_check_true
private theorem batch2922Part001_window9_piece207 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 207=true := by kernel_check_true
private theorem batch2922Part001_window9 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 51 = true :=
  (join_windows (step := 48) (j := 51) (join_windows (step := 24) (j := 102) batch2922Part001_window9_piece204 batch2922Part001_window9_piece205) (join_windows (step := 24) (j := 103) batch2922Part001_window9_piece206 batch2922Part001_window9_piece207))
private theorem batch2922Part001_through9 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 10 = true := Projected.grow batch2922Part001_through8 batch2922Part001_window9
private theorem batch2922Part001_window10_piece208 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 208=true := by kernel_check_true
private theorem batch2922Part001_window10_piece209 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 209=true := by kernel_check_true
private theorem batch2922Part001_window10_piece210 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 210=true := by kernel_check_true
private theorem batch2922Part001_window10_piece211 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 211=true := by kernel_check_true
private theorem batch2922Part001_window10 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 52 = true :=
  (join_windows (step := 48) (j := 52) (join_windows (step := 24) (j := 104) batch2922Part001_window10_piece208 batch2922Part001_window10_piece209) (join_windows (step := 24) (j := 105) batch2922Part001_window10_piece210 batch2922Part001_window10_piece211))
private theorem batch2922Part001_through10 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 11 = true := Projected.grow batch2922Part001_through9 batch2922Part001_window10
private theorem batch2922Part001_window11_piece212 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 212=true := by kernel_check_true
private theorem batch2922Part001_window11_piece213 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 213=true := by kernel_check_true
private theorem batch2922Part001_window11_piece214 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 214=true := by kernel_check_true
private theorem batch2922Part001_window11_piece215 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 215=true := by kernel_check_true
private theorem batch2922Part001_window11 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 53 = true :=
  (join_windows (step := 48) (j := 53) (join_windows (step := 24) (j := 106) batch2922Part001_window11_piece212 batch2922Part001_window11_piece213) (join_windows (step := 24) (j := 107) batch2922Part001_window11_piece214 batch2922Part001_window11_piece215))
private theorem batch2922Part001_through11 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 12 = true := Projected.grow batch2922Part001_through10 batch2922Part001_window11
private theorem batch2922Part001_window12_piece216 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 216=true := by kernel_check_true
private theorem batch2922Part001_window12_piece217 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 217=true := by kernel_check_true
private theorem batch2922Part001_window12_piece218 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 218=true := by kernel_check_true
private theorem batch2922Part001_window12_piece219 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 219=true := by kernel_check_true
private theorem batch2922Part001_window12 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 54 = true :=
  (join_windows (step := 48) (j := 54) (join_windows (step := 24) (j := 108) batch2922Part001_window12_piece216 batch2922Part001_window12_piece217) (join_windows (step := 24) (j := 109) batch2922Part001_window12_piece218 batch2922Part001_window12_piece219))
private theorem batch2922Part001_through12 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 13 = true := Projected.grow batch2922Part001_through11 batch2922Part001_window12
private theorem batch2922Part001_window13_piece220 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 220=true := by kernel_check_true
private theorem batch2922Part001_window13_piece221 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 221=true := by kernel_check_true
private theorem batch2922Part001_window13_piece222 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 222=true := by kernel_check_true
private theorem batch2922Part001_window13_piece223 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 223=true := by kernel_check_true
private theorem batch2922Part001_window13 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 55 = true :=
  (join_windows (step := 48) (j := 55) (join_windows (step := 24) (j := 110) batch2922Part001_window13_piece220 batch2922Part001_window13_piece221) (join_windows (step := 24) (j := 111) batch2922Part001_window13_piece222 batch2922Part001_window13_piece223))
private theorem batch2922Part001_through13 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 14 = true := Projected.grow batch2922Part001_through12 batch2922Part001_window13
private theorem batch2922Part001_window14_piece224 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 224=true := by kernel_check_true
private theorem batch2922Part001_window14_piece225 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 225=true := by kernel_check_true
private theorem batch2922Part001_window14_piece226 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 226=true := by kernel_check_true
private theorem batch2922Part001_window14_piece227 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 227=true := by kernel_check_true
private theorem batch2922Part001_window14 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 56 = true :=
  (join_windows (step := 48) (j := 56) (join_windows (step := 24) (j := 112) batch2922Part001_window14_piece224 batch2922Part001_window14_piece225) (join_windows (step := 24) (j := 113) batch2922Part001_window14_piece226 batch2922Part001_window14_piece227))
private theorem batch2922Part001_through14 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 15 = true := Projected.grow batch2922Part001_through13 batch2922Part001_window14
private theorem batch2922Part001_window15_piece228 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 228=true := by kernel_check_true
private theorem batch2922Part001_window15_piece229 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 229=true := by kernel_check_true
private theorem batch2922Part001_window15_piece230 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 230=true := by kernel_check_true
private theorem batch2922Part001_window15_piece231 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 231=true := by kernel_check_true
private theorem batch2922Part001_window15 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 57 = true :=
  (join_windows (step := 48) (j := 57) (join_windows (step := 24) (j := 114) batch2922Part001_window15_piece228 batch2922Part001_window15_piece229) (join_windows (step := 24) (j := 115) batch2922Part001_window15_piece230 batch2922Part001_window15_piece231))
private theorem batch2922Part001_through15 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 16 = true := Projected.grow batch2922Part001_through14 batch2922Part001_window15
private theorem batch2922Part001_window16_piece232 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 232=true := by kernel_check_true
private theorem batch2922Part001_window16_piece233 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 233=true := by kernel_check_true
private theorem batch2922Part001_window16_piece234 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 234=true := by kernel_check_true
private theorem batch2922Part001_window16_piece235 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 235=true := by kernel_check_true
private theorem batch2922Part001_window16 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 58 = true :=
  (join_windows (step := 48) (j := 58) (join_windows (step := 24) (j := 116) batch2922Part001_window16_piece232 batch2922Part001_window16_piece233) (join_windows (step := 24) (j := 117) batch2922Part001_window16_piece234 batch2922Part001_window16_piece235))
private theorem batch2922Part001_through16 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 17 = true := Projected.grow batch2922Part001_through15 batch2922Part001_window16
private theorem batch2922Part001_window17_piece236 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 236=true := by kernel_check_true
private theorem batch2922Part001_window17_piece237 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 237=true := by kernel_check_true
private theorem batch2922Part001_window17_piece238 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 238=true := by kernel_check_true
private theorem batch2922Part001_window17_piece239 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 239=true := by kernel_check_true
private theorem batch2922Part001_window17 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 59 = true :=
  (join_windows (step := 48) (j := 59) (join_windows (step := 24) (j := 118) batch2922Part001_window17_piece236 batch2922Part001_window17_piece237) (join_windows (step := 24) (j := 119) batch2922Part001_window17_piece238 batch2922Part001_window17_piece239))
private theorem batch2922Part001_through17 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 18 = true := Projected.grow batch2922Part001_through16 batch2922Part001_window17
private theorem batch2922Part001_window18_piece240 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 240=true := by kernel_check_true
private theorem batch2922Part001_window18_piece241 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 241=true := by kernel_check_true
private theorem batch2922Part001_window18_piece242 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 242=true := by kernel_check_true
private theorem batch2922Part001_window18_piece243 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 243=true := by kernel_check_true
private theorem batch2922Part001_window18 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 60 = true :=
  (join_windows (step := 48) (j := 60) (join_windows (step := 24) (j := 120) batch2922Part001_window18_piece240 batch2922Part001_window18_piece241) (join_windows (step := 24) (j := 121) batch2922Part001_window18_piece242 batch2922Part001_window18_piece243))
private theorem batch2922Part001_through18 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 19 = true := Projected.grow batch2922Part001_through17 batch2922Part001_window18
private theorem batch2922Part001_window19_piece244 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 244=true := by kernel_check_true
private theorem batch2922Part001_window19_piece245 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 245=true := by kernel_check_true
private theorem batch2922Part001_window19_piece246 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 246=true := by kernel_check_true
private theorem batch2922Part001_window19_piece247 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 247=true := by kernel_check_true
private theorem batch2922Part001_window19 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 61 = true :=
  (join_windows (step := 48) (j := 61) (join_windows (step := 24) (j := 122) batch2922Part001_window19_piece244 batch2922Part001_window19_piece245) (join_windows (step := 24) (j := 123) batch2922Part001_window19_piece246 batch2922Part001_window19_piece247))
private theorem batch2922Part001_through19 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 20 = true := Projected.grow batch2922Part001_through18 batch2922Part001_window19
private theorem batch2922Part001_window20_piece248 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 248=true := by kernel_check_true
private theorem batch2922Part001_window20_piece249 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 249=true := by kernel_check_true
private theorem batch2922Part001_window20_piece250 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 250=true := by kernel_check_true
private theorem batch2922Part001_window20_piece251 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 251=true := by kernel_check_true
private theorem batch2922Part001_window20 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 62 = true :=
  (join_windows (step := 48) (j := 62) (join_windows (step := 24) (j := 124) batch2922Part001_window20_piece248 batch2922Part001_window20_piece249) (join_windows (step := 24) (j := 125) batch2922Part001_window20_piece250 batch2922Part001_window20_piece251))
private theorem batch2922Part001_through20 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 21 = true := Projected.grow batch2922Part001_through19 batch2922Part001_window20
private theorem batch2922Part001_window21_piece252 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 252=true := by kernel_check_true
private theorem batch2922Part001_window21_piece253 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 253=true := by kernel_check_true
private theorem batch2922Part001_window21_piece254 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 254=true := by kernel_check_true
private theorem batch2922Part001_window21_piece255 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 255=true := by kernel_check_true
private theorem batch2922Part001_window21 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 63 = true :=
  (join_windows (step := 48) (j := 63) (join_windows (step := 24) (j := 126) batch2922Part001_window21_piece252 batch2922Part001_window21_piece253) (join_windows (step := 24) (j := 127) batch2922Part001_window21_piece254 batch2922Part001_window21_piece255))
private theorem batch2922Part001_through21 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 22 = true := Projected.grow batch2922Part001_through20 batch2922Part001_window21
private theorem batch2922Part001_window22_piece256 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 256=true := by kernel_check_true
private theorem batch2922Part001_window22_piece257 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 257=true := by kernel_check_true
private theorem batch2922Part001_window22_piece258 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 258=true := by kernel_check_true
private theorem batch2922Part001_window22_piece259 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 259=true := by kernel_check_true
private theorem batch2922Part001_window22 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 64 = true :=
  (join_windows (step := 48) (j := 64) (join_windows (step := 24) (j := 128) batch2922Part001_window22_piece256 batch2922Part001_window22_piece257) (join_windows (step := 24) (j := 129) batch2922Part001_window22_piece258 batch2922Part001_window22_piece259))
private theorem batch2922Part001_through22 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 23 = true := Projected.grow batch2922Part001_through21 batch2922Part001_window22
private theorem batch2922Part001_window23_piece260 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 260=true := by kernel_check_true
private theorem batch2922Part001_window23_piece261 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 261=true := by kernel_check_true
private theorem batch2922Part001_window23_piece262 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 262=true := by kernel_check_true
private theorem batch2922Part001_window23_piece263 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 263=true := by kernel_check_true
private theorem batch2922Part001_window23 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 65 = true :=
  (join_windows (step := 48) (j := 65) (join_windows (step := 24) (j := 130) batch2922Part001_window23_piece260 batch2922Part001_window23_piece261) (join_windows (step := 24) (j := 131) batch2922Part001_window23_piece262 batch2922Part001_window23_piece263))
private theorem batch2922Part001_through23 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 24 = true := Projected.grow batch2922Part001_through22 batch2922Part001_window23
private theorem batch2922Part001_window24_piece264 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 264=true := by kernel_check_true
private theorem batch2922Part001_window24_piece265 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 265=true := by kernel_check_true
private theorem batch2922Part001_window24_piece266 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 266=true := by kernel_check_true
private theorem batch2922Part001_window24_piece267 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 267=true := by kernel_check_true
private theorem batch2922Part001_window24 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 66 = true :=
  (join_windows (step := 48) (j := 66) (join_windows (step := 24) (j := 132) batch2922Part001_window24_piece264 batch2922Part001_window24_piece265) (join_windows (step := 24) (j := 133) batch2922Part001_window24_piece266 batch2922Part001_window24_piece267))
private theorem batch2922Part001_through24 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 25 = true := Projected.grow batch2922Part001_through23 batch2922Part001_window24
private theorem batch2922Part001_window25_piece268 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 268=true := by kernel_check_true
private theorem batch2922Part001_window25_piece269 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 269=true := by kernel_check_true
private theorem batch2922Part001_window25_piece270 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 270=true := by kernel_check_true
private theorem batch2922Part001_window25_piece271 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 271=true := by kernel_check_true
private theorem batch2922Part001_window25 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 67 = true :=
  (join_windows (step := 48) (j := 67) (join_windows (step := 24) (j := 134) batch2922Part001_window25_piece268 batch2922Part001_window25_piece269) (join_windows (step := 24) (j := 135) batch2922Part001_window25_piece270 batch2922Part001_window25_piece271))
private theorem batch2922Part001_through25 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 26 = true := Projected.grow batch2922Part001_through24 batch2922Part001_window25
private theorem batch2922Part001_window26_piece272 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 272=true := by kernel_check_true
private theorem batch2922Part001_window26_piece273 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 273=true := by kernel_check_true
private theorem batch2922Part001_window26_piece274 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 274=true := by kernel_check_true
private theorem batch2922Part001_window26_piece275 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 275=true := by kernel_check_true
private theorem batch2922Part001_window26 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 68 = true :=
  (join_windows (step := 48) (j := 68) (join_windows (step := 24) (j := 136) batch2922Part001_window26_piece272 batch2922Part001_window26_piece273) (join_windows (step := 24) (j := 137) batch2922Part001_window26_piece274 batch2922Part001_window26_piece275))
private theorem batch2922Part001_through26 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 27 = true := Projected.grow batch2922Part001_through25 batch2922Part001_window26
private theorem batch2922Part001_window27_piece276 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 276=true := by kernel_check_true
private theorem batch2922Part001_window27_piece277 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 277=true := by kernel_check_true
private theorem batch2922Part001_window27_piece278 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 278=true := by kernel_check_true
private theorem batch2922Part001_window27_piece279 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 279=true := by kernel_check_true
private theorem batch2922Part001_window27 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 69 = true :=
  (join_windows (step := 48) (j := 69) (join_windows (step := 24) (j := 138) batch2922Part001_window27_piece276 batch2922Part001_window27_piece277) (join_windows (step := 24) (j := 139) batch2922Part001_window27_piece278 batch2922Part001_window27_piece279))
private theorem batch2922Part001_through27 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 28 = true := Projected.grow batch2922Part001_through26 batch2922Part001_window27
private theorem batch2922Part001_window28_piece280 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 280=true := by kernel_check_true
private theorem batch2922Part001_window28_piece281 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 281=true := by kernel_check_true
private theorem batch2922Part001_window28_piece282 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 282=true := by kernel_check_true
private theorem batch2922Part001_window28_piece283 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 283=true := by kernel_check_true
private theorem batch2922Part001_window28 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 70 = true :=
  (join_windows (step := 48) (j := 70) (join_windows (step := 24) (j := 140) batch2922Part001_window28_piece280 batch2922Part001_window28_piece281) (join_windows (step := 24) (j := 141) batch2922Part001_window28_piece282 batch2922Part001_window28_piece283))
private theorem batch2922Part001_through28 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 29 = true := Projected.grow batch2922Part001_through27 batch2922Part001_window28
private theorem batch2922Part001_window29_piece284 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 284=true := by kernel_check_true
private theorem batch2922Part001_window29_piece285 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 285=true := by kernel_check_true
private theorem batch2922Part001_window29_piece286 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 286=true := by kernel_check_true
private theorem batch2922Part001_window29_piece287 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 287=true := by kernel_check_true
private theorem batch2922Part001_window29 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 71 = true :=
  (join_windows (step := 48) (j := 71) (join_windows (step := 24) (j := 142) batch2922Part001_window29_piece284 batch2922Part001_window29_piece285) (join_windows (step := 24) (j := 143) batch2922Part001_window29_piece286 batch2922Part001_window29_piece287))
private theorem batch2922Part001_through29 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 30 = true := Projected.grow batch2922Part001_through28 batch2922Part001_window29
private theorem batch2922Part001_window30_piece288 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 288=true := by kernel_check_true
private theorem batch2922Part001_window30_piece289 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 289=true := by kernel_check_true
private theorem batch2922Part001_window30_piece290 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 290=true := by kernel_check_true
private theorem batch2922Part001_window30_piece291 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 291=true := by kernel_check_true
private theorem batch2922Part001_window30 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 72 = true :=
  (join_windows (step := 48) (j := 72) (join_windows (step := 24) (j := 144) batch2922Part001_window30_piece288 batch2922Part001_window30_piece289) (join_windows (step := 24) (j := 145) batch2922Part001_window30_piece290 batch2922Part001_window30_piece291))
private theorem batch2922Part001_through30 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 31 = true := Projected.grow batch2922Part001_through29 batch2922Part001_window30
private theorem batch2922Part001_window31_piece292 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 292=true := by kernel_check_true
private theorem batch2922Part001_window31_piece293 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 293=true := by kernel_check_true
private theorem batch2922Part001_window31_piece294 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 294=true := by kernel_check_true
private theorem batch2922Part001_window31_piece295 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 295=true := by kernel_check_true
private theorem batch2922Part001_window31 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 73 = true :=
  (join_windows (step := 48) (j := 73) (join_windows (step := 24) (j := 146) batch2922Part001_window31_piece292 batch2922Part001_window31_piece293) (join_windows (step := 24) (j := 147) batch2922Part001_window31_piece294 batch2922Part001_window31_piece295))
private theorem batch2922Part001_through31 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 32 = true := Projected.grow batch2922Part001_through30 batch2922Part001_window31
private theorem batch2922Part001_window32_piece296 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 296=true := by kernel_check_true
private theorem batch2922Part001_window32_piece297 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 297=true := by kernel_check_true
private theorem batch2922Part001_window32_piece298 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 298=true := by kernel_check_true
private theorem batch2922Part001_window32_piece299 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 299=true := by kernel_check_true
private theorem batch2922Part001_window32 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 74 = true :=
  (join_windows (step := 48) (j := 74) (join_windows (step := 24) (j := 148) batch2922Part001_window32_piece296 batch2922Part001_window32_piece297) (join_windows (step := 24) (j := 149) batch2922Part001_window32_piece298 batch2922Part001_window32_piece299))
private theorem batch2922Part001_through32 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 33 = true := Projected.grow batch2922Part001_through31 batch2922Part001_window32
private theorem batch2922Part001_window33_piece300 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 300=true := by kernel_check_true
private theorem batch2922Part001_window33_piece301 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 301=true := by kernel_check_true
private theorem batch2922Part001_window33_piece302 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 302=true := by kernel_check_true
private theorem batch2922Part001_window33_piece303 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 303=true := by kernel_check_true
private theorem batch2922Part001_window33 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 75 = true :=
  (join_windows (step := 48) (j := 75) (join_windows (step := 24) (j := 150) batch2922Part001_window33_piece300 batch2922Part001_window33_piece301) (join_windows (step := 24) (j := 151) batch2922Part001_window33_piece302 batch2922Part001_window33_piece303))
private theorem batch2922Part001_through33 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 34 = true := Projected.grow batch2922Part001_through32 batch2922Part001_window33
private theorem batch2922Part001_window34_piece304 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 304=true := by kernel_check_true
private theorem batch2922Part001_window34_piece305 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 305=true := by kernel_check_true
private theorem batch2922Part001_window34_piece306 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 306=true := by kernel_check_true
private theorem batch2922Part001_window34_piece307 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 307=true := by kernel_check_true
private theorem batch2922Part001_window34 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 76 = true :=
  (join_windows (step := 48) (j := 76) (join_windows (step := 24) (j := 152) batch2922Part001_window34_piece304 batch2922Part001_window34_piece305) (join_windows (step := 24) (j := 153) batch2922Part001_window34_piece306 batch2922Part001_window34_piece307))
private theorem batch2922Part001_through34 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 35 = true := Projected.grow batch2922Part001_through33 batch2922Part001_window34
private theorem batch2922Part001_window35_piece308 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 308=true := by kernel_check_true
private theorem batch2922Part001_window35_piece309 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 309=true := by kernel_check_true
private theorem batch2922Part001_window35_piece310 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 310=true := by kernel_check_true
private theorem batch2922Part001_window35_piece311 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 311=true := by kernel_check_true
private theorem batch2922Part001_window35 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 77 = true :=
  (join_windows (step := 48) (j := 77) (join_windows (step := 24) (j := 154) batch2922Part001_window35_piece308 batch2922Part001_window35_piece309) (join_windows (step := 24) (j := 155) batch2922Part001_window35_piece310 batch2922Part001_window35_piece311))
private theorem batch2922Part001_through35 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 36 = true := Projected.grow batch2922Part001_through34 batch2922Part001_window35
private theorem batch2922Part001_window36_piece312 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 312=true := by kernel_check_true
private theorem batch2922Part001_window36_piece313 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 313=true := by kernel_check_true
private theorem batch2922Part001_window36_piece314 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 314=true := by kernel_check_true
private theorem batch2922Part001_window36_piece315 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 315=true := by kernel_check_true
private theorem batch2922Part001_window36 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 78 = true :=
  (join_windows (step := 48) (j := 78) (join_windows (step := 24) (j := 156) batch2922Part001_window36_piece312 batch2922Part001_window36_piece313) (join_windows (step := 24) (j := 157) batch2922Part001_window36_piece314 batch2922Part001_window36_piece315))
private theorem batch2922Part001_through36 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 37 = true := Projected.grow batch2922Part001_through35 batch2922Part001_window36
private theorem batch2922Part001_window37_piece316 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 316=true := by kernel_check_true
private theorem batch2922Part001_window37_piece317 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 317=true := by kernel_check_true
private theorem batch2922Part001_window37_piece318 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 318=true := by kernel_check_true
private theorem batch2922Part001_window37_piece319 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 319=true := by kernel_check_true
private theorem batch2922Part001_window37 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 79 = true :=
  (join_windows (step := 48) (j := 79) (join_windows (step := 24) (j := 158) batch2922Part001_window37_piece316 batch2922Part001_window37_piece317) (join_windows (step := 24) (j := 159) batch2922Part001_window37_piece318 batch2922Part001_window37_piece319))
private theorem batch2922Part001_through37 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 38 = true := Projected.grow batch2922Part001_through36 batch2922Part001_window37
private theorem batch2922Part001_window38_piece320 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 320=true := by kernel_check_true
private theorem batch2922Part001_window38_piece321 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 321=true := by kernel_check_true
private theorem batch2922Part001_window38_piece322 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 322=true := by kernel_check_true
private theorem batch2922Part001_window38_piece323 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 323=true := by kernel_check_true
private theorem batch2922Part001_window38 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 80 = true :=
  (join_windows (step := 48) (j := 80) (join_windows (step := 24) (j := 160) batch2922Part001_window38_piece320 batch2922Part001_window38_piece321) (join_windows (step := 24) (j := 161) batch2922Part001_window38_piece322 batch2922Part001_window38_piece323))
private theorem batch2922Part001_through38 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 39 = true := Projected.grow batch2922Part001_through37 batch2922Part001_window38
private theorem batch2922Part001_window39_piece324 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 324=true := by kernel_check_true
private theorem batch2922Part001_window39_piece325 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 325=true := by kernel_check_true
private theorem batch2922Part001_window39_piece326 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 326=true := by kernel_check_true
private theorem batch2922Part001_window39_piece327 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 327=true := by kernel_check_true
private theorem batch2922Part001_window39 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 81 = true :=
  (join_windows (step := 48) (j := 81) (join_windows (step := 24) (j := 162) batch2922Part001_window39_piece324 batch2922Part001_window39_piece325) (join_windows (step := 24) (j := 163) batch2922Part001_window39_piece326 batch2922Part001_window39_piece327))
private theorem batch2922Part001_through39 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 40 = true := Projected.grow batch2922Part001_through38 batch2922Part001_window39
private theorem batch2922Part001_window40_piece328 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 328=true := by kernel_check_true
private theorem batch2922Part001_window40_piece329 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 329=true := by kernel_check_true
private theorem batch2922Part001_window40_piece330 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 330=true := by kernel_check_true
private theorem batch2922Part001_window40_piece331 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 331=true := by kernel_check_true
private theorem batch2922Part001_window40 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 82 = true :=
  (join_windows (step := 48) (j := 82) (join_windows (step := 24) (j := 164) batch2922Part001_window40_piece328 batch2922Part001_window40_piece329) (join_windows (step := 24) (j := 165) batch2922Part001_window40_piece330 batch2922Part001_window40_piece331))
private theorem batch2922Part001_through40 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 41 = true := Projected.grow batch2922Part001_through39 batch2922Part001_window40
private theorem batch2922Part001_window41_piece332 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 332=true := by kernel_check_true
private theorem batch2922Part001_window41_piece333 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 333=true := by kernel_check_true
private theorem batch2922Part001_window41_piece334 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 334=true := by kernel_check_true
private theorem batch2922Part001_window41_piece335 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 335=true := by kernel_check_true
private theorem batch2922Part001_window41 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 83 = true :=
  (join_windows (step := 48) (j := 83) (join_windows (step := 24) (j := 166) batch2922Part001_window41_piece332 batch2922Part001_window41_piece333) (join_windows (step := 24) (j := 167) batch2922Part001_window41_piece334 batch2922Part001_window41_piece335))
private theorem batch2922Part001_through41 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 42 = true := Projected.grow batch2922Part001_through40 batch2922Part001_window41
theorem batch2922Part001 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 42 42 = true := batch2922Part001_through41

end Levine.BookPair.IntegerChecks
