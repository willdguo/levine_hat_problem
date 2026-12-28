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


private theorem batch8226Part019_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 0 = true := rfl
private theorem batch8226Part019_window0_piece3192 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3192=true := by kernel_check_true
private theorem batch8226Part019_window0_piece3193 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3193=true := by kernel_check_true
private theorem batch8226Part019_window0_piece3194 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3194=true := by kernel_check_true
private theorem batch8226Part019_window0_piece3195 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3195=true := by kernel_check_true
private theorem batch8226Part019_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 = true :=
  (join_windows (step := 48) (j := 798) (join_windows (step := 24) (j := 1596) batch8226Part019_window0_piece3192 batch8226Part019_window0_piece3193) (join_windows (step := 24) (j := 1597) batch8226Part019_window0_piece3194 batch8226Part019_window0_piece3195))
private theorem batch8226Part019_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 1 = true := Projected.grow batch8226Part019_initial batch8226Part019_window0
private theorem batch8226Part019_window1_piece3196 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3196=true := by kernel_check_true
private theorem batch8226Part019_window1_piece3197 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3197=true := by kernel_check_true
private theorem batch8226Part019_window1_piece3198 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3198=true := by kernel_check_true
private theorem batch8226Part019_window1_piece3199 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3199=true := by kernel_check_true
private theorem batch8226Part019_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 799 = true :=
  (join_windows (step := 48) (j := 799) (join_windows (step := 24) (j := 1598) batch8226Part019_window1_piece3196 batch8226Part019_window1_piece3197) (join_windows (step := 24) (j := 1599) batch8226Part019_window1_piece3198 batch8226Part019_window1_piece3199))
private theorem batch8226Part019_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 2 = true := Projected.grow batch8226Part019_through0 batch8226Part019_window1
private theorem batch8226Part019_window2_piece3200 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3200=true := by kernel_check_true
private theorem batch8226Part019_window2_piece3201 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3201=true := by kernel_check_true
private theorem batch8226Part019_window2_piece3202 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3202=true := by kernel_check_true
private theorem batch8226Part019_window2_piece3203 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3203=true := by kernel_check_true
private theorem batch8226Part019_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 800 = true :=
  (join_windows (step := 48) (j := 800) (join_windows (step := 24) (j := 1600) batch8226Part019_window2_piece3200 batch8226Part019_window2_piece3201) (join_windows (step := 24) (j := 1601) batch8226Part019_window2_piece3202 batch8226Part019_window2_piece3203))
private theorem batch8226Part019_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 3 = true := Projected.grow batch8226Part019_through1 batch8226Part019_window2
private theorem batch8226Part019_window3_piece3204 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3204=true := by kernel_check_true
private theorem batch8226Part019_window3_piece3205 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3205=true := by kernel_check_true
private theorem batch8226Part019_window3_piece3206 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3206=true := by kernel_check_true
private theorem batch8226Part019_window3_piece3207 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3207=true := by kernel_check_true
private theorem batch8226Part019_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 801 = true :=
  (join_windows (step := 48) (j := 801) (join_windows (step := 24) (j := 1602) batch8226Part019_window3_piece3204 batch8226Part019_window3_piece3205) (join_windows (step := 24) (j := 1603) batch8226Part019_window3_piece3206 batch8226Part019_window3_piece3207))
private theorem batch8226Part019_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 4 = true := Projected.grow batch8226Part019_through2 batch8226Part019_window3
private theorem batch8226Part019_window4_piece3208 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3208=true := by kernel_check_true
private theorem batch8226Part019_window4_piece3209 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3209=true := by kernel_check_true
private theorem batch8226Part019_window4_piece3210 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3210=true := by kernel_check_true
private theorem batch8226Part019_window4_piece3211 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3211=true := by kernel_check_true
private theorem batch8226Part019_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 802 = true :=
  (join_windows (step := 48) (j := 802) (join_windows (step := 24) (j := 1604) batch8226Part019_window4_piece3208 batch8226Part019_window4_piece3209) (join_windows (step := 24) (j := 1605) batch8226Part019_window4_piece3210 batch8226Part019_window4_piece3211))
private theorem batch8226Part019_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 5 = true := Projected.grow batch8226Part019_through3 batch8226Part019_window4
private theorem batch8226Part019_window5_piece3212 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3212=true := by kernel_check_true
private theorem batch8226Part019_window5_piece3213 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3213=true := by kernel_check_true
private theorem batch8226Part019_window5_piece3214 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3214=true := by kernel_check_true
private theorem batch8226Part019_window5_piece3215 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3215=true := by kernel_check_true
private theorem batch8226Part019_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 803 = true :=
  (join_windows (step := 48) (j := 803) (join_windows (step := 24) (j := 1606) batch8226Part019_window5_piece3212 batch8226Part019_window5_piece3213) (join_windows (step := 24) (j := 1607) batch8226Part019_window5_piece3214 batch8226Part019_window5_piece3215))
private theorem batch8226Part019_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 6 = true := Projected.grow batch8226Part019_through4 batch8226Part019_window5
private theorem batch8226Part019_window6_piece3216 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3216=true := by kernel_check_true
private theorem batch8226Part019_window6_piece3217 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3217=true := by kernel_check_true
private theorem batch8226Part019_window6_piece3218 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3218=true := by kernel_check_true
private theorem batch8226Part019_window6_piece3219 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3219=true := by kernel_check_true
private theorem batch8226Part019_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 804 = true :=
  (join_windows (step := 48) (j := 804) (join_windows (step := 24) (j := 1608) batch8226Part019_window6_piece3216 batch8226Part019_window6_piece3217) (join_windows (step := 24) (j := 1609) batch8226Part019_window6_piece3218 batch8226Part019_window6_piece3219))
private theorem batch8226Part019_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 7 = true := Projected.grow batch8226Part019_through5 batch8226Part019_window6
private theorem batch8226Part019_window7_piece3220 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3220=true := by kernel_check_true
private theorem batch8226Part019_window7_piece3221 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3221=true := by kernel_check_true
private theorem batch8226Part019_window7_piece3222 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3222=true := by kernel_check_true
private theorem batch8226Part019_window7_piece3223 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3223=true := by kernel_check_true
private theorem batch8226Part019_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 805 = true :=
  (join_windows (step := 48) (j := 805) (join_windows (step := 24) (j := 1610) batch8226Part019_window7_piece3220 batch8226Part019_window7_piece3221) (join_windows (step := 24) (j := 1611) batch8226Part019_window7_piece3222 batch8226Part019_window7_piece3223))
private theorem batch8226Part019_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 8 = true := Projected.grow batch8226Part019_through6 batch8226Part019_window7
private theorem batch8226Part019_window8_piece3224 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3224=true := by kernel_check_true
private theorem batch8226Part019_window8_piece3225 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3225=true := by kernel_check_true
private theorem batch8226Part019_window8_piece3226 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3226=true := by kernel_check_true
private theorem batch8226Part019_window8_piece3227 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3227=true := by kernel_check_true
private theorem batch8226Part019_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 806 = true :=
  (join_windows (step := 48) (j := 806) (join_windows (step := 24) (j := 1612) batch8226Part019_window8_piece3224 batch8226Part019_window8_piece3225) (join_windows (step := 24) (j := 1613) batch8226Part019_window8_piece3226 batch8226Part019_window8_piece3227))
private theorem batch8226Part019_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 9 = true := Projected.grow batch8226Part019_through7 batch8226Part019_window8
private theorem batch8226Part019_window9_piece3228 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3228=true := by kernel_check_true
private theorem batch8226Part019_window9_piece3229 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3229=true := by kernel_check_true
private theorem batch8226Part019_window9_piece3230 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3230=true := by kernel_check_true
private theorem batch8226Part019_window9_piece3231 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3231=true := by kernel_check_true
private theorem batch8226Part019_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 807 = true :=
  (join_windows (step := 48) (j := 807) (join_windows (step := 24) (j := 1614) batch8226Part019_window9_piece3228 batch8226Part019_window9_piece3229) (join_windows (step := 24) (j := 1615) batch8226Part019_window9_piece3230 batch8226Part019_window9_piece3231))
private theorem batch8226Part019_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 10 = true := Projected.grow batch8226Part019_through8 batch8226Part019_window9
private theorem batch8226Part019_window10_piece3232 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3232=true := by kernel_check_true
private theorem batch8226Part019_window10_piece3233 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3233=true := by kernel_check_true
private theorem batch8226Part019_window10_piece3234 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3234=true := by kernel_check_true
private theorem batch8226Part019_window10_piece3235 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3235=true := by kernel_check_true
private theorem batch8226Part019_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 808 = true :=
  (join_windows (step := 48) (j := 808) (join_windows (step := 24) (j := 1616) batch8226Part019_window10_piece3232 batch8226Part019_window10_piece3233) (join_windows (step := 24) (j := 1617) batch8226Part019_window10_piece3234 batch8226Part019_window10_piece3235))
private theorem batch8226Part019_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 11 = true := Projected.grow batch8226Part019_through9 batch8226Part019_window10
private theorem batch8226Part019_window11_piece3236 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3236=true := by kernel_check_true
private theorem batch8226Part019_window11_piece3237 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3237=true := by kernel_check_true
private theorem batch8226Part019_window11_piece3238 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3238=true := by kernel_check_true
private theorem batch8226Part019_window11_piece3239 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3239=true := by kernel_check_true
private theorem batch8226Part019_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 809 = true :=
  (join_windows (step := 48) (j := 809) (join_windows (step := 24) (j := 1618) batch8226Part019_window11_piece3236 batch8226Part019_window11_piece3237) (join_windows (step := 24) (j := 1619) batch8226Part019_window11_piece3238 batch8226Part019_window11_piece3239))
private theorem batch8226Part019_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 12 = true := Projected.grow batch8226Part019_through10 batch8226Part019_window11
private theorem batch8226Part019_window12_piece3240 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3240=true := by kernel_check_true
private theorem batch8226Part019_window12_piece3241 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3241=true := by kernel_check_true
private theorem batch8226Part019_window12_piece3242 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3242=true := by kernel_check_true
private theorem batch8226Part019_window12_piece3243 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3243=true := by kernel_check_true
private theorem batch8226Part019_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 810 = true :=
  (join_windows (step := 48) (j := 810) (join_windows (step := 24) (j := 1620) batch8226Part019_window12_piece3240 batch8226Part019_window12_piece3241) (join_windows (step := 24) (j := 1621) batch8226Part019_window12_piece3242 batch8226Part019_window12_piece3243))
private theorem batch8226Part019_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 13 = true := Projected.grow batch8226Part019_through11 batch8226Part019_window12
private theorem batch8226Part019_window13_piece3244 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3244=true := by kernel_check_true
private theorem batch8226Part019_window13_piece3245 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3245=true := by kernel_check_true
private theorem batch8226Part019_window13_piece3246 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3246=true := by kernel_check_true
private theorem batch8226Part019_window13_piece3247 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3247=true := by kernel_check_true
private theorem batch8226Part019_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 811 = true :=
  (join_windows (step := 48) (j := 811) (join_windows (step := 24) (j := 1622) batch8226Part019_window13_piece3244 batch8226Part019_window13_piece3245) (join_windows (step := 24) (j := 1623) batch8226Part019_window13_piece3246 batch8226Part019_window13_piece3247))
private theorem batch8226Part019_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 14 = true := Projected.grow batch8226Part019_through12 batch8226Part019_window13
private theorem batch8226Part019_window14_piece3248 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3248=true := by kernel_check_true
private theorem batch8226Part019_window14_piece3249 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3249=true := by kernel_check_true
private theorem batch8226Part019_window14_piece3250 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3250=true := by kernel_check_true
private theorem batch8226Part019_window14_piece3251 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3251=true := by kernel_check_true
private theorem batch8226Part019_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 812 = true :=
  (join_windows (step := 48) (j := 812) (join_windows (step := 24) (j := 1624) batch8226Part019_window14_piece3248 batch8226Part019_window14_piece3249) (join_windows (step := 24) (j := 1625) batch8226Part019_window14_piece3250 batch8226Part019_window14_piece3251))
private theorem batch8226Part019_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 15 = true := Projected.grow batch8226Part019_through13 batch8226Part019_window14
private theorem batch8226Part019_window15_piece3252 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3252=true := by kernel_check_true
private theorem batch8226Part019_window15_piece3253 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3253=true := by kernel_check_true
private theorem batch8226Part019_window15_piece3254 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3254=true := by kernel_check_true
private theorem batch8226Part019_window15_piece3255 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3255=true := by kernel_check_true
private theorem batch8226Part019_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 813 = true :=
  (join_windows (step := 48) (j := 813) (join_windows (step := 24) (j := 1626) batch8226Part019_window15_piece3252 batch8226Part019_window15_piece3253) (join_windows (step := 24) (j := 1627) batch8226Part019_window15_piece3254 batch8226Part019_window15_piece3255))
private theorem batch8226Part019_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 16 = true := Projected.grow batch8226Part019_through14 batch8226Part019_window15
private theorem batch8226Part019_window16_piece3256 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3256=true := by kernel_check_true
private theorem batch8226Part019_window16_piece3257 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3257=true := by kernel_check_true
private theorem batch8226Part019_window16_piece3258 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3258=true := by kernel_check_true
private theorem batch8226Part019_window16_piece3259 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3259=true := by kernel_check_true
private theorem batch8226Part019_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 814 = true :=
  (join_windows (step := 48) (j := 814) (join_windows (step := 24) (j := 1628) batch8226Part019_window16_piece3256 batch8226Part019_window16_piece3257) (join_windows (step := 24) (j := 1629) batch8226Part019_window16_piece3258 batch8226Part019_window16_piece3259))
private theorem batch8226Part019_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 17 = true := Projected.grow batch8226Part019_through15 batch8226Part019_window16
private theorem batch8226Part019_window17_piece3260 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3260=true := by kernel_check_true
private theorem batch8226Part019_window17_piece3261 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3261=true := by kernel_check_true
private theorem batch8226Part019_window17_piece3262 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3262=true := by kernel_check_true
private theorem batch8226Part019_window17_piece3263 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3263=true := by kernel_check_true
private theorem batch8226Part019_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 815 = true :=
  (join_windows (step := 48) (j := 815) (join_windows (step := 24) (j := 1630) batch8226Part019_window17_piece3260 batch8226Part019_window17_piece3261) (join_windows (step := 24) (j := 1631) batch8226Part019_window17_piece3262 batch8226Part019_window17_piece3263))
private theorem batch8226Part019_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 18 = true := Projected.grow batch8226Part019_through16 batch8226Part019_window17
private theorem batch8226Part019_window18_piece3264 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3264=true := by kernel_check_true
private theorem batch8226Part019_window18_piece3265 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3265=true := by kernel_check_true
private theorem batch8226Part019_window18_piece3266 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3266=true := by kernel_check_true
private theorem batch8226Part019_window18_piece3267 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3267=true := by kernel_check_true
private theorem batch8226Part019_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 816 = true :=
  (join_windows (step := 48) (j := 816) (join_windows (step := 24) (j := 1632) batch8226Part019_window18_piece3264 batch8226Part019_window18_piece3265) (join_windows (step := 24) (j := 1633) batch8226Part019_window18_piece3266 batch8226Part019_window18_piece3267))
private theorem batch8226Part019_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 19 = true := Projected.grow batch8226Part019_through17 batch8226Part019_window18
private theorem batch8226Part019_window19_piece3268 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3268=true := by kernel_check_true
private theorem batch8226Part019_window19_piece3269 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3269=true := by kernel_check_true
private theorem batch8226Part019_window19_piece3270 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3270=true := by kernel_check_true
private theorem batch8226Part019_window19_piece3271 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3271=true := by kernel_check_true
private theorem batch8226Part019_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 817 = true :=
  (join_windows (step := 48) (j := 817) (join_windows (step := 24) (j := 1634) batch8226Part019_window19_piece3268 batch8226Part019_window19_piece3269) (join_windows (step := 24) (j := 1635) batch8226Part019_window19_piece3270 batch8226Part019_window19_piece3271))
private theorem batch8226Part019_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 20 = true := Projected.grow batch8226Part019_through18 batch8226Part019_window19
private theorem batch8226Part019_window20_piece3272 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3272=true := by kernel_check_true
private theorem batch8226Part019_window20_piece3273 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3273=true := by kernel_check_true
private theorem batch8226Part019_window20_piece3274 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3274=true := by kernel_check_true
private theorem batch8226Part019_window20_piece3275 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3275=true := by kernel_check_true
private theorem batch8226Part019_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 818 = true :=
  (join_windows (step := 48) (j := 818) (join_windows (step := 24) (j := 1636) batch8226Part019_window20_piece3272 batch8226Part019_window20_piece3273) (join_windows (step := 24) (j := 1637) batch8226Part019_window20_piece3274 batch8226Part019_window20_piece3275))
private theorem batch8226Part019_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 21 = true := Projected.grow batch8226Part019_through19 batch8226Part019_window20
private theorem batch8226Part019_window21_piece3276 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3276=true := by kernel_check_true
private theorem batch8226Part019_window21_piece3277 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3277=true := by kernel_check_true
private theorem batch8226Part019_window21_piece3278 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3278=true := by kernel_check_true
private theorem batch8226Part019_window21_piece3279 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3279=true := by kernel_check_true
private theorem batch8226Part019_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 819 = true :=
  (join_windows (step := 48) (j := 819) (join_windows (step := 24) (j := 1638) batch8226Part019_window21_piece3276 batch8226Part019_window21_piece3277) (join_windows (step := 24) (j := 1639) batch8226Part019_window21_piece3278 batch8226Part019_window21_piece3279))
private theorem batch8226Part019_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 22 = true := Projected.grow batch8226Part019_through20 batch8226Part019_window21
private theorem batch8226Part019_window22_piece3280 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3280=true := by kernel_check_true
private theorem batch8226Part019_window22_piece3281 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3281=true := by kernel_check_true
private theorem batch8226Part019_window22_piece3282 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3282=true := by kernel_check_true
private theorem batch8226Part019_window22_piece3283 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3283=true := by kernel_check_true
private theorem batch8226Part019_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 820 = true :=
  (join_windows (step := 48) (j := 820) (join_windows (step := 24) (j := 1640) batch8226Part019_window22_piece3280 batch8226Part019_window22_piece3281) (join_windows (step := 24) (j := 1641) batch8226Part019_window22_piece3282 batch8226Part019_window22_piece3283))
private theorem batch8226Part019_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 23 = true := Projected.grow batch8226Part019_through21 batch8226Part019_window22
private theorem batch8226Part019_window23_piece3284 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3284=true := by kernel_check_true
private theorem batch8226Part019_window23_piece3285 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3285=true := by kernel_check_true
private theorem batch8226Part019_window23_piece3286 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3286=true := by kernel_check_true
private theorem batch8226Part019_window23_piece3287 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3287=true := by kernel_check_true
private theorem batch8226Part019_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 821 = true :=
  (join_windows (step := 48) (j := 821) (join_windows (step := 24) (j := 1642) batch8226Part019_window23_piece3284 batch8226Part019_window23_piece3285) (join_windows (step := 24) (j := 1643) batch8226Part019_window23_piece3286 batch8226Part019_window23_piece3287))
private theorem batch8226Part019_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 24 = true := Projected.grow batch8226Part019_through22 batch8226Part019_window23
private theorem batch8226Part019_window24_piece3288 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3288=true := by kernel_check_true
private theorem batch8226Part019_window24_piece3289 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3289=true := by kernel_check_true
private theorem batch8226Part019_window24_piece3290 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3290=true := by kernel_check_true
private theorem batch8226Part019_window24_piece3291 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3291=true := by kernel_check_true
private theorem batch8226Part019_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 822 = true :=
  (join_windows (step := 48) (j := 822) (join_windows (step := 24) (j := 1644) batch8226Part019_window24_piece3288 batch8226Part019_window24_piece3289) (join_windows (step := 24) (j := 1645) batch8226Part019_window24_piece3290 batch8226Part019_window24_piece3291))
private theorem batch8226Part019_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 25 = true := Projected.grow batch8226Part019_through23 batch8226Part019_window24
private theorem batch8226Part019_window25_piece3292 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3292=true := by kernel_check_true
private theorem batch8226Part019_window25_piece3293 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3293=true := by kernel_check_true
private theorem batch8226Part019_window25_piece3294 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3294=true := by kernel_check_true
private theorem batch8226Part019_window25_piece3295 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3295=true := by kernel_check_true
private theorem batch8226Part019_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 823 = true :=
  (join_windows (step := 48) (j := 823) (join_windows (step := 24) (j := 1646) batch8226Part019_window25_piece3292 batch8226Part019_window25_piece3293) (join_windows (step := 24) (j := 1647) batch8226Part019_window25_piece3294 batch8226Part019_window25_piece3295))
private theorem batch8226Part019_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 26 = true := Projected.grow batch8226Part019_through24 batch8226Part019_window25
private theorem batch8226Part019_window26_piece3296 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3296=true := by kernel_check_true
private theorem batch8226Part019_window26_piece3297 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3297=true := by kernel_check_true
private theorem batch8226Part019_window26_piece3298 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3298=true := by kernel_check_true
private theorem batch8226Part019_window26_piece3299 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3299=true := by kernel_check_true
private theorem batch8226Part019_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 824 = true :=
  (join_windows (step := 48) (j := 824) (join_windows (step := 24) (j := 1648) batch8226Part019_window26_piece3296 batch8226Part019_window26_piece3297) (join_windows (step := 24) (j := 1649) batch8226Part019_window26_piece3298 batch8226Part019_window26_piece3299))
private theorem batch8226Part019_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 27 = true := Projected.grow batch8226Part019_through25 batch8226Part019_window26
private theorem batch8226Part019_window27_piece3300 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3300=true := by kernel_check_true
private theorem batch8226Part019_window27_piece3301 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3301=true := by kernel_check_true
private theorem batch8226Part019_window27_piece3302 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3302=true := by kernel_check_true
private theorem batch8226Part019_window27_piece3303 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3303=true := by kernel_check_true
private theorem batch8226Part019_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 825 = true :=
  (join_windows (step := 48) (j := 825) (join_windows (step := 24) (j := 1650) batch8226Part019_window27_piece3300 batch8226Part019_window27_piece3301) (join_windows (step := 24) (j := 1651) batch8226Part019_window27_piece3302 batch8226Part019_window27_piece3303))
private theorem batch8226Part019_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 28 = true := Projected.grow batch8226Part019_through26 batch8226Part019_window27
private theorem batch8226Part019_window28_piece3304 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3304=true := by kernel_check_true
private theorem batch8226Part019_window28_piece3305 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3305=true := by kernel_check_true
private theorem batch8226Part019_window28_piece3306 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3306=true := by kernel_check_true
private theorem batch8226Part019_window28_piece3307 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3307=true := by kernel_check_true
private theorem batch8226Part019_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 826 = true :=
  (join_windows (step := 48) (j := 826) (join_windows (step := 24) (j := 1652) batch8226Part019_window28_piece3304 batch8226Part019_window28_piece3305) (join_windows (step := 24) (j := 1653) batch8226Part019_window28_piece3306 batch8226Part019_window28_piece3307))
private theorem batch8226Part019_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 29 = true := Projected.grow batch8226Part019_through27 batch8226Part019_window28
private theorem batch8226Part019_window29_piece3308 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3308=true := by kernel_check_true
private theorem batch8226Part019_window29_piece3309 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3309=true := by kernel_check_true
private theorem batch8226Part019_window29_piece3310 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3310=true := by kernel_check_true
private theorem batch8226Part019_window29_piece3311 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3311=true := by kernel_check_true
private theorem batch8226Part019_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 827 = true :=
  (join_windows (step := 48) (j := 827) (join_windows (step := 24) (j := 1654) batch8226Part019_window29_piece3308 batch8226Part019_window29_piece3309) (join_windows (step := 24) (j := 1655) batch8226Part019_window29_piece3310 batch8226Part019_window29_piece3311))
private theorem batch8226Part019_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 30 = true := Projected.grow batch8226Part019_through28 batch8226Part019_window29
private theorem batch8226Part019_window30_piece3312 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3312=true := by kernel_check_true
private theorem batch8226Part019_window30_piece3313 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3313=true := by kernel_check_true
private theorem batch8226Part019_window30_piece3314 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3314=true := by kernel_check_true
private theorem batch8226Part019_window30_piece3315 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3315=true := by kernel_check_true
private theorem batch8226Part019_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 828 = true :=
  (join_windows (step := 48) (j := 828) (join_windows (step := 24) (j := 1656) batch8226Part019_window30_piece3312 batch8226Part019_window30_piece3313) (join_windows (step := 24) (j := 1657) batch8226Part019_window30_piece3314 batch8226Part019_window30_piece3315))
private theorem batch8226Part019_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 31 = true := Projected.grow batch8226Part019_through29 batch8226Part019_window30
private theorem batch8226Part019_window31_piece3316 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3316=true := by kernel_check_true
private theorem batch8226Part019_window31_piece3317 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3317=true := by kernel_check_true
private theorem batch8226Part019_window31_piece3318 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3318=true := by kernel_check_true
private theorem batch8226Part019_window31_piece3319 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3319=true := by kernel_check_true
private theorem batch8226Part019_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 829 = true :=
  (join_windows (step := 48) (j := 829) (join_windows (step := 24) (j := 1658) batch8226Part019_window31_piece3316 batch8226Part019_window31_piece3317) (join_windows (step := 24) (j := 1659) batch8226Part019_window31_piece3318 batch8226Part019_window31_piece3319))
private theorem batch8226Part019_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 32 = true := Projected.grow batch8226Part019_through30 batch8226Part019_window31
private theorem batch8226Part019_window32_piece3320 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3320=true := by kernel_check_true
private theorem batch8226Part019_window32_piece3321 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3321=true := by kernel_check_true
private theorem batch8226Part019_window32_piece3322 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3322=true := by kernel_check_true
private theorem batch8226Part019_window32_piece3323 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3323=true := by kernel_check_true
private theorem batch8226Part019_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 830 = true :=
  (join_windows (step := 48) (j := 830) (join_windows (step := 24) (j := 1660) batch8226Part019_window32_piece3320 batch8226Part019_window32_piece3321) (join_windows (step := 24) (j := 1661) batch8226Part019_window32_piece3322 batch8226Part019_window32_piece3323))
private theorem batch8226Part019_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 33 = true := Projected.grow batch8226Part019_through31 batch8226Part019_window32
private theorem batch8226Part019_window33_piece3324 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3324=true := by kernel_check_true
private theorem batch8226Part019_window33_piece3325 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3325=true := by kernel_check_true
private theorem batch8226Part019_window33_piece3326 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3326=true := by kernel_check_true
private theorem batch8226Part019_window33_piece3327 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3327=true := by kernel_check_true
private theorem batch8226Part019_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 831 = true :=
  (join_windows (step := 48) (j := 831) (join_windows (step := 24) (j := 1662) batch8226Part019_window33_piece3324 batch8226Part019_window33_piece3325) (join_windows (step := 24) (j := 1663) batch8226Part019_window33_piece3326 batch8226Part019_window33_piece3327))
private theorem batch8226Part019_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 34 = true := Projected.grow batch8226Part019_through32 batch8226Part019_window33
private theorem batch8226Part019_window34_piece3328 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3328=true := by kernel_check_true
private theorem batch8226Part019_window34_piece3329 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3329=true := by kernel_check_true
private theorem batch8226Part019_window34_piece3330 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3330=true := by kernel_check_true
private theorem batch8226Part019_window34_piece3331 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3331=true := by kernel_check_true
private theorem batch8226Part019_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 832 = true :=
  (join_windows (step := 48) (j := 832) (join_windows (step := 24) (j := 1664) batch8226Part019_window34_piece3328 batch8226Part019_window34_piece3329) (join_windows (step := 24) (j := 1665) batch8226Part019_window34_piece3330 batch8226Part019_window34_piece3331))
private theorem batch8226Part019_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 35 = true := Projected.grow batch8226Part019_through33 batch8226Part019_window34
private theorem batch8226Part019_window35_piece3332 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3332=true := by kernel_check_true
private theorem batch8226Part019_window35_piece3333 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3333=true := by kernel_check_true
private theorem batch8226Part019_window35_piece3334 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3334=true := by kernel_check_true
private theorem batch8226Part019_window35_piece3335 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3335=true := by kernel_check_true
private theorem batch8226Part019_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 833 = true :=
  (join_windows (step := 48) (j := 833) (join_windows (step := 24) (j := 1666) batch8226Part019_window35_piece3332 batch8226Part019_window35_piece3333) (join_windows (step := 24) (j := 1667) batch8226Part019_window35_piece3334 batch8226Part019_window35_piece3335))
private theorem batch8226Part019_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 36 = true := Projected.grow batch8226Part019_through34 batch8226Part019_window35
private theorem batch8226Part019_window36_piece3336 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3336=true := by kernel_check_true
private theorem batch8226Part019_window36_piece3337 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3337=true := by kernel_check_true
private theorem batch8226Part019_window36_piece3338 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3338=true := by kernel_check_true
private theorem batch8226Part019_window36_piece3339 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3339=true := by kernel_check_true
private theorem batch8226Part019_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 834 = true :=
  (join_windows (step := 48) (j := 834) (join_windows (step := 24) (j := 1668) batch8226Part019_window36_piece3336 batch8226Part019_window36_piece3337) (join_windows (step := 24) (j := 1669) batch8226Part019_window36_piece3338 batch8226Part019_window36_piece3339))
private theorem batch8226Part019_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 37 = true := Projected.grow batch8226Part019_through35 batch8226Part019_window36
private theorem batch8226Part019_window37_piece3340 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3340=true := by kernel_check_true
private theorem batch8226Part019_window37_piece3341 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3341=true := by kernel_check_true
private theorem batch8226Part019_window37_piece3342 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3342=true := by kernel_check_true
private theorem batch8226Part019_window37_piece3343 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3343=true := by kernel_check_true
private theorem batch8226Part019_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 835 = true :=
  (join_windows (step := 48) (j := 835) (join_windows (step := 24) (j := 1670) batch8226Part019_window37_piece3340 batch8226Part019_window37_piece3341) (join_windows (step := 24) (j := 1671) batch8226Part019_window37_piece3342 batch8226Part019_window37_piece3343))
private theorem batch8226Part019_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 38 = true := Projected.grow batch8226Part019_through36 batch8226Part019_window37
private theorem batch8226Part019_window38_piece3344 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3344=true := by kernel_check_true
private theorem batch8226Part019_window38_piece3345 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3345=true := by kernel_check_true
private theorem batch8226Part019_window38_piece3346 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3346=true := by kernel_check_true
private theorem batch8226Part019_window38_piece3347 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3347=true := by kernel_check_true
private theorem batch8226Part019_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 836 = true :=
  (join_windows (step := 48) (j := 836) (join_windows (step := 24) (j := 1672) batch8226Part019_window38_piece3344 batch8226Part019_window38_piece3345) (join_windows (step := 24) (j := 1673) batch8226Part019_window38_piece3346 batch8226Part019_window38_piece3347))
private theorem batch8226Part019_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 39 = true := Projected.grow batch8226Part019_through37 batch8226Part019_window38
private theorem batch8226Part019_window39_piece3348 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3348=true := by kernel_check_true
private theorem batch8226Part019_window39_piece3349 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3349=true := by kernel_check_true
private theorem batch8226Part019_window39_piece3350 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3350=true := by kernel_check_true
private theorem batch8226Part019_window39_piece3351 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3351=true := by kernel_check_true
private theorem batch8226Part019_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 837 = true :=
  (join_windows (step := 48) (j := 837) (join_windows (step := 24) (j := 1674) batch8226Part019_window39_piece3348 batch8226Part019_window39_piece3349) (join_windows (step := 24) (j := 1675) batch8226Part019_window39_piece3350 batch8226Part019_window39_piece3351))
private theorem batch8226Part019_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 40 = true := Projected.grow batch8226Part019_through38 batch8226Part019_window39
private theorem batch8226Part019_window40_piece3352 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3352=true := by kernel_check_true
private theorem batch8226Part019_window40_piece3353 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3353=true := by kernel_check_true
private theorem batch8226Part019_window40_piece3354 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3354=true := by kernel_check_true
private theorem batch8226Part019_window40_piece3355 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3355=true := by kernel_check_true
private theorem batch8226Part019_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 838 = true :=
  (join_windows (step := 48) (j := 838) (join_windows (step := 24) (j := 1676) batch8226Part019_window40_piece3352 batch8226Part019_window40_piece3353) (join_windows (step := 24) (j := 1677) batch8226Part019_window40_piece3354 batch8226Part019_window40_piece3355))
private theorem batch8226Part019_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 41 = true := Projected.grow batch8226Part019_through39 batch8226Part019_window40
private theorem batch8226Part019_window41_piece3356 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3356=true := by kernel_check_true
private theorem batch8226Part019_window41_piece3357 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3357=true := by kernel_check_true
private theorem batch8226Part019_window41_piece3358 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3358=true := by kernel_check_true
private theorem batch8226Part019_window41_piece3359 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3359=true := by kernel_check_true
private theorem batch8226Part019_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 839 = true :=
  (join_windows (step := 48) (j := 839) (join_windows (step := 24) (j := 1678) batch8226Part019_window41_piece3356 batch8226Part019_window41_piece3357) (join_windows (step := 24) (j := 1679) batch8226Part019_window41_piece3358 batch8226Part019_window41_piece3359))
private theorem batch8226Part019_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 42 = true := Projected.grow batch8226Part019_through40 batch8226Part019_window41
theorem batch8226Part019 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 798 42 = true := batch8226Part019_through41

end Levine.BookPair.IntegerChecks
