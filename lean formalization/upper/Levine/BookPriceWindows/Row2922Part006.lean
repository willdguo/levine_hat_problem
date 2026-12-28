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


private theorem batch2922Part006_initial : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 0 = true := rfl
private theorem batch2922Part006_window0_piece1008 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1008=true := by kernel_check_true
private theorem batch2922Part006_window0_piece1009 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1009=true := by kernel_check_true
private theorem batch2922Part006_window0_piece1010 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1010=true := by kernel_check_true
private theorem batch2922Part006_window0_piece1011 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1011=true := by kernel_check_true
private theorem batch2922Part006_window0 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 = true :=
  (join_windows (step := 48) (j := 252) (join_windows (step := 24) (j := 504) batch2922Part006_window0_piece1008 batch2922Part006_window0_piece1009) (join_windows (step := 24) (j := 505) batch2922Part006_window0_piece1010 batch2922Part006_window0_piece1011))
private theorem batch2922Part006_through0 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 1 = true := Projected.grow batch2922Part006_initial batch2922Part006_window0
private theorem batch2922Part006_window1_piece1012 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1012=true := by kernel_check_true
private theorem batch2922Part006_window1_piece1013 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1013=true := by kernel_check_true
private theorem batch2922Part006_window1_piece1014 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1014=true := by kernel_check_true
private theorem batch2922Part006_window1_piece1015 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1015=true := by kernel_check_true
private theorem batch2922Part006_window1 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 253 = true :=
  (join_windows (step := 48) (j := 253) (join_windows (step := 24) (j := 506) batch2922Part006_window1_piece1012 batch2922Part006_window1_piece1013) (join_windows (step := 24) (j := 507) batch2922Part006_window1_piece1014 batch2922Part006_window1_piece1015))
private theorem batch2922Part006_through1 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 2 = true := Projected.grow batch2922Part006_through0 batch2922Part006_window1
private theorem batch2922Part006_window2_piece1016 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1016=true := by kernel_check_true
private theorem batch2922Part006_window2_piece1017 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1017=true := by kernel_check_true
private theorem batch2922Part006_window2_piece1018 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1018=true := by kernel_check_true
private theorem batch2922Part006_window2_piece1019 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1019=true := by kernel_check_true
private theorem batch2922Part006_window2 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 254 = true :=
  (join_windows (step := 48) (j := 254) (join_windows (step := 24) (j := 508) batch2922Part006_window2_piece1016 batch2922Part006_window2_piece1017) (join_windows (step := 24) (j := 509) batch2922Part006_window2_piece1018 batch2922Part006_window2_piece1019))
private theorem batch2922Part006_through2 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 3 = true := Projected.grow batch2922Part006_through1 batch2922Part006_window2
private theorem batch2922Part006_window3_piece1020 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1020=true := by kernel_check_true
private theorem batch2922Part006_window3_piece1021 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1021=true := by kernel_check_true
private theorem batch2922Part006_window3_piece1022 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1022=true := by kernel_check_true
private theorem batch2922Part006_window3_piece1023 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1023=true := by kernel_check_true
private theorem batch2922Part006_window3 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 255 = true :=
  (join_windows (step := 48) (j := 255) (join_windows (step := 24) (j := 510) batch2922Part006_window3_piece1020 batch2922Part006_window3_piece1021) (join_windows (step := 24) (j := 511) batch2922Part006_window3_piece1022 batch2922Part006_window3_piece1023))
private theorem batch2922Part006_through3 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 4 = true := Projected.grow batch2922Part006_through2 batch2922Part006_window3
private theorem batch2922Part006_window4_piece1024 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1024=true := by kernel_check_true
private theorem batch2922Part006_window4_piece1025 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1025=true := by kernel_check_true
private theorem batch2922Part006_window4_piece1026 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1026=true := by kernel_check_true
private theorem batch2922Part006_window4_piece1027 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1027=true := by kernel_check_true
private theorem batch2922Part006_window4 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 256 = true :=
  (join_windows (step := 48) (j := 256) (join_windows (step := 24) (j := 512) batch2922Part006_window4_piece1024 batch2922Part006_window4_piece1025) (join_windows (step := 24) (j := 513) batch2922Part006_window4_piece1026 batch2922Part006_window4_piece1027))
private theorem batch2922Part006_through4 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 5 = true := Projected.grow batch2922Part006_through3 batch2922Part006_window4
private theorem batch2922Part006_window5_piece1028 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1028=true := by kernel_check_true
private theorem batch2922Part006_window5_piece1029 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1029=true := by kernel_check_true
private theorem batch2922Part006_window5_piece1030 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1030=true := by kernel_check_true
private theorem batch2922Part006_window5_piece1031 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1031=true := by kernel_check_true
private theorem batch2922Part006_window5 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 257 = true :=
  (join_windows (step := 48) (j := 257) (join_windows (step := 24) (j := 514) batch2922Part006_window5_piece1028 batch2922Part006_window5_piece1029) (join_windows (step := 24) (j := 515) batch2922Part006_window5_piece1030 batch2922Part006_window5_piece1031))
private theorem batch2922Part006_through5 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 6 = true := Projected.grow batch2922Part006_through4 batch2922Part006_window5
private theorem batch2922Part006_window6_piece1032 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1032=true := by kernel_check_true
private theorem batch2922Part006_window6_piece1033 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1033=true := by kernel_check_true
private theorem batch2922Part006_window6_piece1034 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1034=true := by kernel_check_true
private theorem batch2922Part006_window6_piece1035 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1035=true := by kernel_check_true
private theorem batch2922Part006_window6 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 258 = true :=
  (join_windows (step := 48) (j := 258) (join_windows (step := 24) (j := 516) batch2922Part006_window6_piece1032 batch2922Part006_window6_piece1033) (join_windows (step := 24) (j := 517) batch2922Part006_window6_piece1034 batch2922Part006_window6_piece1035))
private theorem batch2922Part006_through6 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 7 = true := Projected.grow batch2922Part006_through5 batch2922Part006_window6
private theorem batch2922Part006_window7_piece1036 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1036=true := by kernel_check_true
private theorem batch2922Part006_window7_piece1037 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1037=true := by kernel_check_true
private theorem batch2922Part006_window7_piece1038 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1038=true := by kernel_check_true
private theorem batch2922Part006_window7_piece1039 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1039=true := by kernel_check_true
private theorem batch2922Part006_window7 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 259 = true :=
  (join_windows (step := 48) (j := 259) (join_windows (step := 24) (j := 518) batch2922Part006_window7_piece1036 batch2922Part006_window7_piece1037) (join_windows (step := 24) (j := 519) batch2922Part006_window7_piece1038 batch2922Part006_window7_piece1039))
private theorem batch2922Part006_through7 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 8 = true := Projected.grow batch2922Part006_through6 batch2922Part006_window7
private theorem batch2922Part006_window8_piece1040 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1040=true := by kernel_check_true
private theorem batch2922Part006_window8_piece1041 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1041=true := by kernel_check_true
private theorem batch2922Part006_window8_piece1042 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1042=true := by kernel_check_true
private theorem batch2922Part006_window8_piece1043 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1043=true := by kernel_check_true
private theorem batch2922Part006_window8 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 260 = true :=
  (join_windows (step := 48) (j := 260) (join_windows (step := 24) (j := 520) batch2922Part006_window8_piece1040 batch2922Part006_window8_piece1041) (join_windows (step := 24) (j := 521) batch2922Part006_window8_piece1042 batch2922Part006_window8_piece1043))
private theorem batch2922Part006_through8 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 9 = true := Projected.grow batch2922Part006_through7 batch2922Part006_window8
private theorem batch2922Part006_window9_piece1044 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1044=true := by kernel_check_true
private theorem batch2922Part006_window9_piece1045 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1045=true := by kernel_check_true
private theorem batch2922Part006_window9_piece1046 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1046=true := by kernel_check_true
private theorem batch2922Part006_window9_piece1047 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1047=true := by kernel_check_true
private theorem batch2922Part006_window9 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 261 = true :=
  (join_windows (step := 48) (j := 261) (join_windows (step := 24) (j := 522) batch2922Part006_window9_piece1044 batch2922Part006_window9_piece1045) (join_windows (step := 24) (j := 523) batch2922Part006_window9_piece1046 batch2922Part006_window9_piece1047))
private theorem batch2922Part006_through9 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 10 = true := Projected.grow batch2922Part006_through8 batch2922Part006_window9
private theorem batch2922Part006_window10_piece1048 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1048=true := by kernel_check_true
private theorem batch2922Part006_window10_piece1049 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1049=true := by kernel_check_true
private theorem batch2922Part006_window10_piece1050 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1050=true := by kernel_check_true
private theorem batch2922Part006_window10_piece1051 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1051=true := by kernel_check_true
private theorem batch2922Part006_window10 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 262 = true :=
  (join_windows (step := 48) (j := 262) (join_windows (step := 24) (j := 524) batch2922Part006_window10_piece1048 batch2922Part006_window10_piece1049) (join_windows (step := 24) (j := 525) batch2922Part006_window10_piece1050 batch2922Part006_window10_piece1051))
private theorem batch2922Part006_through10 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 11 = true := Projected.grow batch2922Part006_through9 batch2922Part006_window10
private theorem batch2922Part006_window11_piece1052 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1052=true := by kernel_check_true
private theorem batch2922Part006_window11_piece1053 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1053=true := by kernel_check_true
private theorem batch2922Part006_window11_piece1054 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1054=true := by kernel_check_true
private theorem batch2922Part006_window11_piece1055 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1055=true := by kernel_check_true
private theorem batch2922Part006_window11 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 263 = true :=
  (join_windows (step := 48) (j := 263) (join_windows (step := 24) (j := 526) batch2922Part006_window11_piece1052 batch2922Part006_window11_piece1053) (join_windows (step := 24) (j := 527) batch2922Part006_window11_piece1054 batch2922Part006_window11_piece1055))
private theorem batch2922Part006_through11 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 12 = true := Projected.grow batch2922Part006_through10 batch2922Part006_window11
private theorem batch2922Part006_window12_piece1056 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1056=true := by kernel_check_true
private theorem batch2922Part006_window12_piece1057 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1057=true := by kernel_check_true
private theorem batch2922Part006_window12_piece1058 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1058=true := by kernel_check_true
private theorem batch2922Part006_window12_piece1059 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1059=true := by kernel_check_true
private theorem batch2922Part006_window12 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 264 = true :=
  (join_windows (step := 48) (j := 264) (join_windows (step := 24) (j := 528) batch2922Part006_window12_piece1056 batch2922Part006_window12_piece1057) (join_windows (step := 24) (j := 529) batch2922Part006_window12_piece1058 batch2922Part006_window12_piece1059))
private theorem batch2922Part006_through12 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 13 = true := Projected.grow batch2922Part006_through11 batch2922Part006_window12
private theorem batch2922Part006_window13_piece1060 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1060=true := by kernel_check_true
private theorem batch2922Part006_window13_piece1061 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1061=true := by kernel_check_true
private theorem batch2922Part006_window13_piece1062 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1062=true := by kernel_check_true
private theorem batch2922Part006_window13_piece1063 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1063=true := by kernel_check_true
private theorem batch2922Part006_window13 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 265 = true :=
  (join_windows (step := 48) (j := 265) (join_windows (step := 24) (j := 530) batch2922Part006_window13_piece1060 batch2922Part006_window13_piece1061) (join_windows (step := 24) (j := 531) batch2922Part006_window13_piece1062 batch2922Part006_window13_piece1063))
private theorem batch2922Part006_through13 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 14 = true := Projected.grow batch2922Part006_through12 batch2922Part006_window13
private theorem batch2922Part006_window14_piece1064 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1064=true := by kernel_check_true
private theorem batch2922Part006_window14_piece1065 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1065=true := by kernel_check_true
private theorem batch2922Part006_window14_piece1066 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1066=true := by kernel_check_true
private theorem batch2922Part006_window14_piece1067 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1067=true := by kernel_check_true
private theorem batch2922Part006_window14 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 266 = true :=
  (join_windows (step := 48) (j := 266) (join_windows (step := 24) (j := 532) batch2922Part006_window14_piece1064 batch2922Part006_window14_piece1065) (join_windows (step := 24) (j := 533) batch2922Part006_window14_piece1066 batch2922Part006_window14_piece1067))
private theorem batch2922Part006_through14 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 15 = true := Projected.grow batch2922Part006_through13 batch2922Part006_window14
private theorem batch2922Part006_window15_piece1068 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1068=true := by kernel_check_true
private theorem batch2922Part006_window15_piece1069 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1069=true := by kernel_check_true
private theorem batch2922Part006_window15_piece1070 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1070=true := by kernel_check_true
private theorem batch2922Part006_window15_piece1071 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1071=true := by kernel_check_true
private theorem batch2922Part006_window15 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 267 = true :=
  (join_windows (step := 48) (j := 267) (join_windows (step := 24) (j := 534) batch2922Part006_window15_piece1068 batch2922Part006_window15_piece1069) (join_windows (step := 24) (j := 535) batch2922Part006_window15_piece1070 batch2922Part006_window15_piece1071))
private theorem batch2922Part006_through15 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 16 = true := Projected.grow batch2922Part006_through14 batch2922Part006_window15
private theorem batch2922Part006_window16_piece1072 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1072=true := by kernel_check_true
private theorem batch2922Part006_window16_piece1073 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1073=true := by kernel_check_true
private theorem batch2922Part006_window16_piece1074 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1074=true := by kernel_check_true
private theorem batch2922Part006_window16_piece1075 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1075=true := by kernel_check_true
private theorem batch2922Part006_window16 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 268 = true :=
  (join_windows (step := 48) (j := 268) (join_windows (step := 24) (j := 536) batch2922Part006_window16_piece1072 batch2922Part006_window16_piece1073) (join_windows (step := 24) (j := 537) batch2922Part006_window16_piece1074 batch2922Part006_window16_piece1075))
private theorem batch2922Part006_through16 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 17 = true := Projected.grow batch2922Part006_through15 batch2922Part006_window16
private theorem batch2922Part006_window17_piece1076 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1076=true := by kernel_check_true
private theorem batch2922Part006_window17_piece1077 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1077=true := by kernel_check_true
private theorem batch2922Part006_window17_piece1078 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1078=true := by kernel_check_true
private theorem batch2922Part006_window17_piece1079 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1079=true := by kernel_check_true
private theorem batch2922Part006_window17 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 269 = true :=
  (join_windows (step := 48) (j := 269) (join_windows (step := 24) (j := 538) batch2922Part006_window17_piece1076 batch2922Part006_window17_piece1077) (join_windows (step := 24) (j := 539) batch2922Part006_window17_piece1078 batch2922Part006_window17_piece1079))
private theorem batch2922Part006_through17 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 18 = true := Projected.grow batch2922Part006_through16 batch2922Part006_window17
private theorem batch2922Part006_window18_piece1080 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1080=true := by kernel_check_true
private theorem batch2922Part006_window18_piece1081 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1081=true := by kernel_check_true
private theorem batch2922Part006_window18_piece1082 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1082=true := by kernel_check_true
private theorem batch2922Part006_window18_piece1083 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1083=true := by kernel_check_true
private theorem batch2922Part006_window18 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 270 = true :=
  (join_windows (step := 48) (j := 270) (join_windows (step := 24) (j := 540) batch2922Part006_window18_piece1080 batch2922Part006_window18_piece1081) (join_windows (step := 24) (j := 541) batch2922Part006_window18_piece1082 batch2922Part006_window18_piece1083))
private theorem batch2922Part006_through18 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 19 = true := Projected.grow batch2922Part006_through17 batch2922Part006_window18
private theorem batch2922Part006_window19_piece1084 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1084=true := by kernel_check_true
private theorem batch2922Part006_window19_piece1085 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1085=true := by kernel_check_true
private theorem batch2922Part006_window19_piece1086 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1086=true := by kernel_check_true
private theorem batch2922Part006_window19_piece1087 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1087=true := by kernel_check_true
private theorem batch2922Part006_window19 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 271 = true :=
  (join_windows (step := 48) (j := 271) (join_windows (step := 24) (j := 542) batch2922Part006_window19_piece1084 batch2922Part006_window19_piece1085) (join_windows (step := 24) (j := 543) batch2922Part006_window19_piece1086 batch2922Part006_window19_piece1087))
private theorem batch2922Part006_through19 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 20 = true := Projected.grow batch2922Part006_through18 batch2922Part006_window19
private theorem batch2922Part006_window20_piece1088 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1088=true := by kernel_check_true
private theorem batch2922Part006_window20_piece1089 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1089=true := by kernel_check_true
private theorem batch2922Part006_window20_piece1090 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1090=true := by kernel_check_true
private theorem batch2922Part006_window20_piece1091 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1091=true := by kernel_check_true
private theorem batch2922Part006_window20 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 272 = true :=
  (join_windows (step := 48) (j := 272) (join_windows (step := 24) (j := 544) batch2922Part006_window20_piece1088 batch2922Part006_window20_piece1089) (join_windows (step := 24) (j := 545) batch2922Part006_window20_piece1090 batch2922Part006_window20_piece1091))
private theorem batch2922Part006_through20 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 21 = true := Projected.grow batch2922Part006_through19 batch2922Part006_window20
private theorem batch2922Part006_window21_piece1092 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1092=true := by kernel_check_true
private theorem batch2922Part006_window21_piece1093 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1093=true := by kernel_check_true
private theorem batch2922Part006_window21_piece1094 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1094=true := by kernel_check_true
private theorem batch2922Part006_window21_piece1095 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1095=true := by kernel_check_true
private theorem batch2922Part006_window21 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 273 = true :=
  (join_windows (step := 48) (j := 273) (join_windows (step := 24) (j := 546) batch2922Part006_window21_piece1092 batch2922Part006_window21_piece1093) (join_windows (step := 24) (j := 547) batch2922Part006_window21_piece1094 batch2922Part006_window21_piece1095))
private theorem batch2922Part006_through21 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 22 = true := Projected.grow batch2922Part006_through20 batch2922Part006_window21
private theorem batch2922Part006_window22_piece1096 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1096=true := by kernel_check_true
private theorem batch2922Part006_window22_piece1097 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1097=true := by kernel_check_true
private theorem batch2922Part006_window22_piece1098 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1098=true := by kernel_check_true
private theorem batch2922Part006_window22_piece1099 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1099=true := by kernel_check_true
private theorem batch2922Part006_window22 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 274 = true :=
  (join_windows (step := 48) (j := 274) (join_windows (step := 24) (j := 548) batch2922Part006_window22_piece1096 batch2922Part006_window22_piece1097) (join_windows (step := 24) (j := 549) batch2922Part006_window22_piece1098 batch2922Part006_window22_piece1099))
private theorem batch2922Part006_through22 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 23 = true := Projected.grow batch2922Part006_through21 batch2922Part006_window22
private theorem batch2922Part006_window23_piece1100 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1100=true := by kernel_check_true
private theorem batch2922Part006_window23_piece1101 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1101=true := by kernel_check_true
private theorem batch2922Part006_window23_piece1102 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1102=true := by kernel_check_true
private theorem batch2922Part006_window23_piece1103 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1103=true := by kernel_check_true
private theorem batch2922Part006_window23 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 275 = true :=
  (join_windows (step := 48) (j := 275) (join_windows (step := 24) (j := 550) batch2922Part006_window23_piece1100 batch2922Part006_window23_piece1101) (join_windows (step := 24) (j := 551) batch2922Part006_window23_piece1102 batch2922Part006_window23_piece1103))
private theorem batch2922Part006_through23 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 24 = true := Projected.grow batch2922Part006_through22 batch2922Part006_window23
private theorem batch2922Part006_window24_piece1104 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1104=true := by kernel_check_true
private theorem batch2922Part006_window24_piece1105 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1105=true := by kernel_check_true
private theorem batch2922Part006_window24_piece1106 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1106=true := by kernel_check_true
private theorem batch2922Part006_window24_piece1107 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1107=true := by kernel_check_true
private theorem batch2922Part006_window24 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 276 = true :=
  (join_windows (step := 48) (j := 276) (join_windows (step := 24) (j := 552) batch2922Part006_window24_piece1104 batch2922Part006_window24_piece1105) (join_windows (step := 24) (j := 553) batch2922Part006_window24_piece1106 batch2922Part006_window24_piece1107))
private theorem batch2922Part006_through24 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 25 = true := Projected.grow batch2922Part006_through23 batch2922Part006_window24
private theorem batch2922Part006_window25_piece1108 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1108=true := by kernel_check_true
private theorem batch2922Part006_window25_piece1109 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1109=true := by kernel_check_true
private theorem batch2922Part006_window25_piece1110 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1110=true := by kernel_check_true
private theorem batch2922Part006_window25_piece1111 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1111=true := by kernel_check_true
private theorem batch2922Part006_window25 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 277 = true :=
  (join_windows (step := 48) (j := 277) (join_windows (step := 24) (j := 554) batch2922Part006_window25_piece1108 batch2922Part006_window25_piece1109) (join_windows (step := 24) (j := 555) batch2922Part006_window25_piece1110 batch2922Part006_window25_piece1111))
private theorem batch2922Part006_through25 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 26 = true := Projected.grow batch2922Part006_through24 batch2922Part006_window25
private theorem batch2922Part006_window26_piece1112 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1112=true := by kernel_check_true
private theorem batch2922Part006_window26_piece1113 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1113=true := by kernel_check_true
private theorem batch2922Part006_window26_piece1114 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1114=true := by kernel_check_true
private theorem batch2922Part006_window26_piece1115 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1115=true := by kernel_check_true
private theorem batch2922Part006_window26 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 278 = true :=
  (join_windows (step := 48) (j := 278) (join_windows (step := 24) (j := 556) batch2922Part006_window26_piece1112 batch2922Part006_window26_piece1113) (join_windows (step := 24) (j := 557) batch2922Part006_window26_piece1114 batch2922Part006_window26_piece1115))
private theorem batch2922Part006_through26 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 27 = true := Projected.grow batch2922Part006_through25 batch2922Part006_window26
private theorem batch2922Part006_window27_piece1116 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1116=true := by kernel_check_true
private theorem batch2922Part006_window27_piece1117 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1117=true := by kernel_check_true
private theorem batch2922Part006_window27_piece1118 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1118=true := by kernel_check_true
private theorem batch2922Part006_window27_piece1119 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1119=true := by kernel_check_true
private theorem batch2922Part006_window27 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 279 = true :=
  (join_windows (step := 48) (j := 279) (join_windows (step := 24) (j := 558) batch2922Part006_window27_piece1116 batch2922Part006_window27_piece1117) (join_windows (step := 24) (j := 559) batch2922Part006_window27_piece1118 batch2922Part006_window27_piece1119))
private theorem batch2922Part006_through27 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 28 = true := Projected.grow batch2922Part006_through26 batch2922Part006_window27
private theorem batch2922Part006_window28_piece1120 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1120=true := by kernel_check_true
private theorem batch2922Part006_window28_piece1121 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1121=true := by kernel_check_true
private theorem batch2922Part006_window28_piece1122 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1122=true := by kernel_check_true
private theorem batch2922Part006_window28_piece1123 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1123=true := by kernel_check_true
private theorem batch2922Part006_window28 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 280 = true :=
  (join_windows (step := 48) (j := 280) (join_windows (step := 24) (j := 560) batch2922Part006_window28_piece1120 batch2922Part006_window28_piece1121) (join_windows (step := 24) (j := 561) batch2922Part006_window28_piece1122 batch2922Part006_window28_piece1123))
private theorem batch2922Part006_through28 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 29 = true := Projected.grow batch2922Part006_through27 batch2922Part006_window28
private theorem batch2922Part006_window29_piece1124 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1124=true := by kernel_check_true
private theorem batch2922Part006_window29_piece1125 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1125=true := by kernel_check_true
private theorem batch2922Part006_window29_piece1126 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1126=true := by kernel_check_true
private theorem batch2922Part006_window29_piece1127 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1127=true := by kernel_check_true
private theorem batch2922Part006_window29 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 281 = true :=
  (join_windows (step := 48) (j := 281) (join_windows (step := 24) (j := 562) batch2922Part006_window29_piece1124 batch2922Part006_window29_piece1125) (join_windows (step := 24) (j := 563) batch2922Part006_window29_piece1126 batch2922Part006_window29_piece1127))
private theorem batch2922Part006_through29 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 30 = true := Projected.grow batch2922Part006_through28 batch2922Part006_window29
private theorem batch2922Part006_window30_piece1128 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1128=true := by kernel_check_true
private theorem batch2922Part006_window30_piece1129 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1129=true := by kernel_check_true
private theorem batch2922Part006_window30_piece1130 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1130=true := by kernel_check_true
private theorem batch2922Part006_window30_piece1131 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1131=true := by kernel_check_true
private theorem batch2922Part006_window30 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 282 = true :=
  (join_windows (step := 48) (j := 282) (join_windows (step := 24) (j := 564) batch2922Part006_window30_piece1128 batch2922Part006_window30_piece1129) (join_windows (step := 24) (j := 565) batch2922Part006_window30_piece1130 batch2922Part006_window30_piece1131))
private theorem batch2922Part006_through30 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 31 = true := Projected.grow batch2922Part006_through29 batch2922Part006_window30
private theorem batch2922Part006_window31_piece1132 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1132=true := by kernel_check_true
private theorem batch2922Part006_window31_piece1133 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1133=true := by kernel_check_true
private theorem batch2922Part006_window31_piece1134 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1134=true := by kernel_check_true
private theorem batch2922Part006_window31_piece1135 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1135=true := by kernel_check_true
private theorem batch2922Part006_window31 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 283 = true :=
  (join_windows (step := 48) (j := 283) (join_windows (step := 24) (j := 566) batch2922Part006_window31_piece1132 batch2922Part006_window31_piece1133) (join_windows (step := 24) (j := 567) batch2922Part006_window31_piece1134 batch2922Part006_window31_piece1135))
private theorem batch2922Part006_through31 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 32 = true := Projected.grow batch2922Part006_through30 batch2922Part006_window31
private theorem batch2922Part006_window32_piece1136 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1136=true := by kernel_check_true
private theorem batch2922Part006_window32_piece1137 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1137=true := by kernel_check_true
private theorem batch2922Part006_window32_piece1138 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1138=true := by kernel_check_true
private theorem batch2922Part006_window32_piece1139 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1139=true := by kernel_check_true
private theorem batch2922Part006_window32 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 284 = true :=
  (join_windows (step := 48) (j := 284) (join_windows (step := 24) (j := 568) batch2922Part006_window32_piece1136 batch2922Part006_window32_piece1137) (join_windows (step := 24) (j := 569) batch2922Part006_window32_piece1138 batch2922Part006_window32_piece1139))
private theorem batch2922Part006_through32 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 33 = true := Projected.grow batch2922Part006_through31 batch2922Part006_window32
private theorem batch2922Part006_window33_piece1140 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1140=true := by kernel_check_true
private theorem batch2922Part006_window33_piece1141 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1141=true := by kernel_check_true
private theorem batch2922Part006_window33_piece1142 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1142=true := by kernel_check_true
private theorem batch2922Part006_window33_piece1143 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1143=true := by kernel_check_true
private theorem batch2922Part006_window33 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 285 = true :=
  (join_windows (step := 48) (j := 285) (join_windows (step := 24) (j := 570) batch2922Part006_window33_piece1140 batch2922Part006_window33_piece1141) (join_windows (step := 24) (j := 571) batch2922Part006_window33_piece1142 batch2922Part006_window33_piece1143))
private theorem batch2922Part006_through33 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 34 = true := Projected.grow batch2922Part006_through32 batch2922Part006_window33
private theorem batch2922Part006_window34_piece1144 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1144=true := by kernel_check_true
private theorem batch2922Part006_window34_piece1145 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1145=true := by kernel_check_true
private theorem batch2922Part006_window34_piece1146 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1146=true := by kernel_check_true
private theorem batch2922Part006_window34_piece1147 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1147=true := by kernel_check_true
private theorem batch2922Part006_window34 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 286 = true :=
  (join_windows (step := 48) (j := 286) (join_windows (step := 24) (j := 572) batch2922Part006_window34_piece1144 batch2922Part006_window34_piece1145) (join_windows (step := 24) (j := 573) batch2922Part006_window34_piece1146 batch2922Part006_window34_piece1147))
private theorem batch2922Part006_through34 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 35 = true := Projected.grow batch2922Part006_through33 batch2922Part006_window34
private theorem batch2922Part006_window35_piece1148 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1148=true := by kernel_check_true
private theorem batch2922Part006_window35_piece1149 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1149=true := by kernel_check_true
private theorem batch2922Part006_window35_piece1150 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1150=true := by kernel_check_true
private theorem batch2922Part006_window35_piece1151 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1151=true := by kernel_check_true
private theorem batch2922Part006_window35 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 287 = true :=
  (join_windows (step := 48) (j := 287) (join_windows (step := 24) (j := 574) batch2922Part006_window35_piece1148 batch2922Part006_window35_piece1149) (join_windows (step := 24) (j := 575) batch2922Part006_window35_piece1150 batch2922Part006_window35_piece1151))
private theorem batch2922Part006_through35 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 36 = true := Projected.grow batch2922Part006_through34 batch2922Part006_window35
private theorem batch2922Part006_window36_piece1152 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1152=true := by kernel_check_true
private theorem batch2922Part006_window36_piece1153 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1153=true := by kernel_check_true
private theorem batch2922Part006_window36_piece1154 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1154=true := by kernel_check_true
private theorem batch2922Part006_window36_piece1155 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1155=true := by kernel_check_true
private theorem batch2922Part006_window36 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 288 = true :=
  (join_windows (step := 48) (j := 288) (join_windows (step := 24) (j := 576) batch2922Part006_window36_piece1152 batch2922Part006_window36_piece1153) (join_windows (step := 24) (j := 577) batch2922Part006_window36_piece1154 batch2922Part006_window36_piece1155))
private theorem batch2922Part006_through36 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 37 = true := Projected.grow batch2922Part006_through35 batch2922Part006_window36
private theorem batch2922Part006_window37_piece1156 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1156=true := by kernel_check_true
private theorem batch2922Part006_window37_piece1157 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1157=true := by kernel_check_true
private theorem batch2922Part006_window37_piece1158 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1158=true := by kernel_check_true
private theorem batch2922Part006_window37_piece1159 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1159=true := by kernel_check_true
private theorem batch2922Part006_window37 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 289 = true :=
  (join_windows (step := 48) (j := 289) (join_windows (step := 24) (j := 578) batch2922Part006_window37_piece1156 batch2922Part006_window37_piece1157) (join_windows (step := 24) (j := 579) batch2922Part006_window37_piece1158 batch2922Part006_window37_piece1159))
private theorem batch2922Part006_through37 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 38 = true := Projected.grow batch2922Part006_through36 batch2922Part006_window37
private theorem batch2922Part006_window38_piece1160 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1160=true := by kernel_check_true
private theorem batch2922Part006_window38_piece1161 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1161=true := by kernel_check_true
private theorem batch2922Part006_window38_piece1162 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1162=true := by kernel_check_true
private theorem batch2922Part006_window38_piece1163 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1163=true := by kernel_check_true
private theorem batch2922Part006_window38 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 290 = true :=
  (join_windows (step := 48) (j := 290) (join_windows (step := 24) (j := 580) batch2922Part006_window38_piece1160 batch2922Part006_window38_piece1161) (join_windows (step := 24) (j := 581) batch2922Part006_window38_piece1162 batch2922Part006_window38_piece1163))
private theorem batch2922Part006_through38 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 39 = true := Projected.grow batch2922Part006_through37 batch2922Part006_window38
private theorem batch2922Part006_window39_piece1164 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1164=true := by kernel_check_true
private theorem batch2922Part006_window39_piece1165 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1165=true := by kernel_check_true
private theorem batch2922Part006_window39_piece1166 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1166=true := by kernel_check_true
private theorem batch2922Part006_window39_piece1167 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1167=true := by kernel_check_true
private theorem batch2922Part006_window39 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 291 = true :=
  (join_windows (step := 48) (j := 291) (join_windows (step := 24) (j := 582) batch2922Part006_window39_piece1164 batch2922Part006_window39_piece1165) (join_windows (step := 24) (j := 583) batch2922Part006_window39_piece1166 batch2922Part006_window39_piece1167))
private theorem batch2922Part006_through39 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 40 = true := Projected.grow batch2922Part006_through38 batch2922Part006_window39
private theorem batch2922Part006_window40_piece1168 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1168=true := by kernel_check_true
private theorem batch2922Part006_window40_piece1169 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1169=true := by kernel_check_true
private theorem batch2922Part006_window40_piece1170 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1170=true := by kernel_check_true
private theorem batch2922Part006_window40_piece1171 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1171=true := by kernel_check_true
private theorem batch2922Part006_window40 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 292 = true :=
  (join_windows (step := 48) (j := 292) (join_windows (step := 24) (j := 584) batch2922Part006_window40_piece1168 batch2922Part006_window40_piece1169) (join_windows (step := 24) (j := 585) batch2922Part006_window40_piece1170 batch2922Part006_window40_piece1171))
private theorem batch2922Part006_through40 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 41 = true := Projected.grow batch2922Part006_through39 batch2922Part006_window40
private theorem batch2922Part006_window41_piece1172 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1172=true := by kernel_check_true
private theorem batch2922Part006_window41_piece1173 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1173=true := by kernel_check_true
private theorem batch2922Part006_window41_piece1174 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1174=true := by kernel_check_true
private theorem batch2922Part006_window41_piece1175 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1175=true := by kernel_check_true
private theorem batch2922Part006_window41 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 293 = true :=
  (join_windows (step := 48) (j := 293) (join_windows (step := 24) (j := 586) batch2922Part006_window41_piece1172 batch2922Part006_window41_piece1173) (join_windows (step := 24) (j := 587) batch2922Part006_window41_piece1174 batch2922Part006_window41_piece1175))
private theorem batch2922Part006_through41 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 42 = true := Projected.grow batch2922Part006_through40 batch2922Part006_window41
theorem batch2922Part006 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 252 42 = true := batch2922Part006_through41

end Levine.BookPair.IntegerChecks
