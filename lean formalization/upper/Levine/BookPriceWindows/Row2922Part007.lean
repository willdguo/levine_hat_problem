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


private theorem batch2922Part007_initial : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 0 = true := rfl
private theorem batch2922Part007_window0_piece1176 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1176=true := by kernel_check_true
private theorem batch2922Part007_window0_piece1177 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1177=true := by kernel_check_true
private theorem batch2922Part007_window0_piece1178 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1178=true := by kernel_check_true
private theorem batch2922Part007_window0_piece1179 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1179=true := by kernel_check_true
private theorem batch2922Part007_window0 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 = true :=
  (join_windows (step := 48) (j := 294) (join_windows (step := 24) (j := 588) batch2922Part007_window0_piece1176 batch2922Part007_window0_piece1177) (join_windows (step := 24) (j := 589) batch2922Part007_window0_piece1178 batch2922Part007_window0_piece1179))
private theorem batch2922Part007_through0 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 1 = true := Projected.grow batch2922Part007_initial batch2922Part007_window0
private theorem batch2922Part007_window1_piece1180 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1180=true := by kernel_check_true
private theorem batch2922Part007_window1_piece1181 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1181=true := by kernel_check_true
private theorem batch2922Part007_window1_piece1182 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1182=true := by kernel_check_true
private theorem batch2922Part007_window1_piece1183 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1183=true := by kernel_check_true
private theorem batch2922Part007_window1 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 295 = true :=
  (join_windows (step := 48) (j := 295) (join_windows (step := 24) (j := 590) batch2922Part007_window1_piece1180 batch2922Part007_window1_piece1181) (join_windows (step := 24) (j := 591) batch2922Part007_window1_piece1182 batch2922Part007_window1_piece1183))
private theorem batch2922Part007_through1 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 2 = true := Projected.grow batch2922Part007_through0 batch2922Part007_window1
private theorem batch2922Part007_window2_piece1184 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1184=true := by kernel_check_true
private theorem batch2922Part007_window2_piece1185 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1185=true := by kernel_check_true
private theorem batch2922Part007_window2_piece1186 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1186=true := by kernel_check_true
private theorem batch2922Part007_window2_piece1187 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1187=true := by kernel_check_true
private theorem batch2922Part007_window2 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 296 = true :=
  (join_windows (step := 48) (j := 296) (join_windows (step := 24) (j := 592) batch2922Part007_window2_piece1184 batch2922Part007_window2_piece1185) (join_windows (step := 24) (j := 593) batch2922Part007_window2_piece1186 batch2922Part007_window2_piece1187))
private theorem batch2922Part007_through2 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 3 = true := Projected.grow batch2922Part007_through1 batch2922Part007_window2
private theorem batch2922Part007_window3_piece1188 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1188=true := by kernel_check_true
private theorem batch2922Part007_window3_piece1189 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1189=true := by kernel_check_true
private theorem batch2922Part007_window3_piece1190 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1190=true := by kernel_check_true
private theorem batch2922Part007_window3_piece1191 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1191=true := by kernel_check_true
private theorem batch2922Part007_window3 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 297 = true :=
  (join_windows (step := 48) (j := 297) (join_windows (step := 24) (j := 594) batch2922Part007_window3_piece1188 batch2922Part007_window3_piece1189) (join_windows (step := 24) (j := 595) batch2922Part007_window3_piece1190 batch2922Part007_window3_piece1191))
private theorem batch2922Part007_through3 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 4 = true := Projected.grow batch2922Part007_through2 batch2922Part007_window3
private theorem batch2922Part007_window4_piece1192 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1192=true := by kernel_check_true
private theorem batch2922Part007_window4_piece1193 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1193=true := by kernel_check_true
private theorem batch2922Part007_window4_piece1194 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1194=true := by kernel_check_true
private theorem batch2922Part007_window4_piece1195 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1195=true := by kernel_check_true
private theorem batch2922Part007_window4 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 298 = true :=
  (join_windows (step := 48) (j := 298) (join_windows (step := 24) (j := 596) batch2922Part007_window4_piece1192 batch2922Part007_window4_piece1193) (join_windows (step := 24) (j := 597) batch2922Part007_window4_piece1194 batch2922Part007_window4_piece1195))
private theorem batch2922Part007_through4 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 5 = true := Projected.grow batch2922Part007_through3 batch2922Part007_window4
private theorem batch2922Part007_window5_piece1196 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1196=true := by kernel_check_true
private theorem batch2922Part007_window5_piece1197 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1197=true := by kernel_check_true
private theorem batch2922Part007_window5_piece1198 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1198=true := by kernel_check_true
private theorem batch2922Part007_window5_piece1199 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1199=true := by kernel_check_true
private theorem batch2922Part007_window5 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 299 = true :=
  (join_windows (step := 48) (j := 299) (join_windows (step := 24) (j := 598) batch2922Part007_window5_piece1196 batch2922Part007_window5_piece1197) (join_windows (step := 24) (j := 599) batch2922Part007_window5_piece1198 batch2922Part007_window5_piece1199))
private theorem batch2922Part007_through5 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 6 = true := Projected.grow batch2922Part007_through4 batch2922Part007_window5
private theorem batch2922Part007_window6_piece1200 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1200=true := by kernel_check_true
private theorem batch2922Part007_window6_piece1201 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1201=true := by kernel_check_true
private theorem batch2922Part007_window6_piece1202 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1202=true := by kernel_check_true
private theorem batch2922Part007_window6_piece1203 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1203=true := by kernel_check_true
private theorem batch2922Part007_window6 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 300 = true :=
  (join_windows (step := 48) (j := 300) (join_windows (step := 24) (j := 600) batch2922Part007_window6_piece1200 batch2922Part007_window6_piece1201) (join_windows (step := 24) (j := 601) batch2922Part007_window6_piece1202 batch2922Part007_window6_piece1203))
private theorem batch2922Part007_through6 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 7 = true := Projected.grow batch2922Part007_through5 batch2922Part007_window6
private theorem batch2922Part007_window7_piece1204 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1204=true := by kernel_check_true
private theorem batch2922Part007_window7_piece1205 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1205=true := by kernel_check_true
private theorem batch2922Part007_window7_piece1206 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1206=true := by kernel_check_true
private theorem batch2922Part007_window7_piece1207 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1207=true := by kernel_check_true
private theorem batch2922Part007_window7 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 301 = true :=
  (join_windows (step := 48) (j := 301) (join_windows (step := 24) (j := 602) batch2922Part007_window7_piece1204 batch2922Part007_window7_piece1205) (join_windows (step := 24) (j := 603) batch2922Part007_window7_piece1206 batch2922Part007_window7_piece1207))
private theorem batch2922Part007_through7 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 8 = true := Projected.grow batch2922Part007_through6 batch2922Part007_window7
private theorem batch2922Part007_window8_piece1208 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1208=true := by kernel_check_true
private theorem batch2922Part007_window8_piece1209 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1209=true := by kernel_check_true
private theorem batch2922Part007_window8_piece1210 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1210=true := by kernel_check_true
private theorem batch2922Part007_window8_piece1211 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1211=true := by kernel_check_true
private theorem batch2922Part007_window8 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 302 = true :=
  (join_windows (step := 48) (j := 302) (join_windows (step := 24) (j := 604) batch2922Part007_window8_piece1208 batch2922Part007_window8_piece1209) (join_windows (step := 24) (j := 605) batch2922Part007_window8_piece1210 batch2922Part007_window8_piece1211))
private theorem batch2922Part007_through8 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 9 = true := Projected.grow batch2922Part007_through7 batch2922Part007_window8
private theorem batch2922Part007_window9_piece1212 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1212=true := by kernel_check_true
private theorem batch2922Part007_window9_piece1213 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1213=true := by kernel_check_true
private theorem batch2922Part007_window9_piece1214 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1214=true := by kernel_check_true
private theorem batch2922Part007_window9_piece1215 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1215=true := by kernel_check_true
private theorem batch2922Part007_window9 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 303 = true :=
  (join_windows (step := 48) (j := 303) (join_windows (step := 24) (j := 606) batch2922Part007_window9_piece1212 batch2922Part007_window9_piece1213) (join_windows (step := 24) (j := 607) batch2922Part007_window9_piece1214 batch2922Part007_window9_piece1215))
private theorem batch2922Part007_through9 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 10 = true := Projected.grow batch2922Part007_through8 batch2922Part007_window9
private theorem batch2922Part007_window10_piece1216 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1216=true := by kernel_check_true
private theorem batch2922Part007_window10_piece1217 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1217=true := by kernel_check_true
private theorem batch2922Part007_window10_piece1218 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1218=true := by kernel_check_true
private theorem batch2922Part007_window10_piece1219 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1219=true := by kernel_check_true
private theorem batch2922Part007_window10 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 304 = true :=
  (join_windows (step := 48) (j := 304) (join_windows (step := 24) (j := 608) batch2922Part007_window10_piece1216 batch2922Part007_window10_piece1217) (join_windows (step := 24) (j := 609) batch2922Part007_window10_piece1218 batch2922Part007_window10_piece1219))
private theorem batch2922Part007_through10 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 11 = true := Projected.grow batch2922Part007_through9 batch2922Part007_window10
private theorem batch2922Part007_window11_piece1220 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1220=true := by kernel_check_true
private theorem batch2922Part007_window11_piece1221 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1221=true := by kernel_check_true
private theorem batch2922Part007_window11_piece1222 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1222=true := by kernel_check_true
private theorem batch2922Part007_window11_piece1223 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1223=true := by kernel_check_true
private theorem batch2922Part007_window11 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 305 = true :=
  (join_windows (step := 48) (j := 305) (join_windows (step := 24) (j := 610) batch2922Part007_window11_piece1220 batch2922Part007_window11_piece1221) (join_windows (step := 24) (j := 611) batch2922Part007_window11_piece1222 batch2922Part007_window11_piece1223))
private theorem batch2922Part007_through11 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 12 = true := Projected.grow batch2922Part007_through10 batch2922Part007_window11
private theorem batch2922Part007_window12_piece1224 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1224=true := by kernel_check_true
private theorem batch2922Part007_window12_piece1225 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1225=true := by kernel_check_true
private theorem batch2922Part007_window12_piece1226 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1226=true := by kernel_check_true
private theorem batch2922Part007_window12_piece1227 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1227=true := by kernel_check_true
private theorem batch2922Part007_window12 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 306 = true :=
  (join_windows (step := 48) (j := 306) (join_windows (step := 24) (j := 612) batch2922Part007_window12_piece1224 batch2922Part007_window12_piece1225) (join_windows (step := 24) (j := 613) batch2922Part007_window12_piece1226 batch2922Part007_window12_piece1227))
private theorem batch2922Part007_through12 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 13 = true := Projected.grow batch2922Part007_through11 batch2922Part007_window12
private theorem batch2922Part007_window13_piece1228 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1228=true := by kernel_check_true
private theorem batch2922Part007_window13_piece1229 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1229=true := by kernel_check_true
private theorem batch2922Part007_window13_piece1230 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1230=true := by kernel_check_true
private theorem batch2922Part007_window13_piece1231 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1231=true := by kernel_check_true
private theorem batch2922Part007_window13 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 307 = true :=
  (join_windows (step := 48) (j := 307) (join_windows (step := 24) (j := 614) batch2922Part007_window13_piece1228 batch2922Part007_window13_piece1229) (join_windows (step := 24) (j := 615) batch2922Part007_window13_piece1230 batch2922Part007_window13_piece1231))
private theorem batch2922Part007_through13 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 14 = true := Projected.grow batch2922Part007_through12 batch2922Part007_window13
private theorem batch2922Part007_window14_piece1232 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1232=true := by kernel_check_true
private theorem batch2922Part007_window14_piece1233 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1233=true := by kernel_check_true
private theorem batch2922Part007_window14_piece1234 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1234=true := by kernel_check_true
private theorem batch2922Part007_window14_piece1235 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1235=true := by kernel_check_true
private theorem batch2922Part007_window14 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 308 = true :=
  (join_windows (step := 48) (j := 308) (join_windows (step := 24) (j := 616) batch2922Part007_window14_piece1232 batch2922Part007_window14_piece1233) (join_windows (step := 24) (j := 617) batch2922Part007_window14_piece1234 batch2922Part007_window14_piece1235))
private theorem batch2922Part007_through14 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 15 = true := Projected.grow batch2922Part007_through13 batch2922Part007_window14
private theorem batch2922Part007_window15_piece1236 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1236=true := by kernel_check_true
private theorem batch2922Part007_window15_piece1237 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1237=true := by kernel_check_true
private theorem batch2922Part007_window15_piece1238 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1238=true := by kernel_check_true
private theorem batch2922Part007_window15_piece1239 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1239=true := by kernel_check_true
private theorem batch2922Part007_window15 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 309 = true :=
  (join_windows (step := 48) (j := 309) (join_windows (step := 24) (j := 618) batch2922Part007_window15_piece1236 batch2922Part007_window15_piece1237) (join_windows (step := 24) (j := 619) batch2922Part007_window15_piece1238 batch2922Part007_window15_piece1239))
private theorem batch2922Part007_through15 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 16 = true := Projected.grow batch2922Part007_through14 batch2922Part007_window15
private theorem batch2922Part007_window16_piece1240 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1240=true := by kernel_check_true
private theorem batch2922Part007_window16_piece1241 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1241=true := by kernel_check_true
private theorem batch2922Part007_window16_piece1242 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1242=true := by kernel_check_true
private theorem batch2922Part007_window16_piece1243 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1243=true := by kernel_check_true
private theorem batch2922Part007_window16 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 310 = true :=
  (join_windows (step := 48) (j := 310) (join_windows (step := 24) (j := 620) batch2922Part007_window16_piece1240 batch2922Part007_window16_piece1241) (join_windows (step := 24) (j := 621) batch2922Part007_window16_piece1242 batch2922Part007_window16_piece1243))
private theorem batch2922Part007_through16 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 17 = true := Projected.grow batch2922Part007_through15 batch2922Part007_window16
private theorem batch2922Part007_window17_piece1244 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1244=true := by kernel_check_true
private theorem batch2922Part007_window17_piece1245 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1245=true := by kernel_check_true
private theorem batch2922Part007_window17_piece1246 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1246=true := by kernel_check_true
private theorem batch2922Part007_window17_piece1247 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1247=true := by kernel_check_true
private theorem batch2922Part007_window17 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 311 = true :=
  (join_windows (step := 48) (j := 311) (join_windows (step := 24) (j := 622) batch2922Part007_window17_piece1244 batch2922Part007_window17_piece1245) (join_windows (step := 24) (j := 623) batch2922Part007_window17_piece1246 batch2922Part007_window17_piece1247))
private theorem batch2922Part007_through17 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 18 = true := Projected.grow batch2922Part007_through16 batch2922Part007_window17
private theorem batch2922Part007_window18_piece1248 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1248=true := by kernel_check_true
private theorem batch2922Part007_window18_piece1249 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1249=true := by kernel_check_true
private theorem batch2922Part007_window18_piece1250 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1250=true := by kernel_check_true
private theorem batch2922Part007_window18_piece1251 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1251=true := by kernel_check_true
private theorem batch2922Part007_window18 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 312 = true :=
  (join_windows (step := 48) (j := 312) (join_windows (step := 24) (j := 624) batch2922Part007_window18_piece1248 batch2922Part007_window18_piece1249) (join_windows (step := 24) (j := 625) batch2922Part007_window18_piece1250 batch2922Part007_window18_piece1251))
private theorem batch2922Part007_through18 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 19 = true := Projected.grow batch2922Part007_through17 batch2922Part007_window18
private theorem batch2922Part007_window19_piece1252 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1252=true := by kernel_check_true
private theorem batch2922Part007_window19_piece1253 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1253=true := by kernel_check_true
private theorem batch2922Part007_window19_piece1254 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1254=true := by kernel_check_true
private theorem batch2922Part007_window19_piece1255 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1255=true := by kernel_check_true
private theorem batch2922Part007_window19 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 313 = true :=
  (join_windows (step := 48) (j := 313) (join_windows (step := 24) (j := 626) batch2922Part007_window19_piece1252 batch2922Part007_window19_piece1253) (join_windows (step := 24) (j := 627) batch2922Part007_window19_piece1254 batch2922Part007_window19_piece1255))
private theorem batch2922Part007_through19 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 20 = true := Projected.grow batch2922Part007_through18 batch2922Part007_window19
private theorem batch2922Part007_window20_piece1256 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1256=true := by kernel_check_true
private theorem batch2922Part007_window20_piece1257 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1257=true := by kernel_check_true
private theorem batch2922Part007_window20_piece1258 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1258=true := by kernel_check_true
private theorem batch2922Part007_window20_piece1259 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1259=true := by kernel_check_true
private theorem batch2922Part007_window20 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 314 = true :=
  (join_windows (step := 48) (j := 314) (join_windows (step := 24) (j := 628) batch2922Part007_window20_piece1256 batch2922Part007_window20_piece1257) (join_windows (step := 24) (j := 629) batch2922Part007_window20_piece1258 batch2922Part007_window20_piece1259))
private theorem batch2922Part007_through20 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 21 = true := Projected.grow batch2922Part007_through19 batch2922Part007_window20
private theorem batch2922Part007_window21_piece1260 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1260=true := by kernel_check_true
private theorem batch2922Part007_window21_piece1261 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1261=true := by kernel_check_true
private theorem batch2922Part007_window21_piece1262 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1262=true := by kernel_check_true
private theorem batch2922Part007_window21_piece1263 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1263=true := by kernel_check_true
private theorem batch2922Part007_window21 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 315 = true :=
  (join_windows (step := 48) (j := 315) (join_windows (step := 24) (j := 630) batch2922Part007_window21_piece1260 batch2922Part007_window21_piece1261) (join_windows (step := 24) (j := 631) batch2922Part007_window21_piece1262 batch2922Part007_window21_piece1263))
private theorem batch2922Part007_through21 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 22 = true := Projected.grow batch2922Part007_through20 batch2922Part007_window21
private theorem batch2922Part007_window22_piece1264 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1264=true := by kernel_check_true
private theorem batch2922Part007_window22_piece1265 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1265=true := by kernel_check_true
private theorem batch2922Part007_window22_piece1266 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1266=true := by kernel_check_true
private theorem batch2922Part007_window22_piece1267 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1267=true := by kernel_check_true
private theorem batch2922Part007_window22 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 316 = true :=
  (join_windows (step := 48) (j := 316) (join_windows (step := 24) (j := 632) batch2922Part007_window22_piece1264 batch2922Part007_window22_piece1265) (join_windows (step := 24) (j := 633) batch2922Part007_window22_piece1266 batch2922Part007_window22_piece1267))
private theorem batch2922Part007_through22 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 23 = true := Projected.grow batch2922Part007_through21 batch2922Part007_window22
private theorem batch2922Part007_window23_piece1268 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1268=true := by kernel_check_true
private theorem batch2922Part007_window23_piece1269 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1269=true := by kernel_check_true
private theorem batch2922Part007_window23_piece1270 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1270=true := by kernel_check_true
private theorem batch2922Part007_window23_piece1271 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1271=true := by kernel_check_true
private theorem batch2922Part007_window23 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 317 = true :=
  (join_windows (step := 48) (j := 317) (join_windows (step := 24) (j := 634) batch2922Part007_window23_piece1268 batch2922Part007_window23_piece1269) (join_windows (step := 24) (j := 635) batch2922Part007_window23_piece1270 batch2922Part007_window23_piece1271))
private theorem batch2922Part007_through23 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 24 = true := Projected.grow batch2922Part007_through22 batch2922Part007_window23
private theorem batch2922Part007_window24_piece1272 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1272=true := by kernel_check_true
private theorem batch2922Part007_window24_piece1273 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1273=true := by kernel_check_true
private theorem batch2922Part007_window24_piece1274 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1274=true := by kernel_check_true
private theorem batch2922Part007_window24_piece1275 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1275=true := by kernel_check_true
private theorem batch2922Part007_window24 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 318 = true :=
  (join_windows (step := 48) (j := 318) (join_windows (step := 24) (j := 636) batch2922Part007_window24_piece1272 batch2922Part007_window24_piece1273) (join_windows (step := 24) (j := 637) batch2922Part007_window24_piece1274 batch2922Part007_window24_piece1275))
private theorem batch2922Part007_through24 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 25 = true := Projected.grow batch2922Part007_through23 batch2922Part007_window24
private theorem batch2922Part007_window25_piece1276 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1276=true := by kernel_check_true
private theorem batch2922Part007_window25_piece1277 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1277=true := by kernel_check_true
private theorem batch2922Part007_window25_piece1278 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1278=true := by kernel_check_true
private theorem batch2922Part007_window25_piece1279 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1279=true := by kernel_check_true
private theorem batch2922Part007_window25 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 319 = true :=
  (join_windows (step := 48) (j := 319) (join_windows (step := 24) (j := 638) batch2922Part007_window25_piece1276 batch2922Part007_window25_piece1277) (join_windows (step := 24) (j := 639) batch2922Part007_window25_piece1278 batch2922Part007_window25_piece1279))
private theorem batch2922Part007_through25 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 26 = true := Projected.grow batch2922Part007_through24 batch2922Part007_window25
private theorem batch2922Part007_window26_piece1280 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1280=true := by kernel_check_true
private theorem batch2922Part007_window26_piece1281 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1281=true := by kernel_check_true
private theorem batch2922Part007_window26_piece1282 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1282=true := by kernel_check_true
private theorem batch2922Part007_window26_piece1283 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1283=true := by kernel_check_true
private theorem batch2922Part007_window26 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 320 = true :=
  (join_windows (step := 48) (j := 320) (join_windows (step := 24) (j := 640) batch2922Part007_window26_piece1280 batch2922Part007_window26_piece1281) (join_windows (step := 24) (j := 641) batch2922Part007_window26_piece1282 batch2922Part007_window26_piece1283))
private theorem batch2922Part007_through26 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 27 = true := Projected.grow batch2922Part007_through25 batch2922Part007_window26
private theorem batch2922Part007_window27_piece1284 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1284=true := by kernel_check_true
private theorem batch2922Part007_window27_piece1285 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1285=true := by kernel_check_true
private theorem batch2922Part007_window27_piece1286 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1286=true := by kernel_check_true
private theorem batch2922Part007_window27_piece1287 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1287=true := by kernel_check_true
private theorem batch2922Part007_window27 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 321 = true :=
  (join_windows (step := 48) (j := 321) (join_windows (step := 24) (j := 642) batch2922Part007_window27_piece1284 batch2922Part007_window27_piece1285) (join_windows (step := 24) (j := 643) batch2922Part007_window27_piece1286 batch2922Part007_window27_piece1287))
private theorem batch2922Part007_through27 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 28 = true := Projected.grow batch2922Part007_through26 batch2922Part007_window27
private theorem batch2922Part007_window28_piece1288 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1288=true := by kernel_check_true
private theorem batch2922Part007_window28_piece1289 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1289=true := by kernel_check_true
private theorem batch2922Part007_window28_piece1290 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1290=true := by kernel_check_true
private theorem batch2922Part007_window28_piece1291 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1291=true := by kernel_check_true
private theorem batch2922Part007_window28 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 322 = true :=
  (join_windows (step := 48) (j := 322) (join_windows (step := 24) (j := 644) batch2922Part007_window28_piece1288 batch2922Part007_window28_piece1289) (join_windows (step := 24) (j := 645) batch2922Part007_window28_piece1290 batch2922Part007_window28_piece1291))
private theorem batch2922Part007_through28 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 29 = true := Projected.grow batch2922Part007_through27 batch2922Part007_window28
private theorem batch2922Part007_window29_piece1292 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1292=true := by kernel_check_true
private theorem batch2922Part007_window29_piece1293 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1293=true := by kernel_check_true
private theorem batch2922Part007_window29_piece1294 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1294=true := by kernel_check_true
private theorem batch2922Part007_window29_piece1295 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1295=true := by kernel_check_true
private theorem batch2922Part007_window29 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 323 = true :=
  (join_windows (step := 48) (j := 323) (join_windows (step := 24) (j := 646) batch2922Part007_window29_piece1292 batch2922Part007_window29_piece1293) (join_windows (step := 24) (j := 647) batch2922Part007_window29_piece1294 batch2922Part007_window29_piece1295))
private theorem batch2922Part007_through29 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 30 = true := Projected.grow batch2922Part007_through28 batch2922Part007_window29
private theorem batch2922Part007_window30_piece1296 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1296=true := by kernel_check_true
private theorem batch2922Part007_window30_piece1297 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1297=true := by kernel_check_true
private theorem batch2922Part007_window30_piece1298 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1298=true := by kernel_check_true
private theorem batch2922Part007_window30_piece1299 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1299=true := by kernel_check_true
private theorem batch2922Part007_window30 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 324 = true :=
  (join_windows (step := 48) (j := 324) (join_windows (step := 24) (j := 648) batch2922Part007_window30_piece1296 batch2922Part007_window30_piece1297) (join_windows (step := 24) (j := 649) batch2922Part007_window30_piece1298 batch2922Part007_window30_piece1299))
private theorem batch2922Part007_through30 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 31 = true := Projected.grow batch2922Part007_through29 batch2922Part007_window30
private theorem batch2922Part007_window31_piece1300 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1300=true := by kernel_check_true
private theorem batch2922Part007_window31_piece1301 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1301=true := by kernel_check_true
private theorem batch2922Part007_window31_piece1302 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1302=true := by kernel_check_true
private theorem batch2922Part007_window31_piece1303 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1303=true := by kernel_check_true
private theorem batch2922Part007_window31 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 325 = true :=
  (join_windows (step := 48) (j := 325) (join_windows (step := 24) (j := 650) batch2922Part007_window31_piece1300 batch2922Part007_window31_piece1301) (join_windows (step := 24) (j := 651) batch2922Part007_window31_piece1302 batch2922Part007_window31_piece1303))
private theorem batch2922Part007_through31 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 32 = true := Projected.grow batch2922Part007_through30 batch2922Part007_window31
private theorem batch2922Part007_window32_piece1304 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1304=true := by kernel_check_true
private theorem batch2922Part007_window32_piece1305 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1305=true := by kernel_check_true
private theorem batch2922Part007_window32_piece1306 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1306=true := by kernel_check_true
private theorem batch2922Part007_window32_piece1307 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1307=true := by kernel_check_true
private theorem batch2922Part007_window32 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 326 = true :=
  (join_windows (step := 48) (j := 326) (join_windows (step := 24) (j := 652) batch2922Part007_window32_piece1304 batch2922Part007_window32_piece1305) (join_windows (step := 24) (j := 653) batch2922Part007_window32_piece1306 batch2922Part007_window32_piece1307))
private theorem batch2922Part007_through32 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 33 = true := Projected.grow batch2922Part007_through31 batch2922Part007_window32
private theorem batch2922Part007_window33_piece1308 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1308=true := by kernel_check_true
private theorem batch2922Part007_window33_piece1309 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1309=true := by kernel_check_true
private theorem batch2922Part007_window33_piece1310 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1310=true := by kernel_check_true
private theorem batch2922Part007_window33_piece1311 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1311=true := by kernel_check_true
private theorem batch2922Part007_window33 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 327 = true :=
  (join_windows (step := 48) (j := 327) (join_windows (step := 24) (j := 654) batch2922Part007_window33_piece1308 batch2922Part007_window33_piece1309) (join_windows (step := 24) (j := 655) batch2922Part007_window33_piece1310 batch2922Part007_window33_piece1311))
private theorem batch2922Part007_through33 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 34 = true := Projected.grow batch2922Part007_through32 batch2922Part007_window33
private theorem batch2922Part007_window34_piece1312 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1312=true := by kernel_check_true
private theorem batch2922Part007_window34_piece1313 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1313=true := by kernel_check_true
private theorem batch2922Part007_window34_piece1314 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1314=true := by kernel_check_true
private theorem batch2922Part007_window34_piece1315 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1315=true := by kernel_check_true
private theorem batch2922Part007_window34 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 328 = true :=
  (join_windows (step := 48) (j := 328) (join_windows (step := 24) (j := 656) batch2922Part007_window34_piece1312 batch2922Part007_window34_piece1313) (join_windows (step := 24) (j := 657) batch2922Part007_window34_piece1314 batch2922Part007_window34_piece1315))
private theorem batch2922Part007_through34 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 35 = true := Projected.grow batch2922Part007_through33 batch2922Part007_window34
private theorem batch2922Part007_window35_piece1316 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1316=true := by kernel_check_true
private theorem batch2922Part007_window35_piece1317 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1317=true := by kernel_check_true
private theorem batch2922Part007_window35_piece1318 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1318=true := by kernel_check_true
private theorem batch2922Part007_window35_piece1319 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1319=true := by kernel_check_true
private theorem batch2922Part007_window35 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 329 = true :=
  (join_windows (step := 48) (j := 329) (join_windows (step := 24) (j := 658) batch2922Part007_window35_piece1316 batch2922Part007_window35_piece1317) (join_windows (step := 24) (j := 659) batch2922Part007_window35_piece1318 batch2922Part007_window35_piece1319))
private theorem batch2922Part007_through35 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 36 = true := Projected.grow batch2922Part007_through34 batch2922Part007_window35
private theorem batch2922Part007_window36_piece1320 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1320=true := by kernel_check_true
private theorem batch2922Part007_window36_piece1321 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1321=true := by kernel_check_true
private theorem batch2922Part007_window36_piece1322 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1322=true := by kernel_check_true
private theorem batch2922Part007_window36_piece1323 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1323=true := by kernel_check_true
private theorem batch2922Part007_window36 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 330 = true :=
  (join_windows (step := 48) (j := 330) (join_windows (step := 24) (j := 660) batch2922Part007_window36_piece1320 batch2922Part007_window36_piece1321) (join_windows (step := 24) (j := 661) batch2922Part007_window36_piece1322 batch2922Part007_window36_piece1323))
private theorem batch2922Part007_through36 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 37 = true := Projected.grow batch2922Part007_through35 batch2922Part007_window36
private theorem batch2922Part007_window37_piece1324 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1324=true := by kernel_check_true
private theorem batch2922Part007_window37_piece1325 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1325=true := by kernel_check_true
private theorem batch2922Part007_window37_piece1326 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1326=true := by kernel_check_true
private theorem batch2922Part007_window37_piece1327 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1327=true := by kernel_check_true
private theorem batch2922Part007_window37 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 331 = true :=
  (join_windows (step := 48) (j := 331) (join_windows (step := 24) (j := 662) batch2922Part007_window37_piece1324 batch2922Part007_window37_piece1325) (join_windows (step := 24) (j := 663) batch2922Part007_window37_piece1326 batch2922Part007_window37_piece1327))
private theorem batch2922Part007_through37 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 38 = true := Projected.grow batch2922Part007_through36 batch2922Part007_window37
private theorem batch2922Part007_window38_piece1328 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1328=true := by kernel_check_true
private theorem batch2922Part007_window38_piece1329 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1329=true := by kernel_check_true
private theorem batch2922Part007_window38_piece1330 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1330=true := by kernel_check_true
private theorem batch2922Part007_window38_piece1331 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1331=true := by kernel_check_true
private theorem batch2922Part007_window38 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 332 = true :=
  (join_windows (step := 48) (j := 332) (join_windows (step := 24) (j := 664) batch2922Part007_window38_piece1328 batch2922Part007_window38_piece1329) (join_windows (step := 24) (j := 665) batch2922Part007_window38_piece1330 batch2922Part007_window38_piece1331))
private theorem batch2922Part007_through38 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 39 = true := Projected.grow batch2922Part007_through37 batch2922Part007_window38
private theorem batch2922Part007_window39_piece1332 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1332=true := by kernel_check_true
private theorem batch2922Part007_window39_piece1333 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1333=true := by kernel_check_true
private theorem batch2922Part007_window39_piece1334 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1334=true := by kernel_check_true
private theorem batch2922Part007_window39_piece1335 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1335=true := by kernel_check_true
private theorem batch2922Part007_window39 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 333 = true :=
  (join_windows (step := 48) (j := 333) (join_windows (step := 24) (j := 666) batch2922Part007_window39_piece1332 batch2922Part007_window39_piece1333) (join_windows (step := 24) (j := 667) batch2922Part007_window39_piece1334 batch2922Part007_window39_piece1335))
private theorem batch2922Part007_through39 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 40 = true := Projected.grow batch2922Part007_through38 batch2922Part007_window39
private theorem batch2922Part007_window40_piece1336 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1336=true := by kernel_check_true
private theorem batch2922Part007_window40_piece1337 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1337=true := by kernel_check_true
private theorem batch2922Part007_window40_piece1338 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1338=true := by kernel_check_true
private theorem batch2922Part007_window40_piece1339 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1339=true := by kernel_check_true
private theorem batch2922Part007_window40 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 334 = true :=
  (join_windows (step := 48) (j := 334) (join_windows (step := 24) (j := 668) batch2922Part007_window40_piece1336 batch2922Part007_window40_piece1337) (join_windows (step := 24) (j := 669) batch2922Part007_window40_piece1338 batch2922Part007_window40_piece1339))
private theorem batch2922Part007_through40 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 41 = true := Projected.grow batch2922Part007_through39 batch2922Part007_window40
private theorem batch2922Part007_window41_piece1340 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1340=true := by kernel_check_true
private theorem batch2922Part007_window41_piece1341 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1341=true := by kernel_check_true
private theorem batch2922Part007_window41_piece1342 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1342=true := by kernel_check_true
private theorem batch2922Part007_window41_piece1343 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1343=true := by kernel_check_true
private theorem batch2922Part007_window41 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 335 = true :=
  (join_windows (step := 48) (j := 335) (join_windows (step := 24) (j := 670) batch2922Part007_window41_piece1340 batch2922Part007_window41_piece1341) (join_windows (step := 24) (j := 671) batch2922Part007_window41_piece1342 batch2922Part007_window41_piece1343))
private theorem batch2922Part007_through41 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 42 = true := Projected.grow batch2922Part007_through40 batch2922Part007_window41
theorem batch2922Part007 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 294 42 = true := batch2922Part007_through41

end Levine.BookPair.IntegerChecks
