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


private theorem batch8226Part025_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 0 = true := rfl
private theorem batch8226Part025_window0_piece4200 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4200=true := by kernel_check_true
private theorem batch8226Part025_window0_piece4201 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4201=true := by kernel_check_true
private theorem batch8226Part025_window0_piece4202 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4202=true := by kernel_check_true
private theorem batch8226Part025_window0_piece4203 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4203=true := by kernel_check_true
private theorem batch8226Part025_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 = true :=
  (join_windows (step := 48) (j := 1050) (join_windows (step := 24) (j := 2100) batch8226Part025_window0_piece4200 batch8226Part025_window0_piece4201) (join_windows (step := 24) (j := 2101) batch8226Part025_window0_piece4202 batch8226Part025_window0_piece4203))
private theorem batch8226Part025_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 1 = true := Projected.grow batch8226Part025_initial batch8226Part025_window0
private theorem batch8226Part025_window1_piece4204 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4204=true := by kernel_check_true
private theorem batch8226Part025_window1_piece4205 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4205=true := by kernel_check_true
private theorem batch8226Part025_window1_piece4206 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4206=true := by kernel_check_true
private theorem batch8226Part025_window1_piece4207 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4207=true := by kernel_check_true
private theorem batch8226Part025_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1051 = true :=
  (join_windows (step := 48) (j := 1051) (join_windows (step := 24) (j := 2102) batch8226Part025_window1_piece4204 batch8226Part025_window1_piece4205) (join_windows (step := 24) (j := 2103) batch8226Part025_window1_piece4206 batch8226Part025_window1_piece4207))
private theorem batch8226Part025_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 2 = true := Projected.grow batch8226Part025_through0 batch8226Part025_window1
private theorem batch8226Part025_window2_piece4208 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4208=true := by kernel_check_true
private theorem batch8226Part025_window2_piece4209 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4209=true := by kernel_check_true
private theorem batch8226Part025_window2_piece4210 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4210=true := by kernel_check_true
private theorem batch8226Part025_window2_piece4211 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4211=true := by kernel_check_true
private theorem batch8226Part025_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1052 = true :=
  (join_windows (step := 48) (j := 1052) (join_windows (step := 24) (j := 2104) batch8226Part025_window2_piece4208 batch8226Part025_window2_piece4209) (join_windows (step := 24) (j := 2105) batch8226Part025_window2_piece4210 batch8226Part025_window2_piece4211))
private theorem batch8226Part025_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 3 = true := Projected.grow batch8226Part025_through1 batch8226Part025_window2
private theorem batch8226Part025_window3_piece4212 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4212=true := by kernel_check_true
private theorem batch8226Part025_window3_piece4213 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4213=true := by kernel_check_true
private theorem batch8226Part025_window3_piece4214 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4214=true := by kernel_check_true
private theorem batch8226Part025_window3_piece4215 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4215=true := by kernel_check_true
private theorem batch8226Part025_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1053 = true :=
  (join_windows (step := 48) (j := 1053) (join_windows (step := 24) (j := 2106) batch8226Part025_window3_piece4212 batch8226Part025_window3_piece4213) (join_windows (step := 24) (j := 2107) batch8226Part025_window3_piece4214 batch8226Part025_window3_piece4215))
private theorem batch8226Part025_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 4 = true := Projected.grow batch8226Part025_through2 batch8226Part025_window3
private theorem batch8226Part025_window4_piece4216 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4216=true := by kernel_check_true
private theorem batch8226Part025_window4_piece4217 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4217=true := by kernel_check_true
private theorem batch8226Part025_window4_piece4218 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4218=true := by kernel_check_true
private theorem batch8226Part025_window4_piece4219 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4219=true := by kernel_check_true
private theorem batch8226Part025_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1054 = true :=
  (join_windows (step := 48) (j := 1054) (join_windows (step := 24) (j := 2108) batch8226Part025_window4_piece4216 batch8226Part025_window4_piece4217) (join_windows (step := 24) (j := 2109) batch8226Part025_window4_piece4218 batch8226Part025_window4_piece4219))
private theorem batch8226Part025_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 5 = true := Projected.grow batch8226Part025_through3 batch8226Part025_window4
private theorem batch8226Part025_window5_piece4220 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4220=true := by kernel_check_true
private theorem batch8226Part025_window5_piece4221 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4221=true := by kernel_check_true
private theorem batch8226Part025_window5_piece4222 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4222=true := by kernel_check_true
private theorem batch8226Part025_window5_piece4223 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4223=true := by kernel_check_true
private theorem batch8226Part025_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1055 = true :=
  (join_windows (step := 48) (j := 1055) (join_windows (step := 24) (j := 2110) batch8226Part025_window5_piece4220 batch8226Part025_window5_piece4221) (join_windows (step := 24) (j := 2111) batch8226Part025_window5_piece4222 batch8226Part025_window5_piece4223))
private theorem batch8226Part025_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 6 = true := Projected.grow batch8226Part025_through4 batch8226Part025_window5
private theorem batch8226Part025_window6_piece4224 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4224=true := by kernel_check_true
private theorem batch8226Part025_window6_piece4225 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4225=true := by kernel_check_true
private theorem batch8226Part025_window6_piece4226 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4226=true := by kernel_check_true
private theorem batch8226Part025_window6_piece4227 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4227=true := by kernel_check_true
private theorem batch8226Part025_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1056 = true :=
  (join_windows (step := 48) (j := 1056) (join_windows (step := 24) (j := 2112) batch8226Part025_window6_piece4224 batch8226Part025_window6_piece4225) (join_windows (step := 24) (j := 2113) batch8226Part025_window6_piece4226 batch8226Part025_window6_piece4227))
private theorem batch8226Part025_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 7 = true := Projected.grow batch8226Part025_through5 batch8226Part025_window6
private theorem batch8226Part025_window7_piece4228 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4228=true := by kernel_check_true
private theorem batch8226Part025_window7_piece4229 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4229=true := by kernel_check_true
private theorem batch8226Part025_window7_piece4230 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4230=true := by kernel_check_true
private theorem batch8226Part025_window7_piece4231 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4231=true := by kernel_check_true
private theorem batch8226Part025_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1057 = true :=
  (join_windows (step := 48) (j := 1057) (join_windows (step := 24) (j := 2114) batch8226Part025_window7_piece4228 batch8226Part025_window7_piece4229) (join_windows (step := 24) (j := 2115) batch8226Part025_window7_piece4230 batch8226Part025_window7_piece4231))
private theorem batch8226Part025_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 8 = true := Projected.grow batch8226Part025_through6 batch8226Part025_window7
private theorem batch8226Part025_window8_piece4232 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4232=true := by kernel_check_true
private theorem batch8226Part025_window8_piece4233 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4233=true := by kernel_check_true
private theorem batch8226Part025_window8_piece4234 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4234=true := by kernel_check_true
private theorem batch8226Part025_window8_piece4235 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4235=true := by kernel_check_true
private theorem batch8226Part025_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1058 = true :=
  (join_windows (step := 48) (j := 1058) (join_windows (step := 24) (j := 2116) batch8226Part025_window8_piece4232 batch8226Part025_window8_piece4233) (join_windows (step := 24) (j := 2117) batch8226Part025_window8_piece4234 batch8226Part025_window8_piece4235))
private theorem batch8226Part025_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 9 = true := Projected.grow batch8226Part025_through7 batch8226Part025_window8
private theorem batch8226Part025_window9_piece4236 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4236=true := by kernel_check_true
private theorem batch8226Part025_window9_piece4237 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4237=true := by kernel_check_true
private theorem batch8226Part025_window9_piece4238 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4238=true := by kernel_check_true
private theorem batch8226Part025_window9_piece4239 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4239=true := by kernel_check_true
private theorem batch8226Part025_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1059 = true :=
  (join_windows (step := 48) (j := 1059) (join_windows (step := 24) (j := 2118) batch8226Part025_window9_piece4236 batch8226Part025_window9_piece4237) (join_windows (step := 24) (j := 2119) batch8226Part025_window9_piece4238 batch8226Part025_window9_piece4239))
private theorem batch8226Part025_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 10 = true := Projected.grow batch8226Part025_through8 batch8226Part025_window9
private theorem batch8226Part025_window10_piece4240 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4240=true := by kernel_check_true
private theorem batch8226Part025_window10_piece4241 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4241=true := by kernel_check_true
private theorem batch8226Part025_window10_piece4242 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4242=true := by kernel_check_true
private theorem batch8226Part025_window10_piece4243 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4243=true := by kernel_check_true
private theorem batch8226Part025_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1060 = true :=
  (join_windows (step := 48) (j := 1060) (join_windows (step := 24) (j := 2120) batch8226Part025_window10_piece4240 batch8226Part025_window10_piece4241) (join_windows (step := 24) (j := 2121) batch8226Part025_window10_piece4242 batch8226Part025_window10_piece4243))
private theorem batch8226Part025_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 11 = true := Projected.grow batch8226Part025_through9 batch8226Part025_window10
private theorem batch8226Part025_window11_piece4244 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4244=true := by kernel_check_true
private theorem batch8226Part025_window11_piece4245 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4245=true := by kernel_check_true
private theorem batch8226Part025_window11_piece4246 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4246=true := by kernel_check_true
private theorem batch8226Part025_window11_piece4247 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4247=true := by kernel_check_true
private theorem batch8226Part025_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1061 = true :=
  (join_windows (step := 48) (j := 1061) (join_windows (step := 24) (j := 2122) batch8226Part025_window11_piece4244 batch8226Part025_window11_piece4245) (join_windows (step := 24) (j := 2123) batch8226Part025_window11_piece4246 batch8226Part025_window11_piece4247))
private theorem batch8226Part025_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 12 = true := Projected.grow batch8226Part025_through10 batch8226Part025_window11
private theorem batch8226Part025_window12_piece4248 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4248=true := by kernel_check_true
private theorem batch8226Part025_window12_piece4249 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4249=true := by kernel_check_true
private theorem batch8226Part025_window12_piece4250 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4250=true := by kernel_check_true
private theorem batch8226Part025_window12_piece4251 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4251=true := by kernel_check_true
private theorem batch8226Part025_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1062 = true :=
  (join_windows (step := 48) (j := 1062) (join_windows (step := 24) (j := 2124) batch8226Part025_window12_piece4248 batch8226Part025_window12_piece4249) (join_windows (step := 24) (j := 2125) batch8226Part025_window12_piece4250 batch8226Part025_window12_piece4251))
private theorem batch8226Part025_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 13 = true := Projected.grow batch8226Part025_through11 batch8226Part025_window12
private theorem batch8226Part025_window13_piece4252 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4252=true := by kernel_check_true
private theorem batch8226Part025_window13_piece4253 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4253=true := by kernel_check_true
private theorem batch8226Part025_window13_piece4254 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4254=true := by kernel_check_true
private theorem batch8226Part025_window13_piece4255 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4255=true := by kernel_check_true
private theorem batch8226Part025_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1063 = true :=
  (join_windows (step := 48) (j := 1063) (join_windows (step := 24) (j := 2126) batch8226Part025_window13_piece4252 batch8226Part025_window13_piece4253) (join_windows (step := 24) (j := 2127) batch8226Part025_window13_piece4254 batch8226Part025_window13_piece4255))
private theorem batch8226Part025_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 14 = true := Projected.grow batch8226Part025_through12 batch8226Part025_window13
private theorem batch8226Part025_window14_piece4256 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4256=true := by kernel_check_true
private theorem batch8226Part025_window14_piece4257 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4257=true := by kernel_check_true
private theorem batch8226Part025_window14_piece4258 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4258=true := by kernel_check_true
private theorem batch8226Part025_window14_piece4259 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4259=true := by kernel_check_true
private theorem batch8226Part025_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1064 = true :=
  (join_windows (step := 48) (j := 1064) (join_windows (step := 24) (j := 2128) batch8226Part025_window14_piece4256 batch8226Part025_window14_piece4257) (join_windows (step := 24) (j := 2129) batch8226Part025_window14_piece4258 batch8226Part025_window14_piece4259))
private theorem batch8226Part025_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 15 = true := Projected.grow batch8226Part025_through13 batch8226Part025_window14
private theorem batch8226Part025_window15_piece4260 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4260=true := by kernel_check_true
private theorem batch8226Part025_window15_piece4261 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4261=true := by kernel_check_true
private theorem batch8226Part025_window15_piece4262 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4262=true := by kernel_check_true
private theorem batch8226Part025_window15_piece4263 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4263=true := by kernel_check_true
private theorem batch8226Part025_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1065 = true :=
  (join_windows (step := 48) (j := 1065) (join_windows (step := 24) (j := 2130) batch8226Part025_window15_piece4260 batch8226Part025_window15_piece4261) (join_windows (step := 24) (j := 2131) batch8226Part025_window15_piece4262 batch8226Part025_window15_piece4263))
private theorem batch8226Part025_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 16 = true := Projected.grow batch8226Part025_through14 batch8226Part025_window15
private theorem batch8226Part025_window16_piece4264 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4264=true := by kernel_check_true
private theorem batch8226Part025_window16_piece4265 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4265=true := by kernel_check_true
private theorem batch8226Part025_window16_piece4266 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4266=true := by kernel_check_true
private theorem batch8226Part025_window16_piece4267 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4267=true := by kernel_check_true
private theorem batch8226Part025_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1066 = true :=
  (join_windows (step := 48) (j := 1066) (join_windows (step := 24) (j := 2132) batch8226Part025_window16_piece4264 batch8226Part025_window16_piece4265) (join_windows (step := 24) (j := 2133) batch8226Part025_window16_piece4266 batch8226Part025_window16_piece4267))
private theorem batch8226Part025_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 17 = true := Projected.grow batch8226Part025_through15 batch8226Part025_window16
private theorem batch8226Part025_window17_piece4268 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4268=true := by kernel_check_true
private theorem batch8226Part025_window17_piece4269 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4269=true := by kernel_check_true
private theorem batch8226Part025_window17_piece4270 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4270=true := by kernel_check_true
private theorem batch8226Part025_window17_piece4271 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4271=true := by kernel_check_true
private theorem batch8226Part025_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1067 = true :=
  (join_windows (step := 48) (j := 1067) (join_windows (step := 24) (j := 2134) batch8226Part025_window17_piece4268 batch8226Part025_window17_piece4269) (join_windows (step := 24) (j := 2135) batch8226Part025_window17_piece4270 batch8226Part025_window17_piece4271))
private theorem batch8226Part025_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 18 = true := Projected.grow batch8226Part025_through16 batch8226Part025_window17
private theorem batch8226Part025_window18_piece4272 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4272=true := by kernel_check_true
private theorem batch8226Part025_window18_piece4273 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4273=true := by kernel_check_true
private theorem batch8226Part025_window18_piece4274 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4274=true := by kernel_check_true
private theorem batch8226Part025_window18_piece4275 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4275=true := by kernel_check_true
private theorem batch8226Part025_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1068 = true :=
  (join_windows (step := 48) (j := 1068) (join_windows (step := 24) (j := 2136) batch8226Part025_window18_piece4272 batch8226Part025_window18_piece4273) (join_windows (step := 24) (j := 2137) batch8226Part025_window18_piece4274 batch8226Part025_window18_piece4275))
private theorem batch8226Part025_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 19 = true := Projected.grow batch8226Part025_through17 batch8226Part025_window18
theorem batch8226Part025 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1050 19 = true := batch8226Part025_through18

end Levine.BookPair.IntegerChecks
