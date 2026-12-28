import Levine.BookPairClassNumbers.Part073
import Levine.BookPairPriceData.Part073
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


private theorem batch8226Part013_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 0 = true := rfl
private theorem batch8226Part013_window0_piece2184 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2184=true := by kernel_check_true
private theorem batch8226Part013_window0_piece2185 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2185=true := by kernel_check_true
private theorem batch8226Part013_window0_piece2186 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2186=true := by kernel_check_true
private theorem batch8226Part013_window0_piece2187 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2187=true := by kernel_check_true
private theorem batch8226Part013_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 = true :=
  (join_windows (step := 48) (j := 546) (join_windows (step := 24) (j := 1092) batch8226Part013_window0_piece2184 batch8226Part013_window0_piece2185) (join_windows (step := 24) (j := 1093) batch8226Part013_window0_piece2186 batch8226Part013_window0_piece2187))
private theorem batch8226Part013_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 1 = true := Projected.grow batch8226Part013_initial batch8226Part013_window0
private theorem batch8226Part013_window1_piece2188 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2188=true := by kernel_check_true
private theorem batch8226Part013_window1_piece2189 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2189=true := by kernel_check_true
private theorem batch8226Part013_window1_piece2190 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2190=true := by kernel_check_true
private theorem batch8226Part013_window1_piece2191 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2191=true := by kernel_check_true
private theorem batch8226Part013_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 547 = true :=
  (join_windows (step := 48) (j := 547) (join_windows (step := 24) (j := 1094) batch8226Part013_window1_piece2188 batch8226Part013_window1_piece2189) (join_windows (step := 24) (j := 1095) batch8226Part013_window1_piece2190 batch8226Part013_window1_piece2191))
private theorem batch8226Part013_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 2 = true := Projected.grow batch8226Part013_through0 batch8226Part013_window1
private theorem batch8226Part013_window2_piece2192 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2192=true := by kernel_check_true
private theorem batch8226Part013_window2_piece2193 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2193=true := by kernel_check_true
private theorem batch8226Part013_window2_piece2194 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2194=true := by kernel_check_true
private theorem batch8226Part013_window2_piece2195 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2195=true := by kernel_check_true
private theorem batch8226Part013_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 548 = true :=
  (join_windows (step := 48) (j := 548) (join_windows (step := 24) (j := 1096) batch8226Part013_window2_piece2192 batch8226Part013_window2_piece2193) (join_windows (step := 24) (j := 1097) batch8226Part013_window2_piece2194 batch8226Part013_window2_piece2195))
private theorem batch8226Part013_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 3 = true := Projected.grow batch8226Part013_through1 batch8226Part013_window2
private theorem batch8226Part013_window3_piece2196 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2196=true := by kernel_check_true
private theorem batch8226Part013_window3_piece2197 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2197=true := by kernel_check_true
private theorem batch8226Part013_window3_piece2198 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2198=true := by kernel_check_true
private theorem batch8226Part013_window3_piece2199 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2199=true := by kernel_check_true
private theorem batch8226Part013_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 549 = true :=
  (join_windows (step := 48) (j := 549) (join_windows (step := 24) (j := 1098) batch8226Part013_window3_piece2196 batch8226Part013_window3_piece2197) (join_windows (step := 24) (j := 1099) batch8226Part013_window3_piece2198 batch8226Part013_window3_piece2199))
private theorem batch8226Part013_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 4 = true := Projected.grow batch8226Part013_through2 batch8226Part013_window3
private theorem batch8226Part013_window4_piece2200 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2200=true := by kernel_check_true
private theorem batch8226Part013_window4_piece2201 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2201=true := by kernel_check_true
private theorem batch8226Part013_window4_piece2202 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2202=true := by kernel_check_true
private theorem batch8226Part013_window4_piece2203 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2203=true := by kernel_check_true
private theorem batch8226Part013_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 550 = true :=
  (join_windows (step := 48) (j := 550) (join_windows (step := 24) (j := 1100) batch8226Part013_window4_piece2200 batch8226Part013_window4_piece2201) (join_windows (step := 24) (j := 1101) batch8226Part013_window4_piece2202 batch8226Part013_window4_piece2203))
private theorem batch8226Part013_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 5 = true := Projected.grow batch8226Part013_through3 batch8226Part013_window4
private theorem batch8226Part013_window5_piece2204 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2204=true := by kernel_check_true
private theorem batch8226Part013_window5_piece2205 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2205=true := by kernel_check_true
private theorem batch8226Part013_window5_piece2206 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2206=true := by kernel_check_true
private theorem batch8226Part013_window5_piece2207 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2207=true := by kernel_check_true
private theorem batch8226Part013_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 551 = true :=
  (join_windows (step := 48) (j := 551) (join_windows (step := 24) (j := 1102) batch8226Part013_window5_piece2204 batch8226Part013_window5_piece2205) (join_windows (step := 24) (j := 1103) batch8226Part013_window5_piece2206 batch8226Part013_window5_piece2207))
private theorem batch8226Part013_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 6 = true := Projected.grow batch8226Part013_through4 batch8226Part013_window5
private theorem batch8226Part013_window6_piece2208 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2208=true := by kernel_check_true
private theorem batch8226Part013_window6_piece2209 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2209=true := by kernel_check_true
private theorem batch8226Part013_window6_piece2210 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2210=true := by kernel_check_true
private theorem batch8226Part013_window6_piece2211 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2211=true := by kernel_check_true
private theorem batch8226Part013_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 552 = true :=
  (join_windows (step := 48) (j := 552) (join_windows (step := 24) (j := 1104) batch8226Part013_window6_piece2208 batch8226Part013_window6_piece2209) (join_windows (step := 24) (j := 1105) batch8226Part013_window6_piece2210 batch8226Part013_window6_piece2211))
private theorem batch8226Part013_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 7 = true := Projected.grow batch8226Part013_through5 batch8226Part013_window6
private theorem batch8226Part013_window7_piece2212 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2212=true := by kernel_check_true
private theorem batch8226Part013_window7_piece2213 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2213=true := by kernel_check_true
private theorem batch8226Part013_window7_piece2214 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2214=true := by kernel_check_true
private theorem batch8226Part013_window7_piece2215 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2215=true := by kernel_check_true
private theorem batch8226Part013_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 553 = true :=
  (join_windows (step := 48) (j := 553) (join_windows (step := 24) (j := 1106) batch8226Part013_window7_piece2212 batch8226Part013_window7_piece2213) (join_windows (step := 24) (j := 1107) batch8226Part013_window7_piece2214 batch8226Part013_window7_piece2215))
private theorem batch8226Part013_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 8 = true := Projected.grow batch8226Part013_through6 batch8226Part013_window7
private theorem batch8226Part013_window8_piece2216 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2216=true := by kernel_check_true
private theorem batch8226Part013_window8_piece2217 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2217=true := by kernel_check_true
private theorem batch8226Part013_window8_piece2218 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2218=true := by kernel_check_true
private theorem batch8226Part013_window8_piece2219 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2219=true := by kernel_check_true
private theorem batch8226Part013_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 554 = true :=
  (join_windows (step := 48) (j := 554) (join_windows (step := 24) (j := 1108) batch8226Part013_window8_piece2216 batch8226Part013_window8_piece2217) (join_windows (step := 24) (j := 1109) batch8226Part013_window8_piece2218 batch8226Part013_window8_piece2219))
private theorem batch8226Part013_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 9 = true := Projected.grow batch8226Part013_through7 batch8226Part013_window8
private theorem batch8226Part013_window9_piece2220 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2220=true := by kernel_check_true
private theorem batch8226Part013_window9_piece2221 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2221=true := by kernel_check_true
private theorem batch8226Part013_window9_piece2222 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2222=true := by kernel_check_true
private theorem batch8226Part013_window9_piece2223 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2223=true := by kernel_check_true
private theorem batch8226Part013_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 555 = true :=
  (join_windows (step := 48) (j := 555) (join_windows (step := 24) (j := 1110) batch8226Part013_window9_piece2220 batch8226Part013_window9_piece2221) (join_windows (step := 24) (j := 1111) batch8226Part013_window9_piece2222 batch8226Part013_window9_piece2223))
private theorem batch8226Part013_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 10 = true := Projected.grow batch8226Part013_through8 batch8226Part013_window9
private theorem batch8226Part013_window10_piece2224 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2224=true := by kernel_check_true
private theorem batch8226Part013_window10_piece2225 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2225=true := by kernel_check_true
private theorem batch8226Part013_window10_piece2226 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2226=true := by kernel_check_true
private theorem batch8226Part013_window10_piece2227 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2227=true := by kernel_check_true
private theorem batch8226Part013_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 556 = true :=
  (join_windows (step := 48) (j := 556) (join_windows (step := 24) (j := 1112) batch8226Part013_window10_piece2224 batch8226Part013_window10_piece2225) (join_windows (step := 24) (j := 1113) batch8226Part013_window10_piece2226 batch8226Part013_window10_piece2227))
private theorem batch8226Part013_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 11 = true := Projected.grow batch8226Part013_through9 batch8226Part013_window10
private theorem batch8226Part013_window11_piece2228 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2228=true := by kernel_check_true
private theorem batch8226Part013_window11_piece2229 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2229=true := by kernel_check_true
private theorem batch8226Part013_window11_piece2230 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2230=true := by kernel_check_true
private theorem batch8226Part013_window11_piece2231 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2231=true := by kernel_check_true
private theorem batch8226Part013_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 557 = true :=
  (join_windows (step := 48) (j := 557) (join_windows (step := 24) (j := 1114) batch8226Part013_window11_piece2228 batch8226Part013_window11_piece2229) (join_windows (step := 24) (j := 1115) batch8226Part013_window11_piece2230 batch8226Part013_window11_piece2231))
private theorem batch8226Part013_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 12 = true := Projected.grow batch8226Part013_through10 batch8226Part013_window11
private theorem batch8226Part013_window12_piece2232 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2232=true := by kernel_check_true
private theorem batch8226Part013_window12_piece2233 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2233=true := by kernel_check_true
private theorem batch8226Part013_window12_piece2234 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2234=true := by kernel_check_true
private theorem batch8226Part013_window12_piece2235 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2235=true := by kernel_check_true
private theorem batch8226Part013_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 558 = true :=
  (join_windows (step := 48) (j := 558) (join_windows (step := 24) (j := 1116) batch8226Part013_window12_piece2232 batch8226Part013_window12_piece2233) (join_windows (step := 24) (j := 1117) batch8226Part013_window12_piece2234 batch8226Part013_window12_piece2235))
private theorem batch8226Part013_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 13 = true := Projected.grow batch8226Part013_through11 batch8226Part013_window12
private theorem batch8226Part013_window13_piece2236 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2236=true := by kernel_check_true
private theorem batch8226Part013_window13_piece2237 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2237=true := by kernel_check_true
private theorem batch8226Part013_window13_piece2238 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2238=true := by kernel_check_true
private theorem batch8226Part013_window13_piece2239 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2239=true := by kernel_check_true
private theorem batch8226Part013_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 559 = true :=
  (join_windows (step := 48) (j := 559) (join_windows (step := 24) (j := 1118) batch8226Part013_window13_piece2236 batch8226Part013_window13_piece2237) (join_windows (step := 24) (j := 1119) batch8226Part013_window13_piece2238 batch8226Part013_window13_piece2239))
private theorem batch8226Part013_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 14 = true := Projected.grow batch8226Part013_through12 batch8226Part013_window13
private theorem batch8226Part013_window14_piece2240 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2240=true := by kernel_check_true
private theorem batch8226Part013_window14_piece2241 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2241=true := by kernel_check_true
private theorem batch8226Part013_window14_piece2242 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2242=true := by kernel_check_true
private theorem batch8226Part013_window14_piece2243 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2243=true := by kernel_check_true
private theorem batch8226Part013_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 560 = true :=
  (join_windows (step := 48) (j := 560) (join_windows (step := 24) (j := 1120) batch8226Part013_window14_piece2240 batch8226Part013_window14_piece2241) (join_windows (step := 24) (j := 1121) batch8226Part013_window14_piece2242 batch8226Part013_window14_piece2243))
private theorem batch8226Part013_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 15 = true := Projected.grow batch8226Part013_through13 batch8226Part013_window14
private theorem batch8226Part013_window15_piece2244 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2244=true := by kernel_check_true
private theorem batch8226Part013_window15_piece2245 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2245=true := by kernel_check_true
private theorem batch8226Part013_window15_piece2246 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2246=true := by kernel_check_true
private theorem batch8226Part013_window15_piece2247 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2247=true := by kernel_check_true
private theorem batch8226Part013_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 561 = true :=
  (join_windows (step := 48) (j := 561) (join_windows (step := 24) (j := 1122) batch8226Part013_window15_piece2244 batch8226Part013_window15_piece2245) (join_windows (step := 24) (j := 1123) batch8226Part013_window15_piece2246 batch8226Part013_window15_piece2247))
private theorem batch8226Part013_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 16 = true := Projected.grow batch8226Part013_through14 batch8226Part013_window15
private theorem batch8226Part013_window16_piece2248 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2248=true := by kernel_check_true
private theorem batch8226Part013_window16_piece2249 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2249=true := by kernel_check_true
private theorem batch8226Part013_window16_piece2250 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2250=true := by kernel_check_true
private theorem batch8226Part013_window16_piece2251 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2251=true := by kernel_check_true
private theorem batch8226Part013_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 562 = true :=
  (join_windows (step := 48) (j := 562) (join_windows (step := 24) (j := 1124) batch8226Part013_window16_piece2248 batch8226Part013_window16_piece2249) (join_windows (step := 24) (j := 1125) batch8226Part013_window16_piece2250 batch8226Part013_window16_piece2251))
private theorem batch8226Part013_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 17 = true := Projected.grow batch8226Part013_through15 batch8226Part013_window16
private theorem batch8226Part013_window17_piece2252 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2252=true := by kernel_check_true
private theorem batch8226Part013_window17_piece2253 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2253=true := by kernel_check_true
private theorem batch8226Part013_window17_piece2254 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2254=true := by kernel_check_true
private theorem batch8226Part013_window17_piece2255 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2255=true := by kernel_check_true
private theorem batch8226Part013_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 563 = true :=
  (join_windows (step := 48) (j := 563) (join_windows (step := 24) (j := 1126) batch8226Part013_window17_piece2252 batch8226Part013_window17_piece2253) (join_windows (step := 24) (j := 1127) batch8226Part013_window17_piece2254 batch8226Part013_window17_piece2255))
private theorem batch8226Part013_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 18 = true := Projected.grow batch8226Part013_through16 batch8226Part013_window17
private theorem batch8226Part013_window18_piece2256 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2256=true := by kernel_check_true
private theorem batch8226Part013_window18_piece2257 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2257=true := by kernel_check_true
private theorem batch8226Part013_window18_piece2258 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2258=true := by kernel_check_true
private theorem batch8226Part013_window18_piece2259 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2259=true := by kernel_check_true
private theorem batch8226Part013_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 564 = true :=
  (join_windows (step := 48) (j := 564) (join_windows (step := 24) (j := 1128) batch8226Part013_window18_piece2256 batch8226Part013_window18_piece2257) (join_windows (step := 24) (j := 1129) batch8226Part013_window18_piece2258 batch8226Part013_window18_piece2259))
private theorem batch8226Part013_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 19 = true := Projected.grow batch8226Part013_through17 batch8226Part013_window18
private theorem batch8226Part013_window19_piece2260 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2260=true := by kernel_check_true
private theorem batch8226Part013_window19_piece2261 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2261=true := by kernel_check_true
private theorem batch8226Part013_window19_piece2262 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2262=true := by kernel_check_true
private theorem batch8226Part013_window19_piece2263 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2263=true := by kernel_check_true
private theorem batch8226Part013_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 565 = true :=
  (join_windows (step := 48) (j := 565) (join_windows (step := 24) (j := 1130) batch8226Part013_window19_piece2260 batch8226Part013_window19_piece2261) (join_windows (step := 24) (j := 1131) batch8226Part013_window19_piece2262 batch8226Part013_window19_piece2263))
private theorem batch8226Part013_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 20 = true := Projected.grow batch8226Part013_through18 batch8226Part013_window19
private theorem batch8226Part013_window20_piece2264 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2264=true := by kernel_check_true
private theorem batch8226Part013_window20_piece2265 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2265=true := by kernel_check_true
private theorem batch8226Part013_window20_piece2266 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2266=true := by kernel_check_true
private theorem batch8226Part013_window20_piece2267 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2267=true := by kernel_check_true
private theorem batch8226Part013_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 566 = true :=
  (join_windows (step := 48) (j := 566) (join_windows (step := 24) (j := 1132) batch8226Part013_window20_piece2264 batch8226Part013_window20_piece2265) (join_windows (step := 24) (j := 1133) batch8226Part013_window20_piece2266 batch8226Part013_window20_piece2267))
private theorem batch8226Part013_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 21 = true := Projected.grow batch8226Part013_through19 batch8226Part013_window20
private theorem batch8226Part013_window21_piece2268 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2268=true := by kernel_check_true
private theorem batch8226Part013_window21_piece2269 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2269=true := by kernel_check_true
private theorem batch8226Part013_window21_piece2270 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2270=true := by kernel_check_true
private theorem batch8226Part013_window21_piece2271 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2271=true := by kernel_check_true
private theorem batch8226Part013_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 567 = true :=
  (join_windows (step := 48) (j := 567) (join_windows (step := 24) (j := 1134) batch8226Part013_window21_piece2268 batch8226Part013_window21_piece2269) (join_windows (step := 24) (j := 1135) batch8226Part013_window21_piece2270 batch8226Part013_window21_piece2271))
private theorem batch8226Part013_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 22 = true := Projected.grow batch8226Part013_through20 batch8226Part013_window21
private theorem batch8226Part013_window22_piece2272 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2272=true := by kernel_check_true
private theorem batch8226Part013_window22_piece2273 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2273=true := by kernel_check_true
private theorem batch8226Part013_window22_piece2274 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2274=true := by kernel_check_true
private theorem batch8226Part013_window22_piece2275 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2275=true := by kernel_check_true
private theorem batch8226Part013_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 568 = true :=
  (join_windows (step := 48) (j := 568) (join_windows (step := 24) (j := 1136) batch8226Part013_window22_piece2272 batch8226Part013_window22_piece2273) (join_windows (step := 24) (j := 1137) batch8226Part013_window22_piece2274 batch8226Part013_window22_piece2275))
private theorem batch8226Part013_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 23 = true := Projected.grow batch8226Part013_through21 batch8226Part013_window22
private theorem batch8226Part013_window23_piece2276 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2276=true := by kernel_check_true
private theorem batch8226Part013_window23_piece2277 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2277=true := by kernel_check_true
private theorem batch8226Part013_window23_piece2278 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2278=true := by kernel_check_true
private theorem batch8226Part013_window23_piece2279 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2279=true := by kernel_check_true
private theorem batch8226Part013_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 569 = true :=
  (join_windows (step := 48) (j := 569) (join_windows (step := 24) (j := 1138) batch8226Part013_window23_piece2276 batch8226Part013_window23_piece2277) (join_windows (step := 24) (j := 1139) batch8226Part013_window23_piece2278 batch8226Part013_window23_piece2279))
private theorem batch8226Part013_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 24 = true := Projected.grow batch8226Part013_through22 batch8226Part013_window23
private theorem batch8226Part013_window24_piece2280 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2280=true := by kernel_check_true
private theorem batch8226Part013_window24_piece2281 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2281=true := by kernel_check_true
private theorem batch8226Part013_window24_piece2282 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2282=true := by kernel_check_true
private theorem batch8226Part013_window24_piece2283 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2283=true := by kernel_check_true
private theorem batch8226Part013_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 570 = true :=
  (join_windows (step := 48) (j := 570) (join_windows (step := 24) (j := 1140) batch8226Part013_window24_piece2280 batch8226Part013_window24_piece2281) (join_windows (step := 24) (j := 1141) batch8226Part013_window24_piece2282 batch8226Part013_window24_piece2283))
private theorem batch8226Part013_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 25 = true := Projected.grow batch8226Part013_through23 batch8226Part013_window24
private theorem batch8226Part013_window25_piece2284 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2284=true := by kernel_check_true
private theorem batch8226Part013_window25_piece2285 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2285=true := by kernel_check_true
private theorem batch8226Part013_window25_piece2286 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2286=true := by kernel_check_true
private theorem batch8226Part013_window25_piece2287 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2287=true := by kernel_check_true
private theorem batch8226Part013_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 571 = true :=
  (join_windows (step := 48) (j := 571) (join_windows (step := 24) (j := 1142) batch8226Part013_window25_piece2284 batch8226Part013_window25_piece2285) (join_windows (step := 24) (j := 1143) batch8226Part013_window25_piece2286 batch8226Part013_window25_piece2287))
private theorem batch8226Part013_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 26 = true := Projected.grow batch8226Part013_through24 batch8226Part013_window25
private theorem batch8226Part013_window26_piece2288 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2288=true := by kernel_check_true
private theorem batch8226Part013_window26_piece2289 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2289=true := by kernel_check_true
private theorem batch8226Part013_window26_piece2290 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2290=true := by kernel_check_true
private theorem batch8226Part013_window26_piece2291 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2291=true := by kernel_check_true
private theorem batch8226Part013_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 572 = true :=
  (join_windows (step := 48) (j := 572) (join_windows (step := 24) (j := 1144) batch8226Part013_window26_piece2288 batch8226Part013_window26_piece2289) (join_windows (step := 24) (j := 1145) batch8226Part013_window26_piece2290 batch8226Part013_window26_piece2291))
private theorem batch8226Part013_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 27 = true := Projected.grow batch8226Part013_through25 batch8226Part013_window26
private theorem batch8226Part013_window27_piece2292 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2292=true := by kernel_check_true
private theorem batch8226Part013_window27_piece2293 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2293=true := by kernel_check_true
private theorem batch8226Part013_window27_piece2294 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2294=true := by kernel_check_true
private theorem batch8226Part013_window27_piece2295 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2295=true := by kernel_check_true
private theorem batch8226Part013_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 573 = true :=
  (join_windows (step := 48) (j := 573) (join_windows (step := 24) (j := 1146) batch8226Part013_window27_piece2292 batch8226Part013_window27_piece2293) (join_windows (step := 24) (j := 1147) batch8226Part013_window27_piece2294 batch8226Part013_window27_piece2295))
private theorem batch8226Part013_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 28 = true := Projected.grow batch8226Part013_through26 batch8226Part013_window27
private theorem batch8226Part013_window28_piece2296 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2296=true := by kernel_check_true
private theorem batch8226Part013_window28_piece2297 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2297=true := by kernel_check_true
private theorem batch8226Part013_window28_piece2298 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2298=true := by kernel_check_true
private theorem batch8226Part013_window28_piece2299 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2299=true := by kernel_check_true
private theorem batch8226Part013_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 574 = true :=
  (join_windows (step := 48) (j := 574) (join_windows (step := 24) (j := 1148) batch8226Part013_window28_piece2296 batch8226Part013_window28_piece2297) (join_windows (step := 24) (j := 1149) batch8226Part013_window28_piece2298 batch8226Part013_window28_piece2299))
private theorem batch8226Part013_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 29 = true := Projected.grow batch8226Part013_through27 batch8226Part013_window28
private theorem batch8226Part013_window29_piece2300 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2300=true := by kernel_check_true
private theorem batch8226Part013_window29_piece2301 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2301=true := by kernel_check_true
private theorem batch8226Part013_window29_piece2302 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2302=true := by kernel_check_true
private theorem batch8226Part013_window29_piece2303 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2303=true := by kernel_check_true
private theorem batch8226Part013_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 575 = true :=
  (join_windows (step := 48) (j := 575) (join_windows (step := 24) (j := 1150) batch8226Part013_window29_piece2300 batch8226Part013_window29_piece2301) (join_windows (step := 24) (j := 1151) batch8226Part013_window29_piece2302 batch8226Part013_window29_piece2303))
private theorem batch8226Part013_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 30 = true := Projected.grow batch8226Part013_through28 batch8226Part013_window29
private theorem batch8226Part013_window30_piece2304 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2304=true := by kernel_check_true
private theorem batch8226Part013_window30_piece2305 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2305=true := by kernel_check_true
private theorem batch8226Part013_window30_piece2306 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2306=true := by kernel_check_true
private theorem batch8226Part013_window30_piece2307 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2307=true := by kernel_check_true
private theorem batch8226Part013_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 576 = true :=
  (join_windows (step := 48) (j := 576) (join_windows (step := 24) (j := 1152) batch8226Part013_window30_piece2304 batch8226Part013_window30_piece2305) (join_windows (step := 24) (j := 1153) batch8226Part013_window30_piece2306 batch8226Part013_window30_piece2307))
private theorem batch8226Part013_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 31 = true := Projected.grow batch8226Part013_through29 batch8226Part013_window30
private theorem batch8226Part013_window31_piece2308 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2308=true := by kernel_check_true
private theorem batch8226Part013_window31_piece2309 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2309=true := by kernel_check_true
private theorem batch8226Part013_window31_piece2310 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2310=true := by kernel_check_true
private theorem batch8226Part013_window31_piece2311 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2311=true := by kernel_check_true
private theorem batch8226Part013_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 577 = true :=
  (join_windows (step := 48) (j := 577) (join_windows (step := 24) (j := 1154) batch8226Part013_window31_piece2308 batch8226Part013_window31_piece2309) (join_windows (step := 24) (j := 1155) batch8226Part013_window31_piece2310 batch8226Part013_window31_piece2311))
private theorem batch8226Part013_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 32 = true := Projected.grow batch8226Part013_through30 batch8226Part013_window31
private theorem batch8226Part013_window32_piece2312 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2312=true := by kernel_check_true
private theorem batch8226Part013_window32_piece2313 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2313=true := by kernel_check_true
private theorem batch8226Part013_window32_piece2314 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2314=true := by kernel_check_true
private theorem batch8226Part013_window32_piece2315 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2315=true := by kernel_check_true
private theorem batch8226Part013_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 578 = true :=
  (join_windows (step := 48) (j := 578) (join_windows (step := 24) (j := 1156) batch8226Part013_window32_piece2312 batch8226Part013_window32_piece2313) (join_windows (step := 24) (j := 1157) batch8226Part013_window32_piece2314 batch8226Part013_window32_piece2315))
private theorem batch8226Part013_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 33 = true := Projected.grow batch8226Part013_through31 batch8226Part013_window32
private theorem batch8226Part013_window33_piece2316 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2316=true := by kernel_check_true
private theorem batch8226Part013_window33_piece2317 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2317=true := by kernel_check_true
private theorem batch8226Part013_window33_piece2318 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2318=true := by kernel_check_true
private theorem batch8226Part013_window33_piece2319 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2319=true := by kernel_check_true
private theorem batch8226Part013_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 579 = true :=
  (join_windows (step := 48) (j := 579) (join_windows (step := 24) (j := 1158) batch8226Part013_window33_piece2316 batch8226Part013_window33_piece2317) (join_windows (step := 24) (j := 1159) batch8226Part013_window33_piece2318 batch8226Part013_window33_piece2319))
private theorem batch8226Part013_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 34 = true := Projected.grow batch8226Part013_through32 batch8226Part013_window33
private theorem batch8226Part013_window34_piece2320 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2320=true := by kernel_check_true
private theorem batch8226Part013_window34_piece2321 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2321=true := by kernel_check_true
private theorem batch8226Part013_window34_piece2322 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2322=true := by kernel_check_true
private theorem batch8226Part013_window34_piece2323 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2323=true := by kernel_check_true
private theorem batch8226Part013_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 580 = true :=
  (join_windows (step := 48) (j := 580) (join_windows (step := 24) (j := 1160) batch8226Part013_window34_piece2320 batch8226Part013_window34_piece2321) (join_windows (step := 24) (j := 1161) batch8226Part013_window34_piece2322 batch8226Part013_window34_piece2323))
private theorem batch8226Part013_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 35 = true := Projected.grow batch8226Part013_through33 batch8226Part013_window34
private theorem batch8226Part013_window35_piece2324 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2324=true := by kernel_check_true
private theorem batch8226Part013_window35_piece2325 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2325=true := by kernel_check_true
private theorem batch8226Part013_window35_piece2326 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2326=true := by kernel_check_true
private theorem batch8226Part013_window35_piece2327 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2327=true := by kernel_check_true
private theorem batch8226Part013_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 581 = true :=
  (join_windows (step := 48) (j := 581) (join_windows (step := 24) (j := 1162) batch8226Part013_window35_piece2324 batch8226Part013_window35_piece2325) (join_windows (step := 24) (j := 1163) batch8226Part013_window35_piece2326 batch8226Part013_window35_piece2327))
private theorem batch8226Part013_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 36 = true := Projected.grow batch8226Part013_through34 batch8226Part013_window35
private theorem batch8226Part013_window36_piece2328 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2328=true := by kernel_check_true
private theorem batch8226Part013_window36_piece2329 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2329=true := by kernel_check_true
private theorem batch8226Part013_window36_piece2330 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2330=true := by kernel_check_true
private theorem batch8226Part013_window36_piece2331 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2331=true := by kernel_check_true
private theorem batch8226Part013_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 582 = true :=
  (join_windows (step := 48) (j := 582) (join_windows (step := 24) (j := 1164) batch8226Part013_window36_piece2328 batch8226Part013_window36_piece2329) (join_windows (step := 24) (j := 1165) batch8226Part013_window36_piece2330 batch8226Part013_window36_piece2331))
private theorem batch8226Part013_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 37 = true := Projected.grow batch8226Part013_through35 batch8226Part013_window36
private theorem batch8226Part013_window37_piece2332 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2332=true := by kernel_check_true
private theorem batch8226Part013_window37_piece2333 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2333=true := by kernel_check_true
private theorem batch8226Part013_window37_piece2334 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2334=true := by kernel_check_true
private theorem batch8226Part013_window37_piece2335 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2335=true := by kernel_check_true
private theorem batch8226Part013_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 583 = true :=
  (join_windows (step := 48) (j := 583) (join_windows (step := 24) (j := 1166) batch8226Part013_window37_piece2332 batch8226Part013_window37_piece2333) (join_windows (step := 24) (j := 1167) batch8226Part013_window37_piece2334 batch8226Part013_window37_piece2335))
private theorem batch8226Part013_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 38 = true := Projected.grow batch8226Part013_through36 batch8226Part013_window37
private theorem batch8226Part013_window38_piece2336 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2336=true := by kernel_check_true
private theorem batch8226Part013_window38_piece2337 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2337=true := by kernel_check_true
private theorem batch8226Part013_window38_piece2338 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2338=true := by kernel_check_true
private theorem batch8226Part013_window38_piece2339 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2339=true := by kernel_check_true
private theorem batch8226Part013_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 584 = true :=
  (join_windows (step := 48) (j := 584) (join_windows (step := 24) (j := 1168) batch8226Part013_window38_piece2336 batch8226Part013_window38_piece2337) (join_windows (step := 24) (j := 1169) batch8226Part013_window38_piece2338 batch8226Part013_window38_piece2339))
private theorem batch8226Part013_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 39 = true := Projected.grow batch8226Part013_through37 batch8226Part013_window38
private theorem batch8226Part013_window39_piece2340 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2340=true := by kernel_check_true
private theorem batch8226Part013_window39_piece2341 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2341=true := by kernel_check_true
private theorem batch8226Part013_window39_piece2342 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2342=true := by kernel_check_true
private theorem batch8226Part013_window39_piece2343 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2343=true := by kernel_check_true
private theorem batch8226Part013_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 585 = true :=
  (join_windows (step := 48) (j := 585) (join_windows (step := 24) (j := 1170) batch8226Part013_window39_piece2340 batch8226Part013_window39_piece2341) (join_windows (step := 24) (j := 1171) batch8226Part013_window39_piece2342 batch8226Part013_window39_piece2343))
private theorem batch8226Part013_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 40 = true := Projected.grow batch8226Part013_through38 batch8226Part013_window39
private theorem batch8226Part013_window40_piece2344 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2344=true := by kernel_check_true
private theorem batch8226Part013_window40_piece2345 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2345=true := by kernel_check_true
private theorem batch8226Part013_window40_piece2346 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2346=true := by kernel_check_true
private theorem batch8226Part013_window40_piece2347 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2347=true := by kernel_check_true
private theorem batch8226Part013_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 586 = true :=
  (join_windows (step := 48) (j := 586) (join_windows (step := 24) (j := 1172) batch8226Part013_window40_piece2344 batch8226Part013_window40_piece2345) (join_windows (step := 24) (j := 1173) batch8226Part013_window40_piece2346 batch8226Part013_window40_piece2347))
private theorem batch8226Part013_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 41 = true := Projected.grow batch8226Part013_through39 batch8226Part013_window40
private theorem batch8226Part013_window41_piece2348 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2348=true := by kernel_check_true
private theorem batch8226Part013_window41_piece2349 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2349=true := by kernel_check_true
private theorem batch8226Part013_window41_piece2350 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2350=true := by kernel_check_true
private theorem batch8226Part013_window41_piece2351 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2351=true := by kernel_check_true
private theorem batch8226Part013_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 587 = true :=
  (join_windows (step := 48) (j := 587) (join_windows (step := 24) (j := 1174) batch8226Part013_window41_piece2348 batch8226Part013_window41_piece2349) (join_windows (step := 24) (j := 1175) batch8226Part013_window41_piece2350 batch8226Part013_window41_piece2351))
private theorem batch8226Part013_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 42 = true := Projected.grow batch8226Part013_through40 batch8226Part013_window41
theorem batch8226Part013 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 546 42 = true := batch8226Part013_through41

end Levine.BookPair.IntegerChecks
