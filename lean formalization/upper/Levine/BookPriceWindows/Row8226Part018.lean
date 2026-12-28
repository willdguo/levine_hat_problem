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


private theorem batch8226Part018_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 0 = true := rfl
private theorem batch8226Part018_window0_piece3024 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3024=true := by kernel_check_true
private theorem batch8226Part018_window0_piece3025 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3025=true := by kernel_check_true
private theorem batch8226Part018_window0_piece3026 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3026=true := by kernel_check_true
private theorem batch8226Part018_window0_piece3027 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3027=true := by kernel_check_true
private theorem batch8226Part018_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 = true :=
  (join_windows (step := 48) (j := 756) (join_windows (step := 24) (j := 1512) batch8226Part018_window0_piece3024 batch8226Part018_window0_piece3025) (join_windows (step := 24) (j := 1513) batch8226Part018_window0_piece3026 batch8226Part018_window0_piece3027))
private theorem batch8226Part018_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 1 = true := Projected.grow batch8226Part018_initial batch8226Part018_window0
private theorem batch8226Part018_window1_piece3028 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3028=true := by kernel_check_true
private theorem batch8226Part018_window1_piece3029 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3029=true := by kernel_check_true
private theorem batch8226Part018_window1_piece3030 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3030=true := by kernel_check_true
private theorem batch8226Part018_window1_piece3031 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3031=true := by kernel_check_true
private theorem batch8226Part018_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 757 = true :=
  (join_windows (step := 48) (j := 757) (join_windows (step := 24) (j := 1514) batch8226Part018_window1_piece3028 batch8226Part018_window1_piece3029) (join_windows (step := 24) (j := 1515) batch8226Part018_window1_piece3030 batch8226Part018_window1_piece3031))
private theorem batch8226Part018_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 2 = true := Projected.grow batch8226Part018_through0 batch8226Part018_window1
private theorem batch8226Part018_window2_piece3032 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3032=true := by kernel_check_true
private theorem batch8226Part018_window2_piece3033 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3033=true := by kernel_check_true
private theorem batch8226Part018_window2_piece3034 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3034=true := by kernel_check_true
private theorem batch8226Part018_window2_piece3035 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3035=true := by kernel_check_true
private theorem batch8226Part018_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 758 = true :=
  (join_windows (step := 48) (j := 758) (join_windows (step := 24) (j := 1516) batch8226Part018_window2_piece3032 batch8226Part018_window2_piece3033) (join_windows (step := 24) (j := 1517) batch8226Part018_window2_piece3034 batch8226Part018_window2_piece3035))
private theorem batch8226Part018_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 3 = true := Projected.grow batch8226Part018_through1 batch8226Part018_window2
private theorem batch8226Part018_window3_piece3036 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3036=true := by kernel_check_true
private theorem batch8226Part018_window3_piece3037 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3037=true := by kernel_check_true
private theorem batch8226Part018_window3_piece3038 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3038=true := by kernel_check_true
private theorem batch8226Part018_window3_piece3039 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3039=true := by kernel_check_true
private theorem batch8226Part018_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 759 = true :=
  (join_windows (step := 48) (j := 759) (join_windows (step := 24) (j := 1518) batch8226Part018_window3_piece3036 batch8226Part018_window3_piece3037) (join_windows (step := 24) (j := 1519) batch8226Part018_window3_piece3038 batch8226Part018_window3_piece3039))
private theorem batch8226Part018_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 4 = true := Projected.grow batch8226Part018_through2 batch8226Part018_window3
private theorem batch8226Part018_window4_piece3040 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3040=true := by kernel_check_true
private theorem batch8226Part018_window4_piece3041 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3041=true := by kernel_check_true
private theorem batch8226Part018_window4_piece3042 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3042=true := by kernel_check_true
private theorem batch8226Part018_window4_piece3043 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3043=true := by kernel_check_true
private theorem batch8226Part018_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 760 = true :=
  (join_windows (step := 48) (j := 760) (join_windows (step := 24) (j := 1520) batch8226Part018_window4_piece3040 batch8226Part018_window4_piece3041) (join_windows (step := 24) (j := 1521) batch8226Part018_window4_piece3042 batch8226Part018_window4_piece3043))
private theorem batch8226Part018_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 5 = true := Projected.grow batch8226Part018_through3 batch8226Part018_window4
private theorem batch8226Part018_window5_piece3044 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3044=true := by kernel_check_true
private theorem batch8226Part018_window5_piece3045 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3045=true := by kernel_check_true
private theorem batch8226Part018_window5_piece3046 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3046=true := by kernel_check_true
private theorem batch8226Part018_window5_piece3047 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3047=true := by kernel_check_true
private theorem batch8226Part018_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 761 = true :=
  (join_windows (step := 48) (j := 761) (join_windows (step := 24) (j := 1522) batch8226Part018_window5_piece3044 batch8226Part018_window5_piece3045) (join_windows (step := 24) (j := 1523) batch8226Part018_window5_piece3046 batch8226Part018_window5_piece3047))
private theorem batch8226Part018_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 6 = true := Projected.grow batch8226Part018_through4 batch8226Part018_window5
private theorem batch8226Part018_window6_piece3048 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3048=true := by kernel_check_true
private theorem batch8226Part018_window6_piece3049 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3049=true := by kernel_check_true
private theorem batch8226Part018_window6_piece3050 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3050=true := by kernel_check_true
private theorem batch8226Part018_window6_piece3051 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3051=true := by kernel_check_true
private theorem batch8226Part018_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 762 = true :=
  (join_windows (step := 48) (j := 762) (join_windows (step := 24) (j := 1524) batch8226Part018_window6_piece3048 batch8226Part018_window6_piece3049) (join_windows (step := 24) (j := 1525) batch8226Part018_window6_piece3050 batch8226Part018_window6_piece3051))
private theorem batch8226Part018_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 7 = true := Projected.grow batch8226Part018_through5 batch8226Part018_window6
private theorem batch8226Part018_window7_piece3052 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3052=true := by kernel_check_true
private theorem batch8226Part018_window7_piece3053 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3053=true := by kernel_check_true
private theorem batch8226Part018_window7_piece3054 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3054=true := by kernel_check_true
private theorem batch8226Part018_window7_piece3055 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3055=true := by kernel_check_true
private theorem batch8226Part018_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 763 = true :=
  (join_windows (step := 48) (j := 763) (join_windows (step := 24) (j := 1526) batch8226Part018_window7_piece3052 batch8226Part018_window7_piece3053) (join_windows (step := 24) (j := 1527) batch8226Part018_window7_piece3054 batch8226Part018_window7_piece3055))
private theorem batch8226Part018_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 8 = true := Projected.grow batch8226Part018_through6 batch8226Part018_window7
private theorem batch8226Part018_window8_piece3056 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3056=true := by kernel_check_true
private theorem batch8226Part018_window8_piece3057 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3057=true := by kernel_check_true
private theorem batch8226Part018_window8_piece3058 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3058=true := by kernel_check_true
private theorem batch8226Part018_window8_piece3059 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3059=true := by kernel_check_true
private theorem batch8226Part018_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 764 = true :=
  (join_windows (step := 48) (j := 764) (join_windows (step := 24) (j := 1528) batch8226Part018_window8_piece3056 batch8226Part018_window8_piece3057) (join_windows (step := 24) (j := 1529) batch8226Part018_window8_piece3058 batch8226Part018_window8_piece3059))
private theorem batch8226Part018_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 9 = true := Projected.grow batch8226Part018_through7 batch8226Part018_window8
private theorem batch8226Part018_window9_piece3060 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3060=true := by kernel_check_true
private theorem batch8226Part018_window9_piece3061 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3061=true := by kernel_check_true
private theorem batch8226Part018_window9_piece3062 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3062=true := by kernel_check_true
private theorem batch8226Part018_window9_piece3063 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3063=true := by kernel_check_true
private theorem batch8226Part018_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 765 = true :=
  (join_windows (step := 48) (j := 765) (join_windows (step := 24) (j := 1530) batch8226Part018_window9_piece3060 batch8226Part018_window9_piece3061) (join_windows (step := 24) (j := 1531) batch8226Part018_window9_piece3062 batch8226Part018_window9_piece3063))
private theorem batch8226Part018_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 10 = true := Projected.grow batch8226Part018_through8 batch8226Part018_window9
private theorem batch8226Part018_window10_piece3064 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3064=true := by kernel_check_true
private theorem batch8226Part018_window10_piece3065 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3065=true := by kernel_check_true
private theorem batch8226Part018_window10_piece3066 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3066=true := by kernel_check_true
private theorem batch8226Part018_window10_piece3067 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3067=true := by kernel_check_true
private theorem batch8226Part018_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 766 = true :=
  (join_windows (step := 48) (j := 766) (join_windows (step := 24) (j := 1532) batch8226Part018_window10_piece3064 batch8226Part018_window10_piece3065) (join_windows (step := 24) (j := 1533) batch8226Part018_window10_piece3066 batch8226Part018_window10_piece3067))
private theorem batch8226Part018_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 11 = true := Projected.grow batch8226Part018_through9 batch8226Part018_window10
private theorem batch8226Part018_window11_piece3068 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3068=true := by kernel_check_true
private theorem batch8226Part018_window11_piece3069 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3069=true := by kernel_check_true
private theorem batch8226Part018_window11_piece3070 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3070=true := by kernel_check_true
private theorem batch8226Part018_window11_piece3071 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3071=true := by kernel_check_true
private theorem batch8226Part018_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 767 = true :=
  (join_windows (step := 48) (j := 767) (join_windows (step := 24) (j := 1534) batch8226Part018_window11_piece3068 batch8226Part018_window11_piece3069) (join_windows (step := 24) (j := 1535) batch8226Part018_window11_piece3070 batch8226Part018_window11_piece3071))
private theorem batch8226Part018_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 12 = true := Projected.grow batch8226Part018_through10 batch8226Part018_window11
private theorem batch8226Part018_window12_piece3072 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3072=true := by kernel_check_true
private theorem batch8226Part018_window12_piece3073 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3073=true := by kernel_check_true
private theorem batch8226Part018_window12_piece3074 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3074=true := by kernel_check_true
private theorem batch8226Part018_window12_piece3075 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3075=true := by kernel_check_true
private theorem batch8226Part018_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 768 = true :=
  (join_windows (step := 48) (j := 768) (join_windows (step := 24) (j := 1536) batch8226Part018_window12_piece3072 batch8226Part018_window12_piece3073) (join_windows (step := 24) (j := 1537) batch8226Part018_window12_piece3074 batch8226Part018_window12_piece3075))
private theorem batch8226Part018_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 13 = true := Projected.grow batch8226Part018_through11 batch8226Part018_window12
private theorem batch8226Part018_window13_piece3076 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3076=true := by kernel_check_true
private theorem batch8226Part018_window13_piece3077 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3077=true := by kernel_check_true
private theorem batch8226Part018_window13_piece3078 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3078=true := by kernel_check_true
private theorem batch8226Part018_window13_piece3079 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3079=true := by kernel_check_true
private theorem batch8226Part018_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 769 = true :=
  (join_windows (step := 48) (j := 769) (join_windows (step := 24) (j := 1538) batch8226Part018_window13_piece3076 batch8226Part018_window13_piece3077) (join_windows (step := 24) (j := 1539) batch8226Part018_window13_piece3078 batch8226Part018_window13_piece3079))
private theorem batch8226Part018_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 14 = true := Projected.grow batch8226Part018_through12 batch8226Part018_window13
private theorem batch8226Part018_window14_piece3080 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3080=true := by kernel_check_true
private theorem batch8226Part018_window14_piece3081 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3081=true := by kernel_check_true
private theorem batch8226Part018_window14_piece3082 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3082=true := by kernel_check_true
private theorem batch8226Part018_window14_piece3083 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3083=true := by kernel_check_true
private theorem batch8226Part018_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 770 = true :=
  (join_windows (step := 48) (j := 770) (join_windows (step := 24) (j := 1540) batch8226Part018_window14_piece3080 batch8226Part018_window14_piece3081) (join_windows (step := 24) (j := 1541) batch8226Part018_window14_piece3082 batch8226Part018_window14_piece3083))
private theorem batch8226Part018_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 15 = true := Projected.grow batch8226Part018_through13 batch8226Part018_window14
private theorem batch8226Part018_window15_piece3084 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3084=true := by kernel_check_true
private theorem batch8226Part018_window15_piece3085 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3085=true := by kernel_check_true
private theorem batch8226Part018_window15_piece3086 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3086=true := by kernel_check_true
private theorem batch8226Part018_window15_piece3087 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3087=true := by kernel_check_true
private theorem batch8226Part018_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 771 = true :=
  (join_windows (step := 48) (j := 771) (join_windows (step := 24) (j := 1542) batch8226Part018_window15_piece3084 batch8226Part018_window15_piece3085) (join_windows (step := 24) (j := 1543) batch8226Part018_window15_piece3086 batch8226Part018_window15_piece3087))
private theorem batch8226Part018_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 16 = true := Projected.grow batch8226Part018_through14 batch8226Part018_window15
private theorem batch8226Part018_window16_piece3088 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3088=true := by kernel_check_true
private theorem batch8226Part018_window16_piece3089 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3089=true := by kernel_check_true
private theorem batch8226Part018_window16_piece3090 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3090=true := by kernel_check_true
private theorem batch8226Part018_window16_piece3091 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3091=true := by kernel_check_true
private theorem batch8226Part018_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 772 = true :=
  (join_windows (step := 48) (j := 772) (join_windows (step := 24) (j := 1544) batch8226Part018_window16_piece3088 batch8226Part018_window16_piece3089) (join_windows (step := 24) (j := 1545) batch8226Part018_window16_piece3090 batch8226Part018_window16_piece3091))
private theorem batch8226Part018_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 17 = true := Projected.grow batch8226Part018_through15 batch8226Part018_window16
private theorem batch8226Part018_window17_piece3092 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3092=true := by kernel_check_true
private theorem batch8226Part018_window17_piece3093 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3093=true := by kernel_check_true
private theorem batch8226Part018_window17_piece3094 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3094=true := by kernel_check_true
private theorem batch8226Part018_window17_piece3095 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3095=true := by kernel_check_true
private theorem batch8226Part018_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 773 = true :=
  (join_windows (step := 48) (j := 773) (join_windows (step := 24) (j := 1546) batch8226Part018_window17_piece3092 batch8226Part018_window17_piece3093) (join_windows (step := 24) (j := 1547) batch8226Part018_window17_piece3094 batch8226Part018_window17_piece3095))
private theorem batch8226Part018_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 18 = true := Projected.grow batch8226Part018_through16 batch8226Part018_window17
private theorem batch8226Part018_window18_piece3096 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3096=true := by kernel_check_true
private theorem batch8226Part018_window18_piece3097 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3097=true := by kernel_check_true
private theorem batch8226Part018_window18_piece3098 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3098=true := by kernel_check_true
private theorem batch8226Part018_window18_piece3099 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3099=true := by kernel_check_true
private theorem batch8226Part018_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 774 = true :=
  (join_windows (step := 48) (j := 774) (join_windows (step := 24) (j := 1548) batch8226Part018_window18_piece3096 batch8226Part018_window18_piece3097) (join_windows (step := 24) (j := 1549) batch8226Part018_window18_piece3098 batch8226Part018_window18_piece3099))
private theorem batch8226Part018_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 19 = true := Projected.grow batch8226Part018_through17 batch8226Part018_window18
private theorem batch8226Part018_window19_piece3100 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3100=true := by kernel_check_true
private theorem batch8226Part018_window19_piece3101 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3101=true := by kernel_check_true
private theorem batch8226Part018_window19_piece3102 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3102=true := by kernel_check_true
private theorem batch8226Part018_window19_piece3103 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3103=true := by kernel_check_true
private theorem batch8226Part018_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 775 = true :=
  (join_windows (step := 48) (j := 775) (join_windows (step := 24) (j := 1550) batch8226Part018_window19_piece3100 batch8226Part018_window19_piece3101) (join_windows (step := 24) (j := 1551) batch8226Part018_window19_piece3102 batch8226Part018_window19_piece3103))
private theorem batch8226Part018_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 20 = true := Projected.grow batch8226Part018_through18 batch8226Part018_window19
private theorem batch8226Part018_window20_piece3104 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3104=true := by kernel_check_true
private theorem batch8226Part018_window20_piece3105 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3105=true := by kernel_check_true
private theorem batch8226Part018_window20_piece3106 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3106=true := by kernel_check_true
private theorem batch8226Part018_window20_piece3107 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3107=true := by kernel_check_true
private theorem batch8226Part018_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 776 = true :=
  (join_windows (step := 48) (j := 776) (join_windows (step := 24) (j := 1552) batch8226Part018_window20_piece3104 batch8226Part018_window20_piece3105) (join_windows (step := 24) (j := 1553) batch8226Part018_window20_piece3106 batch8226Part018_window20_piece3107))
private theorem batch8226Part018_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 21 = true := Projected.grow batch8226Part018_through19 batch8226Part018_window20
private theorem batch8226Part018_window21_piece3108 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3108=true := by kernel_check_true
private theorem batch8226Part018_window21_piece3109 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3109=true := by kernel_check_true
private theorem batch8226Part018_window21_piece3110 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3110=true := by kernel_check_true
private theorem batch8226Part018_window21_piece3111 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3111=true := by kernel_check_true
private theorem batch8226Part018_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 777 = true :=
  (join_windows (step := 48) (j := 777) (join_windows (step := 24) (j := 1554) batch8226Part018_window21_piece3108 batch8226Part018_window21_piece3109) (join_windows (step := 24) (j := 1555) batch8226Part018_window21_piece3110 batch8226Part018_window21_piece3111))
private theorem batch8226Part018_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 22 = true := Projected.grow batch8226Part018_through20 batch8226Part018_window21
private theorem batch8226Part018_window22_piece3112 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3112=true := by kernel_check_true
private theorem batch8226Part018_window22_piece3113 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3113=true := by kernel_check_true
private theorem batch8226Part018_window22_piece3114 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3114=true := by kernel_check_true
private theorem batch8226Part018_window22_piece3115 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3115=true := by kernel_check_true
private theorem batch8226Part018_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 778 = true :=
  (join_windows (step := 48) (j := 778) (join_windows (step := 24) (j := 1556) batch8226Part018_window22_piece3112 batch8226Part018_window22_piece3113) (join_windows (step := 24) (j := 1557) batch8226Part018_window22_piece3114 batch8226Part018_window22_piece3115))
private theorem batch8226Part018_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 23 = true := Projected.grow batch8226Part018_through21 batch8226Part018_window22
private theorem batch8226Part018_window23_piece3116 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3116=true := by kernel_check_true
private theorem batch8226Part018_window23_piece3117 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3117=true := by kernel_check_true
private theorem batch8226Part018_window23_piece3118 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3118=true := by kernel_check_true
private theorem batch8226Part018_window23_piece3119 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3119=true := by kernel_check_true
private theorem batch8226Part018_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 779 = true :=
  (join_windows (step := 48) (j := 779) (join_windows (step := 24) (j := 1558) batch8226Part018_window23_piece3116 batch8226Part018_window23_piece3117) (join_windows (step := 24) (j := 1559) batch8226Part018_window23_piece3118 batch8226Part018_window23_piece3119))
private theorem batch8226Part018_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 24 = true := Projected.grow batch8226Part018_through22 batch8226Part018_window23
private theorem batch8226Part018_window24_piece3120 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3120=true := by kernel_check_true
private theorem batch8226Part018_window24_piece3121 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3121=true := by kernel_check_true
private theorem batch8226Part018_window24_piece3122 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3122=true := by kernel_check_true
private theorem batch8226Part018_window24_piece3123 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3123=true := by kernel_check_true
private theorem batch8226Part018_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 780 = true :=
  (join_windows (step := 48) (j := 780) (join_windows (step := 24) (j := 1560) batch8226Part018_window24_piece3120 batch8226Part018_window24_piece3121) (join_windows (step := 24) (j := 1561) batch8226Part018_window24_piece3122 batch8226Part018_window24_piece3123))
private theorem batch8226Part018_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 25 = true := Projected.grow batch8226Part018_through23 batch8226Part018_window24
private theorem batch8226Part018_window25_piece3124 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3124=true := by kernel_check_true
private theorem batch8226Part018_window25_piece3125 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3125=true := by kernel_check_true
private theorem batch8226Part018_window25_piece3126 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3126=true := by kernel_check_true
private theorem batch8226Part018_window25_piece3127 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3127=true := by kernel_check_true
private theorem batch8226Part018_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 781 = true :=
  (join_windows (step := 48) (j := 781) (join_windows (step := 24) (j := 1562) batch8226Part018_window25_piece3124 batch8226Part018_window25_piece3125) (join_windows (step := 24) (j := 1563) batch8226Part018_window25_piece3126 batch8226Part018_window25_piece3127))
private theorem batch8226Part018_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 26 = true := Projected.grow batch8226Part018_through24 batch8226Part018_window25
private theorem batch8226Part018_window26_piece3128 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3128=true := by kernel_check_true
private theorem batch8226Part018_window26_piece3129 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3129=true := by kernel_check_true
private theorem batch8226Part018_window26_piece3130 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3130=true := by kernel_check_true
private theorem batch8226Part018_window26_piece3131 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3131=true := by kernel_check_true
private theorem batch8226Part018_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 782 = true :=
  (join_windows (step := 48) (j := 782) (join_windows (step := 24) (j := 1564) batch8226Part018_window26_piece3128 batch8226Part018_window26_piece3129) (join_windows (step := 24) (j := 1565) batch8226Part018_window26_piece3130 batch8226Part018_window26_piece3131))
private theorem batch8226Part018_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 27 = true := Projected.grow batch8226Part018_through25 batch8226Part018_window26
private theorem batch8226Part018_window27_piece3132 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3132=true := by kernel_check_true
private theorem batch8226Part018_window27_piece3133 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3133=true := by kernel_check_true
private theorem batch8226Part018_window27_piece3134 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3134=true := by kernel_check_true
private theorem batch8226Part018_window27_piece3135 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3135=true := by kernel_check_true
private theorem batch8226Part018_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 783 = true :=
  (join_windows (step := 48) (j := 783) (join_windows (step := 24) (j := 1566) batch8226Part018_window27_piece3132 batch8226Part018_window27_piece3133) (join_windows (step := 24) (j := 1567) batch8226Part018_window27_piece3134 batch8226Part018_window27_piece3135))
private theorem batch8226Part018_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 28 = true := Projected.grow batch8226Part018_through26 batch8226Part018_window27
private theorem batch8226Part018_window28_piece3136 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3136=true := by kernel_check_true
private theorem batch8226Part018_window28_piece3137 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3137=true := by kernel_check_true
private theorem batch8226Part018_window28_piece3138 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3138=true := by kernel_check_true
private theorem batch8226Part018_window28_piece3139 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3139=true := by kernel_check_true
private theorem batch8226Part018_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 784 = true :=
  (join_windows (step := 48) (j := 784) (join_windows (step := 24) (j := 1568) batch8226Part018_window28_piece3136 batch8226Part018_window28_piece3137) (join_windows (step := 24) (j := 1569) batch8226Part018_window28_piece3138 batch8226Part018_window28_piece3139))
private theorem batch8226Part018_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 29 = true := Projected.grow batch8226Part018_through27 batch8226Part018_window28
private theorem batch8226Part018_window29_piece3140 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3140=true := by kernel_check_true
private theorem batch8226Part018_window29_piece3141 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3141=true := by kernel_check_true
private theorem batch8226Part018_window29_piece3142 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3142=true := by kernel_check_true
private theorem batch8226Part018_window29_piece3143 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3143=true := by kernel_check_true
private theorem batch8226Part018_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 785 = true :=
  (join_windows (step := 48) (j := 785) (join_windows (step := 24) (j := 1570) batch8226Part018_window29_piece3140 batch8226Part018_window29_piece3141) (join_windows (step := 24) (j := 1571) batch8226Part018_window29_piece3142 batch8226Part018_window29_piece3143))
private theorem batch8226Part018_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 30 = true := Projected.grow batch8226Part018_through28 batch8226Part018_window29
private theorem batch8226Part018_window30_piece3144 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3144=true := by kernel_check_true
private theorem batch8226Part018_window30_piece3145 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3145=true := by kernel_check_true
private theorem batch8226Part018_window30_piece3146 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3146=true := by kernel_check_true
private theorem batch8226Part018_window30_piece3147 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3147=true := by kernel_check_true
private theorem batch8226Part018_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 786 = true :=
  (join_windows (step := 48) (j := 786) (join_windows (step := 24) (j := 1572) batch8226Part018_window30_piece3144 batch8226Part018_window30_piece3145) (join_windows (step := 24) (j := 1573) batch8226Part018_window30_piece3146 batch8226Part018_window30_piece3147))
private theorem batch8226Part018_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 31 = true := Projected.grow batch8226Part018_through29 batch8226Part018_window30
private theorem batch8226Part018_window31_piece3148 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3148=true := by kernel_check_true
private theorem batch8226Part018_window31_piece3149 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3149=true := by kernel_check_true
private theorem batch8226Part018_window31_piece3150 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3150=true := by kernel_check_true
private theorem batch8226Part018_window31_piece3151 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3151=true := by kernel_check_true
private theorem batch8226Part018_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 787 = true :=
  (join_windows (step := 48) (j := 787) (join_windows (step := 24) (j := 1574) batch8226Part018_window31_piece3148 batch8226Part018_window31_piece3149) (join_windows (step := 24) (j := 1575) batch8226Part018_window31_piece3150 batch8226Part018_window31_piece3151))
private theorem batch8226Part018_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 32 = true := Projected.grow batch8226Part018_through30 batch8226Part018_window31
private theorem batch8226Part018_window32_piece3152 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3152=true := by kernel_check_true
private theorem batch8226Part018_window32_piece3153 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3153=true := by kernel_check_true
private theorem batch8226Part018_window32_piece3154 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3154=true := by kernel_check_true
private theorem batch8226Part018_window32_piece3155 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3155=true := by kernel_check_true
private theorem batch8226Part018_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 788 = true :=
  (join_windows (step := 48) (j := 788) (join_windows (step := 24) (j := 1576) batch8226Part018_window32_piece3152 batch8226Part018_window32_piece3153) (join_windows (step := 24) (j := 1577) batch8226Part018_window32_piece3154 batch8226Part018_window32_piece3155))
private theorem batch8226Part018_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 33 = true := Projected.grow batch8226Part018_through31 batch8226Part018_window32
private theorem batch8226Part018_window33_piece3156 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3156=true := by kernel_check_true
private theorem batch8226Part018_window33_piece3157 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3157=true := by kernel_check_true
private theorem batch8226Part018_window33_piece3158 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3158=true := by kernel_check_true
private theorem batch8226Part018_window33_piece3159 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3159=true := by kernel_check_true
private theorem batch8226Part018_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 789 = true :=
  (join_windows (step := 48) (j := 789) (join_windows (step := 24) (j := 1578) batch8226Part018_window33_piece3156 batch8226Part018_window33_piece3157) (join_windows (step := 24) (j := 1579) batch8226Part018_window33_piece3158 batch8226Part018_window33_piece3159))
private theorem batch8226Part018_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 34 = true := Projected.grow batch8226Part018_through32 batch8226Part018_window33
private theorem batch8226Part018_window34_piece3160 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3160=true := by kernel_check_true
private theorem batch8226Part018_window34_piece3161 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3161=true := by kernel_check_true
private theorem batch8226Part018_window34_piece3162 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3162=true := by kernel_check_true
private theorem batch8226Part018_window34_piece3163 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3163=true := by kernel_check_true
private theorem batch8226Part018_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 790 = true :=
  (join_windows (step := 48) (j := 790) (join_windows (step := 24) (j := 1580) batch8226Part018_window34_piece3160 batch8226Part018_window34_piece3161) (join_windows (step := 24) (j := 1581) batch8226Part018_window34_piece3162 batch8226Part018_window34_piece3163))
private theorem batch8226Part018_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 35 = true := Projected.grow batch8226Part018_through33 batch8226Part018_window34
private theorem batch8226Part018_window35_piece3164 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3164=true := by kernel_check_true
private theorem batch8226Part018_window35_piece3165 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3165=true := by kernel_check_true
private theorem batch8226Part018_window35_piece3166 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3166=true := by kernel_check_true
private theorem batch8226Part018_window35_piece3167 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3167=true := by kernel_check_true
private theorem batch8226Part018_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 791 = true :=
  (join_windows (step := 48) (j := 791) (join_windows (step := 24) (j := 1582) batch8226Part018_window35_piece3164 batch8226Part018_window35_piece3165) (join_windows (step := 24) (j := 1583) batch8226Part018_window35_piece3166 batch8226Part018_window35_piece3167))
private theorem batch8226Part018_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 36 = true := Projected.grow batch8226Part018_through34 batch8226Part018_window35
private theorem batch8226Part018_window36_piece3168 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3168=true := by kernel_check_true
private theorem batch8226Part018_window36_piece3169 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3169=true := by kernel_check_true
private theorem batch8226Part018_window36_piece3170 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3170=true := by kernel_check_true
private theorem batch8226Part018_window36_piece3171 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3171=true := by kernel_check_true
private theorem batch8226Part018_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 792 = true :=
  (join_windows (step := 48) (j := 792) (join_windows (step := 24) (j := 1584) batch8226Part018_window36_piece3168 batch8226Part018_window36_piece3169) (join_windows (step := 24) (j := 1585) batch8226Part018_window36_piece3170 batch8226Part018_window36_piece3171))
private theorem batch8226Part018_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 37 = true := Projected.grow batch8226Part018_through35 batch8226Part018_window36
private theorem batch8226Part018_window37_piece3172 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3172=true := by kernel_check_true
private theorem batch8226Part018_window37_piece3173 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3173=true := by kernel_check_true
private theorem batch8226Part018_window37_piece3174 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3174=true := by kernel_check_true
private theorem batch8226Part018_window37_piece3175 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3175=true := by kernel_check_true
private theorem batch8226Part018_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 793 = true :=
  (join_windows (step := 48) (j := 793) (join_windows (step := 24) (j := 1586) batch8226Part018_window37_piece3172 batch8226Part018_window37_piece3173) (join_windows (step := 24) (j := 1587) batch8226Part018_window37_piece3174 batch8226Part018_window37_piece3175))
private theorem batch8226Part018_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 38 = true := Projected.grow batch8226Part018_through36 batch8226Part018_window37
private theorem batch8226Part018_window38_piece3176 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3176=true := by kernel_check_true
private theorem batch8226Part018_window38_piece3177 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3177=true := by kernel_check_true
private theorem batch8226Part018_window38_piece3178 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3178=true := by kernel_check_true
private theorem batch8226Part018_window38_piece3179 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3179=true := by kernel_check_true
private theorem batch8226Part018_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 794 = true :=
  (join_windows (step := 48) (j := 794) (join_windows (step := 24) (j := 1588) batch8226Part018_window38_piece3176 batch8226Part018_window38_piece3177) (join_windows (step := 24) (j := 1589) batch8226Part018_window38_piece3178 batch8226Part018_window38_piece3179))
private theorem batch8226Part018_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 39 = true := Projected.grow batch8226Part018_through37 batch8226Part018_window38
private theorem batch8226Part018_window39_piece3180 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3180=true := by kernel_check_true
private theorem batch8226Part018_window39_piece3181 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3181=true := by kernel_check_true
private theorem batch8226Part018_window39_piece3182 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3182=true := by kernel_check_true
private theorem batch8226Part018_window39_piece3183 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3183=true := by kernel_check_true
private theorem batch8226Part018_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 795 = true :=
  (join_windows (step := 48) (j := 795) (join_windows (step := 24) (j := 1590) batch8226Part018_window39_piece3180 batch8226Part018_window39_piece3181) (join_windows (step := 24) (j := 1591) batch8226Part018_window39_piece3182 batch8226Part018_window39_piece3183))
private theorem batch8226Part018_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 40 = true := Projected.grow batch8226Part018_through38 batch8226Part018_window39
private theorem batch8226Part018_window40_piece3184 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3184=true := by kernel_check_true
private theorem batch8226Part018_window40_piece3185 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3185=true := by kernel_check_true
private theorem batch8226Part018_window40_piece3186 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3186=true := by kernel_check_true
private theorem batch8226Part018_window40_piece3187 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3187=true := by kernel_check_true
private theorem batch8226Part018_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 796 = true :=
  (join_windows (step := 48) (j := 796) (join_windows (step := 24) (j := 1592) batch8226Part018_window40_piece3184 batch8226Part018_window40_piece3185) (join_windows (step := 24) (j := 1593) batch8226Part018_window40_piece3186 batch8226Part018_window40_piece3187))
private theorem batch8226Part018_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 41 = true := Projected.grow batch8226Part018_through39 batch8226Part018_window40
private theorem batch8226Part018_window41_piece3188 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3188=true := by kernel_check_true
private theorem batch8226Part018_window41_piece3189 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3189=true := by kernel_check_true
private theorem batch8226Part018_window41_piece3190 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3190=true := by kernel_check_true
private theorem batch8226Part018_window41_piece3191 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3191=true := by kernel_check_true
private theorem batch8226Part018_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 797 = true :=
  (join_windows (step := 48) (j := 797) (join_windows (step := 24) (j := 1594) batch8226Part018_window41_piece3188 batch8226Part018_window41_piece3189) (join_windows (step := 24) (j := 1595) batch8226Part018_window41_piece3190 batch8226Part018_window41_piece3191))
private theorem batch8226Part018_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 42 = true := Projected.grow batch8226Part018_through40 batch8226Part018_window41
theorem batch8226Part018 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 756 42 = true := batch8226Part018_through41

end Levine.BookPair.IntegerChecks
