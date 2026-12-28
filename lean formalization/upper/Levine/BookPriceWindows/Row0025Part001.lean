import Levine.BookPairNumbers.Part011
import Levine.BookPairPriceData.Part011
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false


private theorem join_windows {n : Nat} {a : Fin 3} {b : Int} {L : PriceSearch.PriceLedger}
    {step j : Nat}
    (x : Machine.window n a b L step (2*j) = true)
    (y : Machine.window n a b L step (2*j+1) = true) :
    Machine.window n a b L (2*step) j = true := by
  simp only [Machine.window, List.all_eq_true, List.mem_range] at x y ⊢
  intro i hi
  by_cases h : i < step
  · rw [show 2*step*j = step*(2*j) by rw [Nat.mul_comm 2 step, Nat.mul_assoc]]
    exact x i h
  · rw [show 2*step*j+i = step*(2*j+1)+(i-step) by
          rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm step 2]
          omega]
    exact y (i-step) (by omega)


private theorem batch0025Part001_initial : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 0 = true := rfl
private theorem batch0025Part001_window0_piece168 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 168=true := by kernel_check_true
private theorem batch0025Part001_window0_piece169 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 169=true := by kernel_check_true
private theorem batch0025Part001_window0_piece170 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 170=true := by kernel_check_true
private theorem batch0025Part001_window0_piece171 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 171=true := by kernel_check_true
private theorem batch0025Part001_window0 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 42 = true :=
  (join_windows (step := 48) (j := 42) (join_windows (step := 24) (j := 84) batch0025Part001_window0_piece168 batch0025Part001_window0_piece169) (join_windows (step := 24) (j := 85) batch0025Part001_window0_piece170 batch0025Part001_window0_piece171))
private theorem batch0025Part001_through0 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 1 = true := Machine.grow batch0025Part001_initial batch0025Part001_window0
private theorem batch0025Part001_window1_piece172 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 172=true := by kernel_check_true
private theorem batch0025Part001_window1_piece173 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 173=true := by kernel_check_true
private theorem batch0025Part001_window1_piece174 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 174=true := by kernel_check_true
private theorem batch0025Part001_window1_piece175 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 175=true := by kernel_check_true
private theorem batch0025Part001_window1 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 43 = true :=
  (join_windows (step := 48) (j := 43) (join_windows (step := 24) (j := 86) batch0025Part001_window1_piece172 batch0025Part001_window1_piece173) (join_windows (step := 24) (j := 87) batch0025Part001_window1_piece174 batch0025Part001_window1_piece175))
private theorem batch0025Part001_through1 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 2 = true := Machine.grow batch0025Part001_through0 batch0025Part001_window1
private theorem batch0025Part001_window2_piece176 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 176=true := by kernel_check_true
private theorem batch0025Part001_window2_piece177 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 177=true := by kernel_check_true
private theorem batch0025Part001_window2_piece178 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 178=true := by kernel_check_true
private theorem batch0025Part001_window2_piece179 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 179=true := by kernel_check_true
private theorem batch0025Part001_window2 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 44 = true :=
  (join_windows (step := 48) (j := 44) (join_windows (step := 24) (j := 88) batch0025Part001_window2_piece176 batch0025Part001_window2_piece177) (join_windows (step := 24) (j := 89) batch0025Part001_window2_piece178 batch0025Part001_window2_piece179))
private theorem batch0025Part001_through2 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 3 = true := Machine.grow batch0025Part001_through1 batch0025Part001_window2
private theorem batch0025Part001_window3_piece180 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 180=true := by kernel_check_true
private theorem batch0025Part001_window3_piece181 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 181=true := by kernel_check_true
private theorem batch0025Part001_window3_piece182 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 182=true := by kernel_check_true
private theorem batch0025Part001_window3_piece183 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 183=true := by kernel_check_true
private theorem batch0025Part001_window3 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 45 = true :=
  (join_windows (step := 48) (j := 45) (join_windows (step := 24) (j := 90) batch0025Part001_window3_piece180 batch0025Part001_window3_piece181) (join_windows (step := 24) (j := 91) batch0025Part001_window3_piece182 batch0025Part001_window3_piece183))
private theorem batch0025Part001_through3 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 4 = true := Machine.grow batch0025Part001_through2 batch0025Part001_window3
private theorem batch0025Part001_window4_piece184 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 184=true := by kernel_check_true
private theorem batch0025Part001_window4_piece185 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 185=true := by kernel_check_true
private theorem batch0025Part001_window4_piece186 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 186=true := by kernel_check_true
private theorem batch0025Part001_window4_piece187 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 187=true := by kernel_check_true
private theorem batch0025Part001_window4 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 46 = true :=
  (join_windows (step := 48) (j := 46) (join_windows (step := 24) (j := 92) batch0025Part001_window4_piece184 batch0025Part001_window4_piece185) (join_windows (step := 24) (j := 93) batch0025Part001_window4_piece186 batch0025Part001_window4_piece187))
private theorem batch0025Part001_through4 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 5 = true := Machine.grow batch0025Part001_through3 batch0025Part001_window4
private theorem batch0025Part001_window5_piece188 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 188=true := by kernel_check_true
private theorem batch0025Part001_window5_piece189 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 189=true := by kernel_check_true
private theorem batch0025Part001_window5_piece190 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 190=true := by kernel_check_true
private theorem batch0025Part001_window5_piece191 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 191=true := by kernel_check_true
private theorem batch0025Part001_window5 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 47 = true :=
  (join_windows (step := 48) (j := 47) (join_windows (step := 24) (j := 94) batch0025Part001_window5_piece188 batch0025Part001_window5_piece189) (join_windows (step := 24) (j := 95) batch0025Part001_window5_piece190 batch0025Part001_window5_piece191))
private theorem batch0025Part001_through5 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 6 = true := Machine.grow batch0025Part001_through4 batch0025Part001_window5
private theorem batch0025Part001_window6_piece192 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 192=true := by kernel_check_true
private theorem batch0025Part001_window6_piece193 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 193=true := by kernel_check_true
private theorem batch0025Part001_window6_piece194 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 194=true := by kernel_check_true
private theorem batch0025Part001_window6_piece195 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 195=true := by kernel_check_true
private theorem batch0025Part001_window6 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 48 = true :=
  (join_windows (step := 48) (j := 48) (join_windows (step := 24) (j := 96) batch0025Part001_window6_piece192 batch0025Part001_window6_piece193) (join_windows (step := 24) (j := 97) batch0025Part001_window6_piece194 batch0025Part001_window6_piece195))
private theorem batch0025Part001_through6 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 7 = true := Machine.grow batch0025Part001_through5 batch0025Part001_window6
private theorem batch0025Part001_window7_piece196 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 196=true := by kernel_check_true
private theorem batch0025Part001_window7_piece197 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 197=true := by kernel_check_true
private theorem batch0025Part001_window7_piece198 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 198=true := by kernel_check_true
private theorem batch0025Part001_window7_piece199 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 199=true := by kernel_check_true
private theorem batch0025Part001_window7 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 49 = true :=
  (join_windows (step := 48) (j := 49) (join_windows (step := 24) (j := 98) batch0025Part001_window7_piece196 batch0025Part001_window7_piece197) (join_windows (step := 24) (j := 99) batch0025Part001_window7_piece198 batch0025Part001_window7_piece199))
private theorem batch0025Part001_through7 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 8 = true := Machine.grow batch0025Part001_through6 batch0025Part001_window7
private theorem batch0025Part001_window8_piece200 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 200=true := by kernel_check_true
private theorem batch0025Part001_window8_piece201 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 201=true := by kernel_check_true
private theorem batch0025Part001_window8_piece202 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 202=true := by kernel_check_true
private theorem batch0025Part001_window8_piece203 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 203=true := by kernel_check_true
private theorem batch0025Part001_window8 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 50 = true :=
  (join_windows (step := 48) (j := 50) (join_windows (step := 24) (j := 100) batch0025Part001_window8_piece200 batch0025Part001_window8_piece201) (join_windows (step := 24) (j := 101) batch0025Part001_window8_piece202 batch0025Part001_window8_piece203))
private theorem batch0025Part001_through8 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 9 = true := Machine.grow batch0025Part001_through7 batch0025Part001_window8
private theorem batch0025Part001_window9_piece204 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 204=true := by kernel_check_true
private theorem batch0025Part001_window9_piece205 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 205=true := by kernel_check_true
private theorem batch0025Part001_window9_piece206 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 206=true := by kernel_check_true
private theorem batch0025Part001_window9_piece207 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 207=true := by kernel_check_true
private theorem batch0025Part001_window9 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 51 = true :=
  (join_windows (step := 48) (j := 51) (join_windows (step := 24) (j := 102) batch0025Part001_window9_piece204 batch0025Part001_window9_piece205) (join_windows (step := 24) (j := 103) batch0025Part001_window9_piece206 batch0025Part001_window9_piece207))
private theorem batch0025Part001_through9 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 10 = true := Machine.grow batch0025Part001_through8 batch0025Part001_window9
private theorem batch0025Part001_window10_piece208 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 208=true := by kernel_check_true
private theorem batch0025Part001_window10_piece209 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 209=true := by kernel_check_true
private theorem batch0025Part001_window10_piece210 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 210=true := by kernel_check_true
private theorem batch0025Part001_window10_piece211 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 211=true := by kernel_check_true
private theorem batch0025Part001_window10 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 52 = true :=
  (join_windows (step := 48) (j := 52) (join_windows (step := 24) (j := 104) batch0025Part001_window10_piece208 batch0025Part001_window10_piece209) (join_windows (step := 24) (j := 105) batch0025Part001_window10_piece210 batch0025Part001_window10_piece211))
private theorem batch0025Part001_through10 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 11 = true := Machine.grow batch0025Part001_through9 batch0025Part001_window10
private theorem batch0025Part001_window11_piece212 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 212=true := by kernel_check_true
private theorem batch0025Part001_window11_piece213 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 213=true := by kernel_check_true
private theorem batch0025Part001_window11_piece214 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 214=true := by kernel_check_true
private theorem batch0025Part001_window11_piece215 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 215=true := by kernel_check_true
private theorem batch0025Part001_window11 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 53 = true :=
  (join_windows (step := 48) (j := 53) (join_windows (step := 24) (j := 106) batch0025Part001_window11_piece212 batch0025Part001_window11_piece213) (join_windows (step := 24) (j := 107) batch0025Part001_window11_piece214 batch0025Part001_window11_piece215))
private theorem batch0025Part001_through11 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 12 = true := Machine.grow batch0025Part001_through10 batch0025Part001_window11
private theorem batch0025Part001_window12_piece216 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 216=true := by kernel_check_true
private theorem batch0025Part001_window12_piece217 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 217=true := by kernel_check_true
private theorem batch0025Part001_window12_piece218 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 218=true := by kernel_check_true
private theorem batch0025Part001_window12_piece219 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 219=true := by kernel_check_true
private theorem batch0025Part001_window12 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 54 = true :=
  (join_windows (step := 48) (j := 54) (join_windows (step := 24) (j := 108) batch0025Part001_window12_piece216 batch0025Part001_window12_piece217) (join_windows (step := 24) (j := 109) batch0025Part001_window12_piece218 batch0025Part001_window12_piece219))
private theorem batch0025Part001_through12 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 13 = true := Machine.grow batch0025Part001_through11 batch0025Part001_window12
private theorem batch0025Part001_window13_piece220 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 220=true := by kernel_check_true
private theorem batch0025Part001_window13_piece221 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 221=true := by kernel_check_true
private theorem batch0025Part001_window13_piece222 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 222=true := by kernel_check_true
private theorem batch0025Part001_window13_piece223 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 223=true := by kernel_check_true
private theorem batch0025Part001_window13 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 55 = true :=
  (join_windows (step := 48) (j := 55) (join_windows (step := 24) (j := 110) batch0025Part001_window13_piece220 batch0025Part001_window13_piece221) (join_windows (step := 24) (j := 111) batch0025Part001_window13_piece222 batch0025Part001_window13_piece223))
private theorem batch0025Part001_through13 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 14 = true := Machine.grow batch0025Part001_through12 batch0025Part001_window13
private theorem batch0025Part001_window14_piece224 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 224=true := by kernel_check_true
private theorem batch0025Part001_window14_piece225 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 225=true := by kernel_check_true
private theorem batch0025Part001_window14_piece226 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 226=true := by kernel_check_true
private theorem batch0025Part001_window14_piece227 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 227=true := by kernel_check_true
private theorem batch0025Part001_window14 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 56 = true :=
  (join_windows (step := 48) (j := 56) (join_windows (step := 24) (j := 112) batch0025Part001_window14_piece224 batch0025Part001_window14_piece225) (join_windows (step := 24) (j := 113) batch0025Part001_window14_piece226 batch0025Part001_window14_piece227))
private theorem batch0025Part001_through14 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 15 = true := Machine.grow batch0025Part001_through13 batch0025Part001_window14
private theorem batch0025Part001_window15_piece228 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 228=true := by kernel_check_true
private theorem batch0025Part001_window15_piece229 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 229=true := by kernel_check_true
private theorem batch0025Part001_window15_piece230 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 230=true := by kernel_check_true
private theorem batch0025Part001_window15_piece231 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 231=true := by kernel_check_true
private theorem batch0025Part001_window15 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 57 = true :=
  (join_windows (step := 48) (j := 57) (join_windows (step := 24) (j := 114) batch0025Part001_window15_piece228 batch0025Part001_window15_piece229) (join_windows (step := 24) (j := 115) batch0025Part001_window15_piece230 batch0025Part001_window15_piece231))
private theorem batch0025Part001_through15 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 16 = true := Machine.grow batch0025Part001_through14 batch0025Part001_window15
private theorem batch0025Part001_window16_piece232 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 232=true := by kernel_check_true
private theorem batch0025Part001_window16_piece233 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 233=true := by kernel_check_true
private theorem batch0025Part001_window16_piece234 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 234=true := by kernel_check_true
private theorem batch0025Part001_window16_piece235 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 235=true := by kernel_check_true
private theorem batch0025Part001_window16 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 58 = true :=
  (join_windows (step := 48) (j := 58) (join_windows (step := 24) (j := 116) batch0025Part001_window16_piece232 batch0025Part001_window16_piece233) (join_windows (step := 24) (j := 117) batch0025Part001_window16_piece234 batch0025Part001_window16_piece235))
private theorem batch0025Part001_through16 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 17 = true := Machine.grow batch0025Part001_through15 batch0025Part001_window16
private theorem batch0025Part001_window17_piece236 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 236=true := by kernel_check_true
private theorem batch0025Part001_window17_piece237 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 237=true := by kernel_check_true
private theorem batch0025Part001_window17_piece238 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 238=true := by kernel_check_true
private theorem batch0025Part001_window17_piece239 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 239=true := by kernel_check_true
private theorem batch0025Part001_window17 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 59 = true :=
  (join_windows (step := 48) (j := 59) (join_windows (step := 24) (j := 118) batch0025Part001_window17_piece236 batch0025Part001_window17_piece237) (join_windows (step := 24) (j := 119) batch0025Part001_window17_piece238 batch0025Part001_window17_piece239))
private theorem batch0025Part001_through17 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 18 = true := Machine.grow batch0025Part001_through16 batch0025Part001_window17
private theorem batch0025Part001_window18_piece240 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 240=true := by kernel_check_true
private theorem batch0025Part001_window18_piece241 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 241=true := by kernel_check_true
private theorem batch0025Part001_window18_piece242 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 242=true := by kernel_check_true
private theorem batch0025Part001_window18_piece243 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 243=true := by kernel_check_true
private theorem batch0025Part001_window18 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 60 = true :=
  (join_windows (step := 48) (j := 60) (join_windows (step := 24) (j := 120) batch0025Part001_window18_piece240 batch0025Part001_window18_piece241) (join_windows (step := 24) (j := 121) batch0025Part001_window18_piece242 batch0025Part001_window18_piece243))
private theorem batch0025Part001_through18 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 19 = true := Machine.grow batch0025Part001_through17 batch0025Part001_window18
private theorem batch0025Part001_window19_piece244 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 244=true := by kernel_check_true
private theorem batch0025Part001_window19_piece245 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 245=true := by kernel_check_true
private theorem batch0025Part001_window19_piece246 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 246=true := by kernel_check_true
private theorem batch0025Part001_window19_piece247 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 247=true := by kernel_check_true
private theorem batch0025Part001_window19 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 61 = true :=
  (join_windows (step := 48) (j := 61) (join_windows (step := 24) (j := 122) batch0025Part001_window19_piece244 batch0025Part001_window19_piece245) (join_windows (step := 24) (j := 123) batch0025Part001_window19_piece246 batch0025Part001_window19_piece247))
private theorem batch0025Part001_through19 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 20 = true := Machine.grow batch0025Part001_through18 batch0025Part001_window19
private theorem batch0025Part001_window20_piece248 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 248=true := by kernel_check_true
private theorem batch0025Part001_window20_piece249 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 249=true := by kernel_check_true
private theorem batch0025Part001_window20_piece250 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 250=true := by kernel_check_true
private theorem batch0025Part001_window20_piece251 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 251=true := by kernel_check_true
private theorem batch0025Part001_window20 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 62 = true :=
  (join_windows (step := 48) (j := 62) (join_windows (step := 24) (j := 124) batch0025Part001_window20_piece248 batch0025Part001_window20_piece249) (join_windows (step := 24) (j := 125) batch0025Part001_window20_piece250 batch0025Part001_window20_piece251))
private theorem batch0025Part001_through20 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 21 = true := Machine.grow batch0025Part001_through19 batch0025Part001_window20
private theorem batch0025Part001_window21_piece252 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 252=true := by kernel_check_true
private theorem batch0025Part001_window21_piece253 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 253=true := by kernel_check_true
private theorem batch0025Part001_window21_piece254 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 254=true := by kernel_check_true
private theorem batch0025Part001_window21_piece255 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 255=true := by kernel_check_true
private theorem batch0025Part001_window21 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 63 = true :=
  (join_windows (step := 48) (j := 63) (join_windows (step := 24) (j := 126) batch0025Part001_window21_piece252 batch0025Part001_window21_piece253) (join_windows (step := 24) (j := 127) batch0025Part001_window21_piece254 batch0025Part001_window21_piece255))
private theorem batch0025Part001_through21 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 22 = true := Machine.grow batch0025Part001_through20 batch0025Part001_window21
private theorem batch0025Part001_window22_piece256 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 256=true := by kernel_check_true
private theorem batch0025Part001_window22_piece257 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 257=true := by kernel_check_true
private theorem batch0025Part001_window22_piece258 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 258=true := by kernel_check_true
private theorem batch0025Part001_window22_piece259 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 259=true := by kernel_check_true
private theorem batch0025Part001_window22 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 64 = true :=
  (join_windows (step := 48) (j := 64) (join_windows (step := 24) (j := 128) batch0025Part001_window22_piece256 batch0025Part001_window22_piece257) (join_windows (step := 24) (j := 129) batch0025Part001_window22_piece258 batch0025Part001_window22_piece259))
private theorem batch0025Part001_through22 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 23 = true := Machine.grow batch0025Part001_through21 batch0025Part001_window22
private theorem batch0025Part001_window23_piece260 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 260=true := by kernel_check_true
private theorem batch0025Part001_window23_piece261 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 261=true := by kernel_check_true
private theorem batch0025Part001_window23_piece262 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 262=true := by kernel_check_true
private theorem batch0025Part001_window23_piece263 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 263=true := by kernel_check_true
private theorem batch0025Part001_window23 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 65 = true :=
  (join_windows (step := 48) (j := 65) (join_windows (step := 24) (j := 130) batch0025Part001_window23_piece260 batch0025Part001_window23_piece261) (join_windows (step := 24) (j := 131) batch0025Part001_window23_piece262 batch0025Part001_window23_piece263))
private theorem batch0025Part001_through23 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 24 = true := Machine.grow batch0025Part001_through22 batch0025Part001_window23
private theorem batch0025Part001_window24_piece264 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 264=true := by kernel_check_true
private theorem batch0025Part001_window24_piece265 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 265=true := by kernel_check_true
private theorem batch0025Part001_window24_piece266 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 266=true := by kernel_check_true
private theorem batch0025Part001_window24_piece267 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 267=true := by kernel_check_true
private theorem batch0025Part001_window24 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 66 = true :=
  (join_windows (step := 48) (j := 66) (join_windows (step := 24) (j := 132) batch0025Part001_window24_piece264 batch0025Part001_window24_piece265) (join_windows (step := 24) (j := 133) batch0025Part001_window24_piece266 batch0025Part001_window24_piece267))
private theorem batch0025Part001_through24 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 25 = true := Machine.grow batch0025Part001_through23 batch0025Part001_window24
private theorem batch0025Part001_window25_piece268 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 268=true := by kernel_check_true
private theorem batch0025Part001_window25_piece269 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 269=true := by kernel_check_true
private theorem batch0025Part001_window25_piece270 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 270=true := by kernel_check_true
private theorem batch0025Part001_window25_piece271 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 271=true := by kernel_check_true
private theorem batch0025Part001_window25 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 67 = true :=
  (join_windows (step := 48) (j := 67) (join_windows (step := 24) (j := 134) batch0025Part001_window25_piece268 batch0025Part001_window25_piece269) (join_windows (step := 24) (j := 135) batch0025Part001_window25_piece270 batch0025Part001_window25_piece271))
private theorem batch0025Part001_through25 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 26 = true := Machine.grow batch0025Part001_through24 batch0025Part001_window25
private theorem batch0025Part001_window26_piece272 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 272=true := by kernel_check_true
private theorem batch0025Part001_window26_piece273 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 273=true := by kernel_check_true
private theorem batch0025Part001_window26_piece274 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 274=true := by kernel_check_true
private theorem batch0025Part001_window26_piece275 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 275=true := by kernel_check_true
private theorem batch0025Part001_window26 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 68 = true :=
  (join_windows (step := 48) (j := 68) (join_windows (step := 24) (j := 136) batch0025Part001_window26_piece272 batch0025Part001_window26_piece273) (join_windows (step := 24) (j := 137) batch0025Part001_window26_piece274 batch0025Part001_window26_piece275))
private theorem batch0025Part001_through26 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 27 = true := Machine.grow batch0025Part001_through25 batch0025Part001_window26
private theorem batch0025Part001_window27_piece276 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 276=true := by kernel_check_true
private theorem batch0025Part001_window27_piece277 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 277=true := by kernel_check_true
private theorem batch0025Part001_window27_piece278 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 278=true := by kernel_check_true
private theorem batch0025Part001_window27_piece279 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 279=true := by kernel_check_true
private theorem batch0025Part001_window27 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 69 = true :=
  (join_windows (step := 48) (j := 69) (join_windows (step := 24) (j := 138) batch0025Part001_window27_piece276 batch0025Part001_window27_piece277) (join_windows (step := 24) (j := 139) batch0025Part001_window27_piece278 batch0025Part001_window27_piece279))
private theorem batch0025Part001_through27 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 28 = true := Machine.grow batch0025Part001_through26 batch0025Part001_window27
private theorem batch0025Part001_window28_piece280 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 280=true := by kernel_check_true
private theorem batch0025Part001_window28_piece281 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 281=true := by kernel_check_true
private theorem batch0025Part001_window28_piece282 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 282=true := by kernel_check_true
private theorem batch0025Part001_window28_piece283 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 283=true := by kernel_check_true
private theorem batch0025Part001_window28 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 70 = true :=
  (join_windows (step := 48) (j := 70) (join_windows (step := 24) (j := 140) batch0025Part001_window28_piece280 batch0025Part001_window28_piece281) (join_windows (step := 24) (j := 141) batch0025Part001_window28_piece282 batch0025Part001_window28_piece283))
private theorem batch0025Part001_through28 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 29 = true := Machine.grow batch0025Part001_through27 batch0025Part001_window28
private theorem batch0025Part001_window29_piece284 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 284=true := by kernel_check_true
private theorem batch0025Part001_window29_piece285 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 285=true := by kernel_check_true
private theorem batch0025Part001_window29_piece286 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 286=true := by kernel_check_true
private theorem batch0025Part001_window29_piece287 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 287=true := by kernel_check_true
private theorem batch0025Part001_window29 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 71 = true :=
  (join_windows (step := 48) (j := 71) (join_windows (step := 24) (j := 142) batch0025Part001_window29_piece284 batch0025Part001_window29_piece285) (join_windows (step := 24) (j := 143) batch0025Part001_window29_piece286 batch0025Part001_window29_piece287))
private theorem batch0025Part001_through29 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 30 = true := Machine.grow batch0025Part001_through28 batch0025Part001_window29
private theorem batch0025Part001_window30_piece288 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 288=true := by kernel_check_true
private theorem batch0025Part001_window30_piece289 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 289=true := by kernel_check_true
private theorem batch0025Part001_window30_piece290 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 290=true := by kernel_check_true
private theorem batch0025Part001_window30_piece291 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 291=true := by kernel_check_true
private theorem batch0025Part001_window30 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 72 = true :=
  (join_windows (step := 48) (j := 72) (join_windows (step := 24) (j := 144) batch0025Part001_window30_piece288 batch0025Part001_window30_piece289) (join_windows (step := 24) (j := 145) batch0025Part001_window30_piece290 batch0025Part001_window30_piece291))
private theorem batch0025Part001_through30 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 31 = true := Machine.grow batch0025Part001_through29 batch0025Part001_window30
private theorem batch0025Part001_window31_piece292 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 292=true := by kernel_check_true
private theorem batch0025Part001_window31_piece293 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 293=true := by kernel_check_true
private theorem batch0025Part001_window31_piece294 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 294=true := by kernel_check_true
private theorem batch0025Part001_window31_piece295 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 295=true := by kernel_check_true
private theorem batch0025Part001_window31 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 73 = true :=
  (join_windows (step := 48) (j := 73) (join_windows (step := 24) (j := 146) batch0025Part001_window31_piece292 batch0025Part001_window31_piece293) (join_windows (step := 24) (j := 147) batch0025Part001_window31_piece294 batch0025Part001_window31_piece295))
private theorem batch0025Part001_through31 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 32 = true := Machine.grow batch0025Part001_through30 batch0025Part001_window31
private theorem batch0025Part001_window32_piece296 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 296=true := by kernel_check_true
private theorem batch0025Part001_window32_piece297 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 297=true := by kernel_check_true
private theorem batch0025Part001_window32_piece298 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 298=true := by kernel_check_true
private theorem batch0025Part001_window32_piece299 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 299=true := by kernel_check_true
private theorem batch0025Part001_window32 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 74 = true :=
  (join_windows (step := 48) (j := 74) (join_windows (step := 24) (j := 148) batch0025Part001_window32_piece296 batch0025Part001_window32_piece297) (join_windows (step := 24) (j := 149) batch0025Part001_window32_piece298 batch0025Part001_window32_piece299))
private theorem batch0025Part001_through32 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 33 = true := Machine.grow batch0025Part001_through31 batch0025Part001_window32
private theorem batch0025Part001_window33_piece300 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 300=true := by kernel_check_true
private theorem batch0025Part001_window33_piece301 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 301=true := by kernel_check_true
private theorem batch0025Part001_window33_piece302 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 302=true := by kernel_check_true
private theorem batch0025Part001_window33_piece303 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 303=true := by kernel_check_true
private theorem batch0025Part001_window33 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 75 = true :=
  (join_windows (step := 48) (j := 75) (join_windows (step := 24) (j := 150) batch0025Part001_window33_piece300 batch0025Part001_window33_piece301) (join_windows (step := 24) (j := 151) batch0025Part001_window33_piece302 batch0025Part001_window33_piece303))
private theorem batch0025Part001_through33 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 34 = true := Machine.grow batch0025Part001_through32 batch0025Part001_window33
private theorem batch0025Part001_window34_piece304 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 304=true := by kernel_check_true
private theorem batch0025Part001_window34_piece305 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 305=true := by kernel_check_true
private theorem batch0025Part001_window34_piece306 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 306=true := by kernel_check_true
private theorem batch0025Part001_window34_piece307 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 307=true := by kernel_check_true
private theorem batch0025Part001_window34 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 76 = true :=
  (join_windows (step := 48) (j := 76) (join_windows (step := 24) (j := 152) batch0025Part001_window34_piece304 batch0025Part001_window34_piece305) (join_windows (step := 24) (j := 153) batch0025Part001_window34_piece306 batch0025Part001_window34_piece307))
private theorem batch0025Part001_through34 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 35 = true := Machine.grow batch0025Part001_through33 batch0025Part001_window34
private theorem batch0025Part001_window35_piece308 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 308=true := by kernel_check_true
private theorem batch0025Part001_window35_piece309 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 309=true := by kernel_check_true
private theorem batch0025Part001_window35_piece310 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 310=true := by kernel_check_true
private theorem batch0025Part001_window35_piece311 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 311=true := by kernel_check_true
private theorem batch0025Part001_window35 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 77 = true :=
  (join_windows (step := 48) (j := 77) (join_windows (step := 24) (j := 154) batch0025Part001_window35_piece308 batch0025Part001_window35_piece309) (join_windows (step := 24) (j := 155) batch0025Part001_window35_piece310 batch0025Part001_window35_piece311))
private theorem batch0025Part001_through35 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 36 = true := Machine.grow batch0025Part001_through34 batch0025Part001_window35
private theorem batch0025Part001_window36_piece312 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 312=true := by kernel_check_true
private theorem batch0025Part001_window36_piece313 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 313=true := by kernel_check_true
private theorem batch0025Part001_window36_piece314 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 314=true := by kernel_check_true
private theorem batch0025Part001_window36_piece315 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 315=true := by kernel_check_true
private theorem batch0025Part001_window36 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 78 = true :=
  (join_windows (step := 48) (j := 78) (join_windows (step := 24) (j := 156) batch0025Part001_window36_piece312 batch0025Part001_window36_piece313) (join_windows (step := 24) (j := 157) batch0025Part001_window36_piece314 batch0025Part001_window36_piece315))
private theorem batch0025Part001_through36 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 37 = true := Machine.grow batch0025Part001_through35 batch0025Part001_window36
private theorem batch0025Part001_window37_piece316 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 316=true := by kernel_check_true
private theorem batch0025Part001_window37_piece317 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 317=true := by kernel_check_true
private theorem batch0025Part001_window37_piece318 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 318=true := by kernel_check_true
private theorem batch0025Part001_window37_piece319 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 319=true := by kernel_check_true
private theorem batch0025Part001_window37 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 79 = true :=
  (join_windows (step := 48) (j := 79) (join_windows (step := 24) (j := 158) batch0025Part001_window37_piece316 batch0025Part001_window37_piece317) (join_windows (step := 24) (j := 159) batch0025Part001_window37_piece318 batch0025Part001_window37_piece319))
private theorem batch0025Part001_through37 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 38 = true := Machine.grow batch0025Part001_through36 batch0025Part001_window37
private theorem batch0025Part001_window38_piece320 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 320=true := by kernel_check_true
private theorem batch0025Part001_window38_piece321 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 321=true := by kernel_check_true
private theorem batch0025Part001_window38_piece322 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 322=true := by kernel_check_true
private theorem batch0025Part001_window38_piece323 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 323=true := by kernel_check_true
private theorem batch0025Part001_window38 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 80 = true :=
  (join_windows (step := 48) (j := 80) (join_windows (step := 24) (j := 160) batch0025Part001_window38_piece320 batch0025Part001_window38_piece321) (join_windows (step := 24) (j := 161) batch0025Part001_window38_piece322 batch0025Part001_window38_piece323))
private theorem batch0025Part001_through38 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 39 = true := Machine.grow batch0025Part001_through37 batch0025Part001_window38
private theorem batch0025Part001_window39_piece324 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 324=true := by kernel_check_true
private theorem batch0025Part001_window39_piece325 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 325=true := by kernel_check_true
private theorem batch0025Part001_window39_piece326 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 326=true := by kernel_check_true
private theorem batch0025Part001_window39_piece327 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 327=true := by kernel_check_true
private theorem batch0025Part001_window39 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 81 = true :=
  (join_windows (step := 48) (j := 81) (join_windows (step := 24) (j := 162) batch0025Part001_window39_piece324 batch0025Part001_window39_piece325) (join_windows (step := 24) (j := 163) batch0025Part001_window39_piece326 batch0025Part001_window39_piece327))
private theorem batch0025Part001_through39 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 40 = true := Machine.grow batch0025Part001_through38 batch0025Part001_window39
private theorem batch0025Part001_window40_piece328 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 328=true := by kernel_check_true
private theorem batch0025Part001_window40_piece329 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 329=true := by kernel_check_true
private theorem batch0025Part001_window40_piece330 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 330=true := by kernel_check_true
private theorem batch0025Part001_window40_piece331 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 331=true := by kernel_check_true
private theorem batch0025Part001_window40 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 82 = true :=
  (join_windows (step := 48) (j := 82) (join_windows (step := 24) (j := 164) batch0025Part001_window40_piece328 batch0025Part001_window40_piece329) (join_windows (step := 24) (j := 165) batch0025Part001_window40_piece330 batch0025Part001_window40_piece331))
private theorem batch0025Part001_through40 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 41 = true := Machine.grow batch0025Part001_through39 batch0025Part001_window40
private theorem batch0025Part001_window41_piece332 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 332=true := by kernel_check_true
private theorem batch0025Part001_window41_piece333 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 333=true := by kernel_check_true
private theorem batch0025Part001_window41_piece334 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 334=true := by kernel_check_true
private theorem batch0025Part001_window41_piece335 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 335=true := by kernel_check_true
private theorem batch0025Part001_window41 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 83 = true :=
  (join_windows (step := 48) (j := 83) (join_windows (step := 24) (j := 166) batch0025Part001_window41_piece332 batch0025Part001_window41_piece333) (join_windows (step := 24) (j := 167) batch0025Part001_window41_piece334 batch0025Part001_window41_piece335))
private theorem batch0025Part001_through41 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 42 = true := Machine.grow batch0025Part001_through40 batch0025Part001_window41
theorem batch0025Part001 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 42 42 = true := batch0025Part001_through41

end Levine.BookPair.IntegerChecks
