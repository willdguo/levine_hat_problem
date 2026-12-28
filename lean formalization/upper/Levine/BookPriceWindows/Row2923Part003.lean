import Levine.BookPairClassNumbers.Part057
import Levine.BookPairPriceData.Part057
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


private theorem batch2923Part003_initial : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 0 = true := rfl
private theorem batch2923Part003_window0_piece1008 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1008=true := by kernel_check_true
private theorem batch2923Part003_window0_piece1009 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1009=true := by kernel_check_true
private theorem batch2923Part003_window0_piece1010 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1010=true := by kernel_check_true
private theorem batch2923Part003_window0_piece1011 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1011=true := by kernel_check_true
private theorem batch2923Part003_window0_piece1012 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1012=true := by kernel_check_true
private theorem batch2923Part003_window0_piece1013 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1013=true := by kernel_check_true
private theorem batch2923Part003_window0_piece1014 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1014=true := by kernel_check_true
private theorem batch2923Part003_window0_piece1015 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1015=true := by kernel_check_true
private theorem batch2923Part003_window0 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 = true :=
  (join_windows (step := 48) (j := 126) (join_windows (step := 24) (j := 252) (join_windows (step := 12) (j := 504) batch2923Part003_window0_piece1008 batch2923Part003_window0_piece1009) (join_windows (step := 12) (j := 505) batch2923Part003_window0_piece1010 batch2923Part003_window0_piece1011)) (join_windows (step := 24) (j := 253) (join_windows (step := 12) (j := 506) batch2923Part003_window0_piece1012 batch2923Part003_window0_piece1013) (join_windows (step := 12) (j := 507) batch2923Part003_window0_piece1014 batch2923Part003_window0_piece1015)))
private theorem batch2923Part003_through0 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 1 = true := Projected.grow batch2923Part003_initial batch2923Part003_window0
private theorem batch2923Part003_window1_piece1016 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1016=true := by kernel_check_true
private theorem batch2923Part003_window1_piece1017 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1017=true := by kernel_check_true
private theorem batch2923Part003_window1_piece1018 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1018=true := by kernel_check_true
private theorem batch2923Part003_window1_piece1019 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1019=true := by kernel_check_true
private theorem batch2923Part003_window1_piece1020 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1020=true := by kernel_check_true
private theorem batch2923Part003_window1_piece1021 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1021=true := by kernel_check_true
private theorem batch2923Part003_window1_piece1022 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1022=true := by kernel_check_true
private theorem batch2923Part003_window1_piece1023 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1023=true := by kernel_check_true
private theorem batch2923Part003_window1 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 127 = true :=
  (join_windows (step := 48) (j := 127) (join_windows (step := 24) (j := 254) (join_windows (step := 12) (j := 508) batch2923Part003_window1_piece1016 batch2923Part003_window1_piece1017) (join_windows (step := 12) (j := 509) batch2923Part003_window1_piece1018 batch2923Part003_window1_piece1019)) (join_windows (step := 24) (j := 255) (join_windows (step := 12) (j := 510) batch2923Part003_window1_piece1020 batch2923Part003_window1_piece1021) (join_windows (step := 12) (j := 511) batch2923Part003_window1_piece1022 batch2923Part003_window1_piece1023)))
private theorem batch2923Part003_through1 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 2 = true := Projected.grow batch2923Part003_through0 batch2923Part003_window1
private theorem batch2923Part003_window2_piece1024 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1024=true := by kernel_check_true
private theorem batch2923Part003_window2_piece1025 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1025=true := by kernel_check_true
private theorem batch2923Part003_window2_piece1026 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1026=true := by kernel_check_true
private theorem batch2923Part003_window2_piece1027 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1027=true := by kernel_check_true
private theorem batch2923Part003_window2_piece1028 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1028=true := by kernel_check_true
private theorem batch2923Part003_window2_piece1029 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1029=true := by kernel_check_true
private theorem batch2923Part003_window2_piece1030 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1030=true := by kernel_check_true
private theorem batch2923Part003_window2_piece1031 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1031=true := by kernel_check_true
private theorem batch2923Part003_window2 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 128 = true :=
  (join_windows (step := 48) (j := 128) (join_windows (step := 24) (j := 256) (join_windows (step := 12) (j := 512) batch2923Part003_window2_piece1024 batch2923Part003_window2_piece1025) (join_windows (step := 12) (j := 513) batch2923Part003_window2_piece1026 batch2923Part003_window2_piece1027)) (join_windows (step := 24) (j := 257) (join_windows (step := 12) (j := 514) batch2923Part003_window2_piece1028 batch2923Part003_window2_piece1029) (join_windows (step := 12) (j := 515) batch2923Part003_window2_piece1030 batch2923Part003_window2_piece1031)))
private theorem batch2923Part003_through2 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 3 = true := Projected.grow batch2923Part003_through1 batch2923Part003_window2
private theorem batch2923Part003_window3_piece1032 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1032=true := by kernel_check_true
private theorem batch2923Part003_window3_piece1033 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1033=true := by kernel_check_true
private theorem batch2923Part003_window3_piece1034 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1034=true := by kernel_check_true
private theorem batch2923Part003_window3_piece1035 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1035=true := by kernel_check_true
private theorem batch2923Part003_window3_piece1036 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1036=true := by kernel_check_true
private theorem batch2923Part003_window3_piece1037 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1037=true := by kernel_check_true
private theorem batch2923Part003_window3_piece1038 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1038=true := by kernel_check_true
private theorem batch2923Part003_window3_piece1039 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1039=true := by kernel_check_true
private theorem batch2923Part003_window3 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 129 = true :=
  (join_windows (step := 48) (j := 129) (join_windows (step := 24) (j := 258) (join_windows (step := 12) (j := 516) batch2923Part003_window3_piece1032 batch2923Part003_window3_piece1033) (join_windows (step := 12) (j := 517) batch2923Part003_window3_piece1034 batch2923Part003_window3_piece1035)) (join_windows (step := 24) (j := 259) (join_windows (step := 12) (j := 518) batch2923Part003_window3_piece1036 batch2923Part003_window3_piece1037) (join_windows (step := 12) (j := 519) batch2923Part003_window3_piece1038 batch2923Part003_window3_piece1039)))
private theorem batch2923Part003_through3 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 4 = true := Projected.grow batch2923Part003_through2 batch2923Part003_window3
private theorem batch2923Part003_window4_piece1040 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1040=true := by kernel_check_true
private theorem batch2923Part003_window4_piece1041 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1041=true := by kernel_check_true
private theorem batch2923Part003_window4_piece1042 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1042=true := by kernel_check_true
private theorem batch2923Part003_window4_piece1043 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1043=true := by kernel_check_true
private theorem batch2923Part003_window4_piece1044 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1044=true := by kernel_check_true
private theorem batch2923Part003_window4_piece1045 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1045=true := by kernel_check_true
private theorem batch2923Part003_window4_piece1046 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1046=true := by kernel_check_true
private theorem batch2923Part003_window4_piece1047 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1047=true := by kernel_check_true
private theorem batch2923Part003_window4 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 130 = true :=
  (join_windows (step := 48) (j := 130) (join_windows (step := 24) (j := 260) (join_windows (step := 12) (j := 520) batch2923Part003_window4_piece1040 batch2923Part003_window4_piece1041) (join_windows (step := 12) (j := 521) batch2923Part003_window4_piece1042 batch2923Part003_window4_piece1043)) (join_windows (step := 24) (j := 261) (join_windows (step := 12) (j := 522) batch2923Part003_window4_piece1044 batch2923Part003_window4_piece1045) (join_windows (step := 12) (j := 523) batch2923Part003_window4_piece1046 batch2923Part003_window4_piece1047)))
private theorem batch2923Part003_through4 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 5 = true := Projected.grow batch2923Part003_through3 batch2923Part003_window4
private theorem batch2923Part003_window5_piece1048 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1048=true := by kernel_check_true
private theorem batch2923Part003_window5_piece1049 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1049=true := by kernel_check_true
private theorem batch2923Part003_window5_piece1050 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1050=true := by kernel_check_true
private theorem batch2923Part003_window5_piece1051 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1051=true := by kernel_check_true
private theorem batch2923Part003_window5_piece1052 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1052=true := by kernel_check_true
private theorem batch2923Part003_window5_piece1053 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1053=true := by kernel_check_true
private theorem batch2923Part003_window5_piece1054 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1054=true := by kernel_check_true
private theorem batch2923Part003_window5_piece1055 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1055=true := by kernel_check_true
private theorem batch2923Part003_window5 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 131 = true :=
  (join_windows (step := 48) (j := 131) (join_windows (step := 24) (j := 262) (join_windows (step := 12) (j := 524) batch2923Part003_window5_piece1048 batch2923Part003_window5_piece1049) (join_windows (step := 12) (j := 525) batch2923Part003_window5_piece1050 batch2923Part003_window5_piece1051)) (join_windows (step := 24) (j := 263) (join_windows (step := 12) (j := 526) batch2923Part003_window5_piece1052 batch2923Part003_window5_piece1053) (join_windows (step := 12) (j := 527) batch2923Part003_window5_piece1054 batch2923Part003_window5_piece1055)))
private theorem batch2923Part003_through5 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 6 = true := Projected.grow batch2923Part003_through4 batch2923Part003_window5
private theorem batch2923Part003_window6_piece1056 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1056=true := by kernel_check_true
private theorem batch2923Part003_window6_piece1057 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1057=true := by kernel_check_true
private theorem batch2923Part003_window6_piece1058 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1058=true := by kernel_check_true
private theorem batch2923Part003_window6_piece1059 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1059=true := by kernel_check_true
private theorem batch2923Part003_window6_piece1060 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1060=true := by kernel_check_true
private theorem batch2923Part003_window6_piece1061 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1061=true := by kernel_check_true
private theorem batch2923Part003_window6_piece1062 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1062=true := by kernel_check_true
private theorem batch2923Part003_window6_piece1063 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1063=true := by kernel_check_true
private theorem batch2923Part003_window6 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 132 = true :=
  (join_windows (step := 48) (j := 132) (join_windows (step := 24) (j := 264) (join_windows (step := 12) (j := 528) batch2923Part003_window6_piece1056 batch2923Part003_window6_piece1057) (join_windows (step := 12) (j := 529) batch2923Part003_window6_piece1058 batch2923Part003_window6_piece1059)) (join_windows (step := 24) (j := 265) (join_windows (step := 12) (j := 530) batch2923Part003_window6_piece1060 batch2923Part003_window6_piece1061) (join_windows (step := 12) (j := 531) batch2923Part003_window6_piece1062 batch2923Part003_window6_piece1063)))
private theorem batch2923Part003_through6 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 7 = true := Projected.grow batch2923Part003_through5 batch2923Part003_window6
private theorem batch2923Part003_window7_piece1064 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1064=true := by kernel_check_true
private theorem batch2923Part003_window7_piece1065 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1065=true := by kernel_check_true
private theorem batch2923Part003_window7_piece1066 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1066=true := by kernel_check_true
private theorem batch2923Part003_window7_piece1067 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1067=true := by kernel_check_true
private theorem batch2923Part003_window7_piece1068 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1068=true := by kernel_check_true
private theorem batch2923Part003_window7_piece1069 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1069=true := by kernel_check_true
private theorem batch2923Part003_window7_piece1070 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1070=true := by kernel_check_true
private theorem batch2923Part003_window7_piece1071 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1071=true := by kernel_check_true
private theorem batch2923Part003_window7 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 133 = true :=
  (join_windows (step := 48) (j := 133) (join_windows (step := 24) (j := 266) (join_windows (step := 12) (j := 532) batch2923Part003_window7_piece1064 batch2923Part003_window7_piece1065) (join_windows (step := 12) (j := 533) batch2923Part003_window7_piece1066 batch2923Part003_window7_piece1067)) (join_windows (step := 24) (j := 267) (join_windows (step := 12) (j := 534) batch2923Part003_window7_piece1068 batch2923Part003_window7_piece1069) (join_windows (step := 12) (j := 535) batch2923Part003_window7_piece1070 batch2923Part003_window7_piece1071)))
private theorem batch2923Part003_through7 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 8 = true := Projected.grow batch2923Part003_through6 batch2923Part003_window7
private theorem batch2923Part003_window8_piece1072 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1072=true := by kernel_check_true
private theorem batch2923Part003_window8_piece1073 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1073=true := by kernel_check_true
private theorem batch2923Part003_window8_piece1074 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1074=true := by kernel_check_true
private theorem batch2923Part003_window8_piece1075 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1075=true := by kernel_check_true
private theorem batch2923Part003_window8_piece1076 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1076=true := by kernel_check_true
private theorem batch2923Part003_window8_piece1077 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1077=true := by kernel_check_true
private theorem batch2923Part003_window8_piece1078 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1078=true := by kernel_check_true
private theorem batch2923Part003_window8_piece1079 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1079=true := by kernel_check_true
private theorem batch2923Part003_window8 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 134 = true :=
  (join_windows (step := 48) (j := 134) (join_windows (step := 24) (j := 268) (join_windows (step := 12) (j := 536) batch2923Part003_window8_piece1072 batch2923Part003_window8_piece1073) (join_windows (step := 12) (j := 537) batch2923Part003_window8_piece1074 batch2923Part003_window8_piece1075)) (join_windows (step := 24) (j := 269) (join_windows (step := 12) (j := 538) batch2923Part003_window8_piece1076 batch2923Part003_window8_piece1077) (join_windows (step := 12) (j := 539) batch2923Part003_window8_piece1078 batch2923Part003_window8_piece1079)))
private theorem batch2923Part003_through8 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 9 = true := Projected.grow batch2923Part003_through7 batch2923Part003_window8
private theorem batch2923Part003_window9_piece1080 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1080=true := by kernel_check_true
private theorem batch2923Part003_window9_piece1081 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1081=true := by kernel_check_true
private theorem batch2923Part003_window9_piece1082 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1082=true := by kernel_check_true
private theorem batch2923Part003_window9_piece1083 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1083=true := by kernel_check_true
private theorem batch2923Part003_window9_piece1084 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1084=true := by kernel_check_true
private theorem batch2923Part003_window9_piece1085 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1085=true := by kernel_check_true
private theorem batch2923Part003_window9_piece1086 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1086=true := by kernel_check_true
private theorem batch2923Part003_window9_piece1087 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1087=true := by kernel_check_true
private theorem batch2923Part003_window9 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 135 = true :=
  (join_windows (step := 48) (j := 135) (join_windows (step := 24) (j := 270) (join_windows (step := 12) (j := 540) batch2923Part003_window9_piece1080 batch2923Part003_window9_piece1081) (join_windows (step := 12) (j := 541) batch2923Part003_window9_piece1082 batch2923Part003_window9_piece1083)) (join_windows (step := 24) (j := 271) (join_windows (step := 12) (j := 542) batch2923Part003_window9_piece1084 batch2923Part003_window9_piece1085) (join_windows (step := 12) (j := 543) batch2923Part003_window9_piece1086 batch2923Part003_window9_piece1087)))
private theorem batch2923Part003_through9 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 10 = true := Projected.grow batch2923Part003_through8 batch2923Part003_window9
private theorem batch2923Part003_window10_piece1088 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1088=true := by kernel_check_true
private theorem batch2923Part003_window10_piece1089 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1089=true := by kernel_check_true
private theorem batch2923Part003_window10_piece1090 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1090=true := by kernel_check_true
private theorem batch2923Part003_window10_piece1091 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1091=true := by kernel_check_true
private theorem batch2923Part003_window10_piece1092 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1092=true := by kernel_check_true
private theorem batch2923Part003_window10_piece1093 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1093=true := by kernel_check_true
private theorem batch2923Part003_window10_piece1094 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1094=true := by kernel_check_true
private theorem batch2923Part003_window10_piece1095 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1095=true := by kernel_check_true
private theorem batch2923Part003_window10 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 136 = true :=
  (join_windows (step := 48) (j := 136) (join_windows (step := 24) (j := 272) (join_windows (step := 12) (j := 544) batch2923Part003_window10_piece1088 batch2923Part003_window10_piece1089) (join_windows (step := 12) (j := 545) batch2923Part003_window10_piece1090 batch2923Part003_window10_piece1091)) (join_windows (step := 24) (j := 273) (join_windows (step := 12) (j := 546) batch2923Part003_window10_piece1092 batch2923Part003_window10_piece1093) (join_windows (step := 12) (j := 547) batch2923Part003_window10_piece1094 batch2923Part003_window10_piece1095)))
private theorem batch2923Part003_through10 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 11 = true := Projected.grow batch2923Part003_through9 batch2923Part003_window10
private theorem batch2923Part003_window11_piece1096 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1096=true := by kernel_check_true
private theorem batch2923Part003_window11_piece1097 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1097=true := by kernel_check_true
private theorem batch2923Part003_window11_piece1098 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1098=true := by kernel_check_true
private theorem batch2923Part003_window11_piece1099 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1099=true := by kernel_check_true
private theorem batch2923Part003_window11_piece1100 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1100=true := by kernel_check_true
private theorem batch2923Part003_window11_piece1101 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1101=true := by kernel_check_true
private theorem batch2923Part003_window11_piece1102 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1102=true := by kernel_check_true
private theorem batch2923Part003_window11_piece1103 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1103=true := by kernel_check_true
private theorem batch2923Part003_window11 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 137 = true :=
  (join_windows (step := 48) (j := 137) (join_windows (step := 24) (j := 274) (join_windows (step := 12) (j := 548) batch2923Part003_window11_piece1096 batch2923Part003_window11_piece1097) (join_windows (step := 12) (j := 549) batch2923Part003_window11_piece1098 batch2923Part003_window11_piece1099)) (join_windows (step := 24) (j := 275) (join_windows (step := 12) (j := 550) batch2923Part003_window11_piece1100 batch2923Part003_window11_piece1101) (join_windows (step := 12) (j := 551) batch2923Part003_window11_piece1102 batch2923Part003_window11_piece1103)))
private theorem batch2923Part003_through11 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 12 = true := Projected.grow batch2923Part003_through10 batch2923Part003_window11
private theorem batch2923Part003_window12_piece1104 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1104=true := by kernel_check_true
private theorem batch2923Part003_window12_piece1105 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1105=true := by kernel_check_true
private theorem batch2923Part003_window12_piece1106 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1106=true := by kernel_check_true
private theorem batch2923Part003_window12_piece1107 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1107=true := by kernel_check_true
private theorem batch2923Part003_window12_piece1108 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1108=true := by kernel_check_true
private theorem batch2923Part003_window12_piece1109 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1109=true := by kernel_check_true
private theorem batch2923Part003_window12_piece1110 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1110=true := by kernel_check_true
private theorem batch2923Part003_window12_piece1111 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1111=true := by kernel_check_true
private theorem batch2923Part003_window12 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 138 = true :=
  (join_windows (step := 48) (j := 138) (join_windows (step := 24) (j := 276) (join_windows (step := 12) (j := 552) batch2923Part003_window12_piece1104 batch2923Part003_window12_piece1105) (join_windows (step := 12) (j := 553) batch2923Part003_window12_piece1106 batch2923Part003_window12_piece1107)) (join_windows (step := 24) (j := 277) (join_windows (step := 12) (j := 554) batch2923Part003_window12_piece1108 batch2923Part003_window12_piece1109) (join_windows (step := 12) (j := 555) batch2923Part003_window12_piece1110 batch2923Part003_window12_piece1111)))
private theorem batch2923Part003_through12 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 13 = true := Projected.grow batch2923Part003_through11 batch2923Part003_window12
private theorem batch2923Part003_window13_piece1112 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1112=true := by kernel_check_true
private theorem batch2923Part003_window13_piece1113 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1113=true := by kernel_check_true
private theorem batch2923Part003_window13_piece1114 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1114=true := by kernel_check_true
private theorem batch2923Part003_window13_piece1115 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1115=true := by kernel_check_true
private theorem batch2923Part003_window13_piece1116 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1116=true := by kernel_check_true
private theorem batch2923Part003_window13_piece1117 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1117=true := by kernel_check_true
private theorem batch2923Part003_window13_piece1118 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1118=true := by kernel_check_true
private theorem batch2923Part003_window13_piece1119 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1119=true := by kernel_check_true
private theorem batch2923Part003_window13 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 139 = true :=
  (join_windows (step := 48) (j := 139) (join_windows (step := 24) (j := 278) (join_windows (step := 12) (j := 556) batch2923Part003_window13_piece1112 batch2923Part003_window13_piece1113) (join_windows (step := 12) (j := 557) batch2923Part003_window13_piece1114 batch2923Part003_window13_piece1115)) (join_windows (step := 24) (j := 279) (join_windows (step := 12) (j := 558) batch2923Part003_window13_piece1116 batch2923Part003_window13_piece1117) (join_windows (step := 12) (j := 559) batch2923Part003_window13_piece1118 batch2923Part003_window13_piece1119)))
private theorem batch2923Part003_through13 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 14 = true := Projected.grow batch2923Part003_through12 batch2923Part003_window13
private theorem batch2923Part003_window14_piece1120 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1120=true := by kernel_check_true
private theorem batch2923Part003_window14_piece1121 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1121=true := by kernel_check_true
private theorem batch2923Part003_window14_piece1122 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1122=true := by kernel_check_true
private theorem batch2923Part003_window14_piece1123 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1123=true := by kernel_check_true
private theorem batch2923Part003_window14_piece1124 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1124=true := by kernel_check_true
private theorem batch2923Part003_window14_piece1125 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1125=true := by kernel_check_true
private theorem batch2923Part003_window14_piece1126 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1126=true := by kernel_check_true
private theorem batch2923Part003_window14_piece1127 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1127=true := by kernel_check_true
private theorem batch2923Part003_window14 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 140 = true :=
  (join_windows (step := 48) (j := 140) (join_windows (step := 24) (j := 280) (join_windows (step := 12) (j := 560) batch2923Part003_window14_piece1120 batch2923Part003_window14_piece1121) (join_windows (step := 12) (j := 561) batch2923Part003_window14_piece1122 batch2923Part003_window14_piece1123)) (join_windows (step := 24) (j := 281) (join_windows (step := 12) (j := 562) batch2923Part003_window14_piece1124 batch2923Part003_window14_piece1125) (join_windows (step := 12) (j := 563) batch2923Part003_window14_piece1126 batch2923Part003_window14_piece1127)))
private theorem batch2923Part003_through14 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 15 = true := Projected.grow batch2923Part003_through13 batch2923Part003_window14
private theorem batch2923Part003_window15_piece1128 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1128=true := by kernel_check_true
private theorem batch2923Part003_window15_piece1129 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1129=true := by kernel_check_true
private theorem batch2923Part003_window15_piece1130 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1130=true := by kernel_check_true
private theorem batch2923Part003_window15_piece1131 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1131=true := by kernel_check_true
private theorem batch2923Part003_window15_piece1132 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1132=true := by kernel_check_true
private theorem batch2923Part003_window15_piece1133 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1133=true := by kernel_check_true
private theorem batch2923Part003_window15_piece1134 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1134=true := by kernel_check_true
private theorem batch2923Part003_window15_piece1135 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1135=true := by kernel_check_true
private theorem batch2923Part003_window15 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 141 = true :=
  (join_windows (step := 48) (j := 141) (join_windows (step := 24) (j := 282) (join_windows (step := 12) (j := 564) batch2923Part003_window15_piece1128 batch2923Part003_window15_piece1129) (join_windows (step := 12) (j := 565) batch2923Part003_window15_piece1130 batch2923Part003_window15_piece1131)) (join_windows (step := 24) (j := 283) (join_windows (step := 12) (j := 566) batch2923Part003_window15_piece1132 batch2923Part003_window15_piece1133) (join_windows (step := 12) (j := 567) batch2923Part003_window15_piece1134 batch2923Part003_window15_piece1135)))
private theorem batch2923Part003_through15 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 16 = true := Projected.grow batch2923Part003_through14 batch2923Part003_window15
private theorem batch2923Part003_window16_piece1136 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1136=true := by kernel_check_true
private theorem batch2923Part003_window16_piece1137 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1137=true := by kernel_check_true
private theorem batch2923Part003_window16_piece1138 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1138=true := by kernel_check_true
private theorem batch2923Part003_window16_piece1139 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1139=true := by kernel_check_true
private theorem batch2923Part003_window16_piece1140 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1140=true := by kernel_check_true
private theorem batch2923Part003_window16_piece1141 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1141=true := by kernel_check_true
private theorem batch2923Part003_window16_piece1142 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1142=true := by kernel_check_true
private theorem batch2923Part003_window16_piece1143 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1143=true := by kernel_check_true
private theorem batch2923Part003_window16 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 142 = true :=
  (join_windows (step := 48) (j := 142) (join_windows (step := 24) (j := 284) (join_windows (step := 12) (j := 568) batch2923Part003_window16_piece1136 batch2923Part003_window16_piece1137) (join_windows (step := 12) (j := 569) batch2923Part003_window16_piece1138 batch2923Part003_window16_piece1139)) (join_windows (step := 24) (j := 285) (join_windows (step := 12) (j := 570) batch2923Part003_window16_piece1140 batch2923Part003_window16_piece1141) (join_windows (step := 12) (j := 571) batch2923Part003_window16_piece1142 batch2923Part003_window16_piece1143)))
private theorem batch2923Part003_through16 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 17 = true := Projected.grow batch2923Part003_through15 batch2923Part003_window16
private theorem batch2923Part003_window17_piece1144 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1144=true := by kernel_check_true
private theorem batch2923Part003_window17_piece1145 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1145=true := by kernel_check_true
private theorem batch2923Part003_window17_piece1146 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1146=true := by kernel_check_true
private theorem batch2923Part003_window17_piece1147 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1147=true := by kernel_check_true
private theorem batch2923Part003_window17_piece1148 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1148=true := by kernel_check_true
private theorem batch2923Part003_window17_piece1149 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1149=true := by kernel_check_true
private theorem batch2923Part003_window17_piece1150 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1150=true := by kernel_check_true
private theorem batch2923Part003_window17_piece1151 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1151=true := by kernel_check_true
private theorem batch2923Part003_window17 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 143 = true :=
  (join_windows (step := 48) (j := 143) (join_windows (step := 24) (j := 286) (join_windows (step := 12) (j := 572) batch2923Part003_window17_piece1144 batch2923Part003_window17_piece1145) (join_windows (step := 12) (j := 573) batch2923Part003_window17_piece1146 batch2923Part003_window17_piece1147)) (join_windows (step := 24) (j := 287) (join_windows (step := 12) (j := 574) batch2923Part003_window17_piece1148 batch2923Part003_window17_piece1149) (join_windows (step := 12) (j := 575) batch2923Part003_window17_piece1150 batch2923Part003_window17_piece1151)))
private theorem batch2923Part003_through17 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 18 = true := Projected.grow batch2923Part003_through16 batch2923Part003_window17
private theorem batch2923Part003_window18_piece1152 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1152=true := by kernel_check_true
private theorem batch2923Part003_window18_piece1153 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1153=true := by kernel_check_true
private theorem batch2923Part003_window18_piece1154 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1154=true := by kernel_check_true
private theorem batch2923Part003_window18_piece1155 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1155=true := by kernel_check_true
private theorem batch2923Part003_window18_piece1156 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1156=true := by kernel_check_true
private theorem batch2923Part003_window18_piece1157 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1157=true := by kernel_check_true
private theorem batch2923Part003_window18_piece1158 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1158=true := by kernel_check_true
private theorem batch2923Part003_window18_piece1159 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1159=true := by kernel_check_true
private theorem batch2923Part003_window18 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 144 = true :=
  (join_windows (step := 48) (j := 144) (join_windows (step := 24) (j := 288) (join_windows (step := 12) (j := 576) batch2923Part003_window18_piece1152 batch2923Part003_window18_piece1153) (join_windows (step := 12) (j := 577) batch2923Part003_window18_piece1154 batch2923Part003_window18_piece1155)) (join_windows (step := 24) (j := 289) (join_windows (step := 12) (j := 578) batch2923Part003_window18_piece1156 batch2923Part003_window18_piece1157) (join_windows (step := 12) (j := 579) batch2923Part003_window18_piece1158 batch2923Part003_window18_piece1159)))
private theorem batch2923Part003_through18 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 19 = true := Projected.grow batch2923Part003_through17 batch2923Part003_window18
private theorem batch2923Part003_window19_piece1160 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1160=true := by kernel_check_true
private theorem batch2923Part003_window19_piece1161 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1161=true := by kernel_check_true
private theorem batch2923Part003_window19_piece1162 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1162=true := by kernel_check_true
private theorem batch2923Part003_window19_piece1163 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1163=true := by kernel_check_true
private theorem batch2923Part003_window19_piece1164 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1164=true := by kernel_check_true
private theorem batch2923Part003_window19_piece1165 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1165=true := by kernel_check_true
private theorem batch2923Part003_window19_piece1166 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1166=true := by kernel_check_true
private theorem batch2923Part003_window19_piece1167 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1167=true := by kernel_check_true
private theorem batch2923Part003_window19 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 145 = true :=
  (join_windows (step := 48) (j := 145) (join_windows (step := 24) (j := 290) (join_windows (step := 12) (j := 580) batch2923Part003_window19_piece1160 batch2923Part003_window19_piece1161) (join_windows (step := 12) (j := 581) batch2923Part003_window19_piece1162 batch2923Part003_window19_piece1163)) (join_windows (step := 24) (j := 291) (join_windows (step := 12) (j := 582) batch2923Part003_window19_piece1164 batch2923Part003_window19_piece1165) (join_windows (step := 12) (j := 583) batch2923Part003_window19_piece1166 batch2923Part003_window19_piece1167)))
private theorem batch2923Part003_through19 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 20 = true := Projected.grow batch2923Part003_through18 batch2923Part003_window19
private theorem batch2923Part003_window20_piece1168 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1168=true := by kernel_check_true
private theorem batch2923Part003_window20_piece1169 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1169=true := by kernel_check_true
private theorem batch2923Part003_window20_piece1170 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1170=true := by kernel_check_true
private theorem batch2923Part003_window20_piece1171 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1171=true := by kernel_check_true
private theorem batch2923Part003_window20_piece1172 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1172=true := by kernel_check_true
private theorem batch2923Part003_window20_piece1173 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1173=true := by kernel_check_true
private theorem batch2923Part003_window20_piece1174 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1174=true := by kernel_check_true
private theorem batch2923Part003_window20_piece1175 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1175=true := by kernel_check_true
private theorem batch2923Part003_window20 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 146 = true :=
  (join_windows (step := 48) (j := 146) (join_windows (step := 24) (j := 292) (join_windows (step := 12) (j := 584) batch2923Part003_window20_piece1168 batch2923Part003_window20_piece1169) (join_windows (step := 12) (j := 585) batch2923Part003_window20_piece1170 batch2923Part003_window20_piece1171)) (join_windows (step := 24) (j := 293) (join_windows (step := 12) (j := 586) batch2923Part003_window20_piece1172 batch2923Part003_window20_piece1173) (join_windows (step := 12) (j := 587) batch2923Part003_window20_piece1174 batch2923Part003_window20_piece1175)))
private theorem batch2923Part003_through20 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 21 = true := Projected.grow batch2923Part003_through19 batch2923Part003_window20
private theorem batch2923Part003_window21_piece1176 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1176=true := by kernel_check_true
private theorem batch2923Part003_window21_piece1177 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1177=true := by kernel_check_true
private theorem batch2923Part003_window21_piece1178 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1178=true := by kernel_check_true
private theorem batch2923Part003_window21_piece1179 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1179=true := by kernel_check_true
private theorem batch2923Part003_window21_piece1180 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1180=true := by kernel_check_true
private theorem batch2923Part003_window21_piece1181 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1181=true := by kernel_check_true
private theorem batch2923Part003_window21_piece1182 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1182=true := by kernel_check_true
private theorem batch2923Part003_window21_piece1183 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1183=true := by kernel_check_true
private theorem batch2923Part003_window21 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 147 = true :=
  (join_windows (step := 48) (j := 147) (join_windows (step := 24) (j := 294) (join_windows (step := 12) (j := 588) batch2923Part003_window21_piece1176 batch2923Part003_window21_piece1177) (join_windows (step := 12) (j := 589) batch2923Part003_window21_piece1178 batch2923Part003_window21_piece1179)) (join_windows (step := 24) (j := 295) (join_windows (step := 12) (j := 590) batch2923Part003_window21_piece1180 batch2923Part003_window21_piece1181) (join_windows (step := 12) (j := 591) batch2923Part003_window21_piece1182 batch2923Part003_window21_piece1183)))
private theorem batch2923Part003_through21 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 22 = true := Projected.grow batch2923Part003_through20 batch2923Part003_window21
private theorem batch2923Part003_window22_piece1184 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1184=true := by kernel_check_true
private theorem batch2923Part003_window22_piece1185 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1185=true := by kernel_check_true
private theorem batch2923Part003_window22_piece1186 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1186=true := by kernel_check_true
private theorem batch2923Part003_window22_piece1187 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1187=true := by kernel_check_true
private theorem batch2923Part003_window22_piece1188 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1188=true := by kernel_check_true
private theorem batch2923Part003_window22_piece1189 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1189=true := by kernel_check_true
private theorem batch2923Part003_window22_piece1190 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1190=true := by kernel_check_true
private theorem batch2923Part003_window22_piece1191 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1191=true := by kernel_check_true
private theorem batch2923Part003_window22 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 148 = true :=
  (join_windows (step := 48) (j := 148) (join_windows (step := 24) (j := 296) (join_windows (step := 12) (j := 592) batch2923Part003_window22_piece1184 batch2923Part003_window22_piece1185) (join_windows (step := 12) (j := 593) batch2923Part003_window22_piece1186 batch2923Part003_window22_piece1187)) (join_windows (step := 24) (j := 297) (join_windows (step := 12) (j := 594) batch2923Part003_window22_piece1188 batch2923Part003_window22_piece1189) (join_windows (step := 12) (j := 595) batch2923Part003_window22_piece1190 batch2923Part003_window22_piece1191)))
private theorem batch2923Part003_through22 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 23 = true := Projected.grow batch2923Part003_through21 batch2923Part003_window22
private theorem batch2923Part003_window23_piece1192 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1192=true := by kernel_check_true
private theorem batch2923Part003_window23_piece1193 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1193=true := by kernel_check_true
private theorem batch2923Part003_window23_piece1194 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1194=true := by kernel_check_true
private theorem batch2923Part003_window23_piece1195 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1195=true := by kernel_check_true
private theorem batch2923Part003_window23_piece1196 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1196=true := by kernel_check_true
private theorem batch2923Part003_window23_piece1197 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1197=true := by kernel_check_true
private theorem batch2923Part003_window23_piece1198 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1198=true := by kernel_check_true
private theorem batch2923Part003_window23_piece1199 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1199=true := by kernel_check_true
private theorem batch2923Part003_window23 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 149 = true :=
  (join_windows (step := 48) (j := 149) (join_windows (step := 24) (j := 298) (join_windows (step := 12) (j := 596) batch2923Part003_window23_piece1192 batch2923Part003_window23_piece1193) (join_windows (step := 12) (j := 597) batch2923Part003_window23_piece1194 batch2923Part003_window23_piece1195)) (join_windows (step := 24) (j := 299) (join_windows (step := 12) (j := 598) batch2923Part003_window23_piece1196 batch2923Part003_window23_piece1197) (join_windows (step := 12) (j := 599) batch2923Part003_window23_piece1198 batch2923Part003_window23_piece1199)))
private theorem batch2923Part003_through23 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 24 = true := Projected.grow batch2923Part003_through22 batch2923Part003_window23
private theorem batch2923Part003_window24_piece1200 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1200=true := by kernel_check_true
private theorem batch2923Part003_window24_piece1201 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1201=true := by kernel_check_true
private theorem batch2923Part003_window24_piece1202 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1202=true := by kernel_check_true
private theorem batch2923Part003_window24_piece1203 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1203=true := by kernel_check_true
private theorem batch2923Part003_window24_piece1204 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1204=true := by kernel_check_true
private theorem batch2923Part003_window24_piece1205 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1205=true := by kernel_check_true
private theorem batch2923Part003_window24_piece1206 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1206=true := by kernel_check_true
private theorem batch2923Part003_window24_piece1207 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1207=true := by kernel_check_true
private theorem batch2923Part003_window24 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 150 = true :=
  (join_windows (step := 48) (j := 150) (join_windows (step := 24) (j := 300) (join_windows (step := 12) (j := 600) batch2923Part003_window24_piece1200 batch2923Part003_window24_piece1201) (join_windows (step := 12) (j := 601) batch2923Part003_window24_piece1202 batch2923Part003_window24_piece1203)) (join_windows (step := 24) (j := 301) (join_windows (step := 12) (j := 602) batch2923Part003_window24_piece1204 batch2923Part003_window24_piece1205) (join_windows (step := 12) (j := 603) batch2923Part003_window24_piece1206 batch2923Part003_window24_piece1207)))
private theorem batch2923Part003_through24 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 25 = true := Projected.grow batch2923Part003_through23 batch2923Part003_window24
private theorem batch2923Part003_window25_piece1208 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1208=true := by kernel_check_true
private theorem batch2923Part003_window25_piece1209 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1209=true := by kernel_check_true
private theorem batch2923Part003_window25_piece1210 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1210=true := by kernel_check_true
private theorem batch2923Part003_window25_piece1211 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1211=true := by kernel_check_true
private theorem batch2923Part003_window25_piece1212 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1212=true := by kernel_check_true
private theorem batch2923Part003_window25_piece1213 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1213=true := by kernel_check_true
private theorem batch2923Part003_window25_piece1214 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1214=true := by kernel_check_true
private theorem batch2923Part003_window25_piece1215 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1215=true := by kernel_check_true
private theorem batch2923Part003_window25 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 151 = true :=
  (join_windows (step := 48) (j := 151) (join_windows (step := 24) (j := 302) (join_windows (step := 12) (j := 604) batch2923Part003_window25_piece1208 batch2923Part003_window25_piece1209) (join_windows (step := 12) (j := 605) batch2923Part003_window25_piece1210 batch2923Part003_window25_piece1211)) (join_windows (step := 24) (j := 303) (join_windows (step := 12) (j := 606) batch2923Part003_window25_piece1212 batch2923Part003_window25_piece1213) (join_windows (step := 12) (j := 607) batch2923Part003_window25_piece1214 batch2923Part003_window25_piece1215)))
private theorem batch2923Part003_through25 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 26 = true := Projected.grow batch2923Part003_through24 batch2923Part003_window25
private theorem batch2923Part003_window26_piece1216 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1216=true := by kernel_check_true
private theorem batch2923Part003_window26_piece1217 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1217=true := by kernel_check_true
private theorem batch2923Part003_window26_piece1218 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1218=true := by kernel_check_true
private theorem batch2923Part003_window26_piece1219 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1219=true := by kernel_check_true
private theorem batch2923Part003_window26_piece1220 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1220=true := by kernel_check_true
private theorem batch2923Part003_window26_piece1221 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1221=true := by kernel_check_true
private theorem batch2923Part003_window26_piece1222 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1222=true := by kernel_check_true
private theorem batch2923Part003_window26_piece1223 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1223=true := by kernel_check_true
private theorem batch2923Part003_window26 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 152 = true :=
  (join_windows (step := 48) (j := 152) (join_windows (step := 24) (j := 304) (join_windows (step := 12) (j := 608) batch2923Part003_window26_piece1216 batch2923Part003_window26_piece1217) (join_windows (step := 12) (j := 609) batch2923Part003_window26_piece1218 batch2923Part003_window26_piece1219)) (join_windows (step := 24) (j := 305) (join_windows (step := 12) (j := 610) batch2923Part003_window26_piece1220 batch2923Part003_window26_piece1221) (join_windows (step := 12) (j := 611) batch2923Part003_window26_piece1222 batch2923Part003_window26_piece1223)))
private theorem batch2923Part003_through26 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 27 = true := Projected.grow batch2923Part003_through25 batch2923Part003_window26
private theorem batch2923Part003_window27_piece1224 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1224=true := by kernel_check_true
private theorem batch2923Part003_window27_piece1225 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1225=true := by kernel_check_true
private theorem batch2923Part003_window27_piece1226 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1226=true := by kernel_check_true
private theorem batch2923Part003_window27_piece1227 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1227=true := by kernel_check_true
private theorem batch2923Part003_window27_piece1228 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1228=true := by kernel_check_true
private theorem batch2923Part003_window27_piece1229 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1229=true := by kernel_check_true
private theorem batch2923Part003_window27_piece1230 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1230=true := by kernel_check_true
private theorem batch2923Part003_window27_piece1231 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1231=true := by kernel_check_true
private theorem batch2923Part003_window27 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 153 = true :=
  (join_windows (step := 48) (j := 153) (join_windows (step := 24) (j := 306) (join_windows (step := 12) (j := 612) batch2923Part003_window27_piece1224 batch2923Part003_window27_piece1225) (join_windows (step := 12) (j := 613) batch2923Part003_window27_piece1226 batch2923Part003_window27_piece1227)) (join_windows (step := 24) (j := 307) (join_windows (step := 12) (j := 614) batch2923Part003_window27_piece1228 batch2923Part003_window27_piece1229) (join_windows (step := 12) (j := 615) batch2923Part003_window27_piece1230 batch2923Part003_window27_piece1231)))
private theorem batch2923Part003_through27 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 28 = true := Projected.grow batch2923Part003_through26 batch2923Part003_window27
private theorem batch2923Part003_window28_piece1232 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1232=true := by kernel_check_true
private theorem batch2923Part003_window28_piece1233 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1233=true := by kernel_check_true
private theorem batch2923Part003_window28_piece1234 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1234=true := by kernel_check_true
private theorem batch2923Part003_window28_piece1235 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1235=true := by kernel_check_true
private theorem batch2923Part003_window28_piece1236 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1236=true := by kernel_check_true
private theorem batch2923Part003_window28_piece1237 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1237=true := by kernel_check_true
private theorem batch2923Part003_window28_piece1238 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1238=true := by kernel_check_true
private theorem batch2923Part003_window28_piece1239 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1239=true := by kernel_check_true
private theorem batch2923Part003_window28 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 154 = true :=
  (join_windows (step := 48) (j := 154) (join_windows (step := 24) (j := 308) (join_windows (step := 12) (j := 616) batch2923Part003_window28_piece1232 batch2923Part003_window28_piece1233) (join_windows (step := 12) (j := 617) batch2923Part003_window28_piece1234 batch2923Part003_window28_piece1235)) (join_windows (step := 24) (j := 309) (join_windows (step := 12) (j := 618) batch2923Part003_window28_piece1236 batch2923Part003_window28_piece1237) (join_windows (step := 12) (j := 619) batch2923Part003_window28_piece1238 batch2923Part003_window28_piece1239)))
private theorem batch2923Part003_through28 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 29 = true := Projected.grow batch2923Part003_through27 batch2923Part003_window28
private theorem batch2923Part003_window29_piece1240 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1240=true := by kernel_check_true
private theorem batch2923Part003_window29_piece1241 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1241=true := by kernel_check_true
private theorem batch2923Part003_window29_piece1242 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1242=true := by kernel_check_true
private theorem batch2923Part003_window29_piece1243 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1243=true := by kernel_check_true
private theorem batch2923Part003_window29_piece1244 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1244=true := by kernel_check_true
private theorem batch2923Part003_window29_piece1245 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1245=true := by kernel_check_true
private theorem batch2923Part003_window29_piece1246 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1246=true := by kernel_check_true
private theorem batch2923Part003_window29_piece1247 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1247=true := by kernel_check_true
private theorem batch2923Part003_window29 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 155 = true :=
  (join_windows (step := 48) (j := 155) (join_windows (step := 24) (j := 310) (join_windows (step := 12) (j := 620) batch2923Part003_window29_piece1240 batch2923Part003_window29_piece1241) (join_windows (step := 12) (j := 621) batch2923Part003_window29_piece1242 batch2923Part003_window29_piece1243)) (join_windows (step := 24) (j := 311) (join_windows (step := 12) (j := 622) batch2923Part003_window29_piece1244 batch2923Part003_window29_piece1245) (join_windows (step := 12) (j := 623) batch2923Part003_window29_piece1246 batch2923Part003_window29_piece1247)))
private theorem batch2923Part003_through29 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 30 = true := Projected.grow batch2923Part003_through28 batch2923Part003_window29
private theorem batch2923Part003_window30_piece1248 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1248=true := by kernel_check_true
private theorem batch2923Part003_window30_piece1249 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1249=true := by kernel_check_true
private theorem batch2923Part003_window30_piece1250 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1250=true := by kernel_check_true
private theorem batch2923Part003_window30_piece1251 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1251=true := by kernel_check_true
private theorem batch2923Part003_window30_piece1252 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1252=true := by kernel_check_true
private theorem batch2923Part003_window30_piece1253 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1253=true := by kernel_check_true
private theorem batch2923Part003_window30_piece1254 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1254=true := by kernel_check_true
private theorem batch2923Part003_window30_piece1255 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1255=true := by kernel_check_true
private theorem batch2923Part003_window30 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 156 = true :=
  (join_windows (step := 48) (j := 156) (join_windows (step := 24) (j := 312) (join_windows (step := 12) (j := 624) batch2923Part003_window30_piece1248 batch2923Part003_window30_piece1249) (join_windows (step := 12) (j := 625) batch2923Part003_window30_piece1250 batch2923Part003_window30_piece1251)) (join_windows (step := 24) (j := 313) (join_windows (step := 12) (j := 626) batch2923Part003_window30_piece1252 batch2923Part003_window30_piece1253) (join_windows (step := 12) (j := 627) batch2923Part003_window30_piece1254 batch2923Part003_window30_piece1255)))
private theorem batch2923Part003_through30 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 31 = true := Projected.grow batch2923Part003_through29 batch2923Part003_window30
private theorem batch2923Part003_window31_piece1256 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1256=true := by kernel_check_true
private theorem batch2923Part003_window31_piece1257 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1257=true := by kernel_check_true
private theorem batch2923Part003_window31_piece1258 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1258=true := by kernel_check_true
private theorem batch2923Part003_window31_piece1259 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1259=true := by kernel_check_true
private theorem batch2923Part003_window31_piece1260 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1260=true := by kernel_check_true
private theorem batch2923Part003_window31_piece1261 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1261=true := by kernel_check_true
private theorem batch2923Part003_window31_piece1262 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1262=true := by kernel_check_true
private theorem batch2923Part003_window31_piece1263 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1263=true := by kernel_check_true
private theorem batch2923Part003_window31 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 157 = true :=
  (join_windows (step := 48) (j := 157) (join_windows (step := 24) (j := 314) (join_windows (step := 12) (j := 628) batch2923Part003_window31_piece1256 batch2923Part003_window31_piece1257) (join_windows (step := 12) (j := 629) batch2923Part003_window31_piece1258 batch2923Part003_window31_piece1259)) (join_windows (step := 24) (j := 315) (join_windows (step := 12) (j := 630) batch2923Part003_window31_piece1260 batch2923Part003_window31_piece1261) (join_windows (step := 12) (j := 631) batch2923Part003_window31_piece1262 batch2923Part003_window31_piece1263)))
private theorem batch2923Part003_through31 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 32 = true := Projected.grow batch2923Part003_through30 batch2923Part003_window31
private theorem batch2923Part003_window32_piece1264 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1264=true := by kernel_check_true
private theorem batch2923Part003_window32_piece1265 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1265=true := by kernel_check_true
private theorem batch2923Part003_window32_piece1266 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1266=true := by kernel_check_true
private theorem batch2923Part003_window32_piece1267 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1267=true := by kernel_check_true
private theorem batch2923Part003_window32_piece1268 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1268=true := by kernel_check_true
private theorem batch2923Part003_window32_piece1269 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1269=true := by kernel_check_true
private theorem batch2923Part003_window32_piece1270 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1270=true := by kernel_check_true
private theorem batch2923Part003_window32_piece1271 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1271=true := by kernel_check_true
private theorem batch2923Part003_window32 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 158 = true :=
  (join_windows (step := 48) (j := 158) (join_windows (step := 24) (j := 316) (join_windows (step := 12) (j := 632) batch2923Part003_window32_piece1264 batch2923Part003_window32_piece1265) (join_windows (step := 12) (j := 633) batch2923Part003_window32_piece1266 batch2923Part003_window32_piece1267)) (join_windows (step := 24) (j := 317) (join_windows (step := 12) (j := 634) batch2923Part003_window32_piece1268 batch2923Part003_window32_piece1269) (join_windows (step := 12) (j := 635) batch2923Part003_window32_piece1270 batch2923Part003_window32_piece1271)))
private theorem batch2923Part003_through32 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 33 = true := Projected.grow batch2923Part003_through31 batch2923Part003_window32
private theorem batch2923Part003_window33_piece1272 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1272=true := by kernel_check_true
private theorem batch2923Part003_window33_piece1273 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1273=true := by kernel_check_true
private theorem batch2923Part003_window33_piece1274 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1274=true := by kernel_check_true
private theorem batch2923Part003_window33_piece1275 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1275=true := by kernel_check_true
private theorem batch2923Part003_window33_piece1276 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1276=true := by kernel_check_true
private theorem batch2923Part003_window33_piece1277 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1277=true := by kernel_check_true
private theorem batch2923Part003_window33_piece1278 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1278=true := by kernel_check_true
private theorem batch2923Part003_window33_piece1279 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1279=true := by kernel_check_true
private theorem batch2923Part003_window33 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 159 = true :=
  (join_windows (step := 48) (j := 159) (join_windows (step := 24) (j := 318) (join_windows (step := 12) (j := 636) batch2923Part003_window33_piece1272 batch2923Part003_window33_piece1273) (join_windows (step := 12) (j := 637) batch2923Part003_window33_piece1274 batch2923Part003_window33_piece1275)) (join_windows (step := 24) (j := 319) (join_windows (step := 12) (j := 638) batch2923Part003_window33_piece1276 batch2923Part003_window33_piece1277) (join_windows (step := 12) (j := 639) batch2923Part003_window33_piece1278 batch2923Part003_window33_piece1279)))
private theorem batch2923Part003_through33 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 34 = true := Projected.grow batch2923Part003_through32 batch2923Part003_window33
private theorem batch2923Part003_window34_piece1280 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1280=true := by kernel_check_true
private theorem batch2923Part003_window34_piece1281 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1281=true := by kernel_check_true
private theorem batch2923Part003_window34_piece1282 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1282=true := by kernel_check_true
private theorem batch2923Part003_window34_piece1283 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1283=true := by kernel_check_true
private theorem batch2923Part003_window34_piece1284 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1284=true := by kernel_check_true
private theorem batch2923Part003_window34_piece1285 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1285=true := by kernel_check_true
private theorem batch2923Part003_window34_piece1286 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1286=true := by kernel_check_true
private theorem batch2923Part003_window34_piece1287 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1287=true := by kernel_check_true
private theorem batch2923Part003_window34 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 160 = true :=
  (join_windows (step := 48) (j := 160) (join_windows (step := 24) (j := 320) (join_windows (step := 12) (j := 640) batch2923Part003_window34_piece1280 batch2923Part003_window34_piece1281) (join_windows (step := 12) (j := 641) batch2923Part003_window34_piece1282 batch2923Part003_window34_piece1283)) (join_windows (step := 24) (j := 321) (join_windows (step := 12) (j := 642) batch2923Part003_window34_piece1284 batch2923Part003_window34_piece1285) (join_windows (step := 12) (j := 643) batch2923Part003_window34_piece1286 batch2923Part003_window34_piece1287)))
private theorem batch2923Part003_through34 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 35 = true := Projected.grow batch2923Part003_through33 batch2923Part003_window34
private theorem batch2923Part003_window35_piece1288 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1288=true := by kernel_check_true
private theorem batch2923Part003_window35_piece1289 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1289=true := by kernel_check_true
private theorem batch2923Part003_window35_piece1290 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1290=true := by kernel_check_true
private theorem batch2923Part003_window35_piece1291 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1291=true := by kernel_check_true
private theorem batch2923Part003_window35_piece1292 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1292=true := by kernel_check_true
private theorem batch2923Part003_window35_piece1293 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1293=true := by kernel_check_true
private theorem batch2923Part003_window35_piece1294 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1294=true := by kernel_check_true
private theorem batch2923Part003_window35_piece1295 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1295=true := by kernel_check_true
private theorem batch2923Part003_window35 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 161 = true :=
  (join_windows (step := 48) (j := 161) (join_windows (step := 24) (j := 322) (join_windows (step := 12) (j := 644) batch2923Part003_window35_piece1288 batch2923Part003_window35_piece1289) (join_windows (step := 12) (j := 645) batch2923Part003_window35_piece1290 batch2923Part003_window35_piece1291)) (join_windows (step := 24) (j := 323) (join_windows (step := 12) (j := 646) batch2923Part003_window35_piece1292 batch2923Part003_window35_piece1293) (join_windows (step := 12) (j := 647) batch2923Part003_window35_piece1294 batch2923Part003_window35_piece1295)))
private theorem batch2923Part003_through35 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 36 = true := Projected.grow batch2923Part003_through34 batch2923Part003_window35
private theorem batch2923Part003_window36_piece1296 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1296=true := by kernel_check_true
private theorem batch2923Part003_window36_piece1297 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1297=true := by kernel_check_true
private theorem batch2923Part003_window36_piece1298 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1298=true := by kernel_check_true
private theorem batch2923Part003_window36_piece1299 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1299=true := by kernel_check_true
private theorem batch2923Part003_window36_piece1300 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1300=true := by kernel_check_true
private theorem batch2923Part003_window36_piece1301 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1301=true := by kernel_check_true
private theorem batch2923Part003_window36_piece1302 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1302=true := by kernel_check_true
private theorem batch2923Part003_window36_piece1303 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1303=true := by kernel_check_true
private theorem batch2923Part003_window36 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 162 = true :=
  (join_windows (step := 48) (j := 162) (join_windows (step := 24) (j := 324) (join_windows (step := 12) (j := 648) batch2923Part003_window36_piece1296 batch2923Part003_window36_piece1297) (join_windows (step := 12) (j := 649) batch2923Part003_window36_piece1298 batch2923Part003_window36_piece1299)) (join_windows (step := 24) (j := 325) (join_windows (step := 12) (j := 650) batch2923Part003_window36_piece1300 batch2923Part003_window36_piece1301) (join_windows (step := 12) (j := 651) batch2923Part003_window36_piece1302 batch2923Part003_window36_piece1303)))
private theorem batch2923Part003_through36 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 37 = true := Projected.grow batch2923Part003_through35 batch2923Part003_window36
private theorem batch2923Part003_window37_piece1304 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1304=true := by kernel_check_true
private theorem batch2923Part003_window37_piece1305 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1305=true := by kernel_check_true
private theorem batch2923Part003_window37_piece1306 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1306=true := by kernel_check_true
private theorem batch2923Part003_window37_piece1307 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1307=true := by kernel_check_true
private theorem batch2923Part003_window37_piece1308 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1308=true := by kernel_check_true
private theorem batch2923Part003_window37_piece1309 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1309=true := by kernel_check_true
private theorem batch2923Part003_window37_piece1310 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1310=true := by kernel_check_true
private theorem batch2923Part003_window37_piece1311 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1311=true := by kernel_check_true
private theorem batch2923Part003_window37 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 163 = true :=
  (join_windows (step := 48) (j := 163) (join_windows (step := 24) (j := 326) (join_windows (step := 12) (j := 652) batch2923Part003_window37_piece1304 batch2923Part003_window37_piece1305) (join_windows (step := 12) (j := 653) batch2923Part003_window37_piece1306 batch2923Part003_window37_piece1307)) (join_windows (step := 24) (j := 327) (join_windows (step := 12) (j := 654) batch2923Part003_window37_piece1308 batch2923Part003_window37_piece1309) (join_windows (step := 12) (j := 655) batch2923Part003_window37_piece1310 batch2923Part003_window37_piece1311)))
private theorem batch2923Part003_through37 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 38 = true := Projected.grow batch2923Part003_through36 batch2923Part003_window37
private theorem batch2923Part003_window38_piece1312 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1312=true := by kernel_check_true
private theorem batch2923Part003_window38_piece1313 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1313=true := by kernel_check_true
private theorem batch2923Part003_window38_piece1314 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1314=true := by kernel_check_true
private theorem batch2923Part003_window38_piece1315 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1315=true := by kernel_check_true
private theorem batch2923Part003_window38_piece1316 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1316=true := by kernel_check_true
private theorem batch2923Part003_window38_piece1317 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1317=true := by kernel_check_true
private theorem batch2923Part003_window38_piece1318 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1318=true := by kernel_check_true
private theorem batch2923Part003_window38_piece1319 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1319=true := by kernel_check_true
private theorem batch2923Part003_window38 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 164 = true :=
  (join_windows (step := 48) (j := 164) (join_windows (step := 24) (j := 328) (join_windows (step := 12) (j := 656) batch2923Part003_window38_piece1312 batch2923Part003_window38_piece1313) (join_windows (step := 12) (j := 657) batch2923Part003_window38_piece1314 batch2923Part003_window38_piece1315)) (join_windows (step := 24) (j := 329) (join_windows (step := 12) (j := 658) batch2923Part003_window38_piece1316 batch2923Part003_window38_piece1317) (join_windows (step := 12) (j := 659) batch2923Part003_window38_piece1318 batch2923Part003_window38_piece1319)))
private theorem batch2923Part003_through38 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 39 = true := Projected.grow batch2923Part003_through37 batch2923Part003_window38
private theorem batch2923Part003_window39_piece1320 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1320=true := by kernel_check_true
private theorem batch2923Part003_window39_piece1321 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1321=true := by kernel_check_true
private theorem batch2923Part003_window39_piece1322 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1322=true := by kernel_check_true
private theorem batch2923Part003_window39_piece1323 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1323=true := by kernel_check_true
private theorem batch2923Part003_window39_piece1324 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1324=true := by kernel_check_true
private theorem batch2923Part003_window39_piece1325 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1325=true := by kernel_check_true
private theorem batch2923Part003_window39_piece1326 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1326=true := by kernel_check_true
private theorem batch2923Part003_window39_piece1327 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1327=true := by kernel_check_true
private theorem batch2923Part003_window39 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 165 = true :=
  (join_windows (step := 48) (j := 165) (join_windows (step := 24) (j := 330) (join_windows (step := 12) (j := 660) batch2923Part003_window39_piece1320 batch2923Part003_window39_piece1321) (join_windows (step := 12) (j := 661) batch2923Part003_window39_piece1322 batch2923Part003_window39_piece1323)) (join_windows (step := 24) (j := 331) (join_windows (step := 12) (j := 662) batch2923Part003_window39_piece1324 batch2923Part003_window39_piece1325) (join_windows (step := 12) (j := 663) batch2923Part003_window39_piece1326 batch2923Part003_window39_piece1327)))
private theorem batch2923Part003_through39 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 40 = true := Projected.grow batch2923Part003_through38 batch2923Part003_window39
private theorem batch2923Part003_window40_piece1328 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1328=true := by kernel_check_true
private theorem batch2923Part003_window40_piece1329 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1329=true := by kernel_check_true
private theorem batch2923Part003_window40_piece1330 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1330=true := by kernel_check_true
private theorem batch2923Part003_window40_piece1331 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1331=true := by kernel_check_true
private theorem batch2923Part003_window40_piece1332 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1332=true := by kernel_check_true
private theorem batch2923Part003_window40_piece1333 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1333=true := by kernel_check_true
private theorem batch2923Part003_window40_piece1334 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1334=true := by kernel_check_true
private theorem batch2923Part003_window40_piece1335 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1335=true := by kernel_check_true
private theorem batch2923Part003_window40 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 166 = true :=
  (join_windows (step := 48) (j := 166) (join_windows (step := 24) (j := 332) (join_windows (step := 12) (j := 664) batch2923Part003_window40_piece1328 batch2923Part003_window40_piece1329) (join_windows (step := 12) (j := 665) batch2923Part003_window40_piece1330 batch2923Part003_window40_piece1331)) (join_windows (step := 24) (j := 333) (join_windows (step := 12) (j := 666) batch2923Part003_window40_piece1332 batch2923Part003_window40_piece1333) (join_windows (step := 12) (j := 667) batch2923Part003_window40_piece1334 batch2923Part003_window40_piece1335)))
private theorem batch2923Part003_through40 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 41 = true := Projected.grow batch2923Part003_through39 batch2923Part003_window40
private theorem batch2923Part003_window41_piece1336 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1336=true := by kernel_check_true
private theorem batch2923Part003_window41_piece1337 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1337=true := by kernel_check_true
private theorem batch2923Part003_window41_piece1338 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1338=true := by kernel_check_true
private theorem batch2923Part003_window41_piece1339 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1339=true := by kernel_check_true
private theorem batch2923Part003_window41_piece1340 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1340=true := by kernel_check_true
private theorem batch2923Part003_window41_piece1341 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1341=true := by kernel_check_true
private theorem batch2923Part003_window41_piece1342 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1342=true := by kernel_check_true
private theorem batch2923Part003_window41_piece1343 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1343=true := by kernel_check_true
private theorem batch2923Part003_window41 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 167 = true :=
  (join_windows (step := 48) (j := 167) (join_windows (step := 24) (j := 334) (join_windows (step := 12) (j := 668) batch2923Part003_window41_piece1336 batch2923Part003_window41_piece1337) (join_windows (step := 12) (j := 669) batch2923Part003_window41_piece1338 batch2923Part003_window41_piece1339)) (join_windows (step := 24) (j := 335) (join_windows (step := 12) (j := 670) batch2923Part003_window41_piece1340 batch2923Part003_window41_piece1341) (join_windows (step := 12) (j := 671) batch2923Part003_window41_piece1342 batch2923Part003_window41_piece1343)))
private theorem batch2923Part003_through41 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 42 = true := Projected.grow batch2923Part003_through40 batch2923Part003_window41
theorem batch2923Part003 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 126 42 = true := batch2923Part003_through41

end Levine.BookPair.IntegerChecks
