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


private theorem batch8226Part017_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 0 = true := rfl
private theorem batch8226Part017_window0_piece2856 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2856=true := by kernel_check_true
private theorem batch8226Part017_window0_piece2857 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2857=true := by kernel_check_true
private theorem batch8226Part017_window0_piece2858 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2858=true := by kernel_check_true
private theorem batch8226Part017_window0_piece2859 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2859=true := by kernel_check_true
private theorem batch8226Part017_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 = true :=
  (join_windows (step := 48) (j := 714) (join_windows (step := 24) (j := 1428) batch8226Part017_window0_piece2856 batch8226Part017_window0_piece2857) (join_windows (step := 24) (j := 1429) batch8226Part017_window0_piece2858 batch8226Part017_window0_piece2859))
private theorem batch8226Part017_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 1 = true := Projected.grow batch8226Part017_initial batch8226Part017_window0
private theorem batch8226Part017_window1_piece2860 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2860=true := by kernel_check_true
private theorem batch8226Part017_window1_piece2861 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2861=true := by kernel_check_true
private theorem batch8226Part017_window1_piece2862 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2862=true := by kernel_check_true
private theorem batch8226Part017_window1_piece2863 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2863=true := by kernel_check_true
private theorem batch8226Part017_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 715 = true :=
  (join_windows (step := 48) (j := 715) (join_windows (step := 24) (j := 1430) batch8226Part017_window1_piece2860 batch8226Part017_window1_piece2861) (join_windows (step := 24) (j := 1431) batch8226Part017_window1_piece2862 batch8226Part017_window1_piece2863))
private theorem batch8226Part017_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 2 = true := Projected.grow batch8226Part017_through0 batch8226Part017_window1
private theorem batch8226Part017_window2_piece2864 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2864=true := by kernel_check_true
private theorem batch8226Part017_window2_piece2865 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2865=true := by kernel_check_true
private theorem batch8226Part017_window2_piece2866 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2866=true := by kernel_check_true
private theorem batch8226Part017_window2_piece2867 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2867=true := by kernel_check_true
private theorem batch8226Part017_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 716 = true :=
  (join_windows (step := 48) (j := 716) (join_windows (step := 24) (j := 1432) batch8226Part017_window2_piece2864 batch8226Part017_window2_piece2865) (join_windows (step := 24) (j := 1433) batch8226Part017_window2_piece2866 batch8226Part017_window2_piece2867))
private theorem batch8226Part017_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 3 = true := Projected.grow batch8226Part017_through1 batch8226Part017_window2
private theorem batch8226Part017_window3_piece2868 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2868=true := by kernel_check_true
private theorem batch8226Part017_window3_piece2869 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2869=true := by kernel_check_true
private theorem batch8226Part017_window3_piece2870 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2870=true := by kernel_check_true
private theorem batch8226Part017_window3_piece2871 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2871=true := by kernel_check_true
private theorem batch8226Part017_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 717 = true :=
  (join_windows (step := 48) (j := 717) (join_windows (step := 24) (j := 1434) batch8226Part017_window3_piece2868 batch8226Part017_window3_piece2869) (join_windows (step := 24) (j := 1435) batch8226Part017_window3_piece2870 batch8226Part017_window3_piece2871))
private theorem batch8226Part017_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 4 = true := Projected.grow batch8226Part017_through2 batch8226Part017_window3
private theorem batch8226Part017_window4_piece2872 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2872=true := by kernel_check_true
private theorem batch8226Part017_window4_piece2873 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2873=true := by kernel_check_true
private theorem batch8226Part017_window4_piece2874 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2874=true := by kernel_check_true
private theorem batch8226Part017_window4_piece2875 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2875=true := by kernel_check_true
private theorem batch8226Part017_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 718 = true :=
  (join_windows (step := 48) (j := 718) (join_windows (step := 24) (j := 1436) batch8226Part017_window4_piece2872 batch8226Part017_window4_piece2873) (join_windows (step := 24) (j := 1437) batch8226Part017_window4_piece2874 batch8226Part017_window4_piece2875))
private theorem batch8226Part017_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 5 = true := Projected.grow batch8226Part017_through3 batch8226Part017_window4
private theorem batch8226Part017_window5_piece2876 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2876=true := by kernel_check_true
private theorem batch8226Part017_window5_piece2877 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2877=true := by kernel_check_true
private theorem batch8226Part017_window5_piece2878 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2878=true := by kernel_check_true
private theorem batch8226Part017_window5_piece2879 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2879=true := by kernel_check_true
private theorem batch8226Part017_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 719 = true :=
  (join_windows (step := 48) (j := 719) (join_windows (step := 24) (j := 1438) batch8226Part017_window5_piece2876 batch8226Part017_window5_piece2877) (join_windows (step := 24) (j := 1439) batch8226Part017_window5_piece2878 batch8226Part017_window5_piece2879))
private theorem batch8226Part017_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 6 = true := Projected.grow batch8226Part017_through4 batch8226Part017_window5
private theorem batch8226Part017_window6_piece2880 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2880=true := by kernel_check_true
private theorem batch8226Part017_window6_piece2881 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2881=true := by kernel_check_true
private theorem batch8226Part017_window6_piece2882 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2882=true := by kernel_check_true
private theorem batch8226Part017_window6_piece2883 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2883=true := by kernel_check_true
private theorem batch8226Part017_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 720 = true :=
  (join_windows (step := 48) (j := 720) (join_windows (step := 24) (j := 1440) batch8226Part017_window6_piece2880 batch8226Part017_window6_piece2881) (join_windows (step := 24) (j := 1441) batch8226Part017_window6_piece2882 batch8226Part017_window6_piece2883))
private theorem batch8226Part017_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 7 = true := Projected.grow batch8226Part017_through5 batch8226Part017_window6
private theorem batch8226Part017_window7_piece2884 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2884=true := by kernel_check_true
private theorem batch8226Part017_window7_piece2885 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2885=true := by kernel_check_true
private theorem batch8226Part017_window7_piece2886 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2886=true := by kernel_check_true
private theorem batch8226Part017_window7_piece2887 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2887=true := by kernel_check_true
private theorem batch8226Part017_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 721 = true :=
  (join_windows (step := 48) (j := 721) (join_windows (step := 24) (j := 1442) batch8226Part017_window7_piece2884 batch8226Part017_window7_piece2885) (join_windows (step := 24) (j := 1443) batch8226Part017_window7_piece2886 batch8226Part017_window7_piece2887))
private theorem batch8226Part017_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 8 = true := Projected.grow batch8226Part017_through6 batch8226Part017_window7
private theorem batch8226Part017_window8_piece2888 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2888=true := by kernel_check_true
private theorem batch8226Part017_window8_piece2889 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2889=true := by kernel_check_true
private theorem batch8226Part017_window8_piece2890 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2890=true := by kernel_check_true
private theorem batch8226Part017_window8_piece2891 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2891=true := by kernel_check_true
private theorem batch8226Part017_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 722 = true :=
  (join_windows (step := 48) (j := 722) (join_windows (step := 24) (j := 1444) batch8226Part017_window8_piece2888 batch8226Part017_window8_piece2889) (join_windows (step := 24) (j := 1445) batch8226Part017_window8_piece2890 batch8226Part017_window8_piece2891))
private theorem batch8226Part017_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 9 = true := Projected.grow batch8226Part017_through7 batch8226Part017_window8
private theorem batch8226Part017_window9_piece2892 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2892=true := by kernel_check_true
private theorem batch8226Part017_window9_piece2893 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2893=true := by kernel_check_true
private theorem batch8226Part017_window9_piece2894 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2894=true := by kernel_check_true
private theorem batch8226Part017_window9_piece2895 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2895=true := by kernel_check_true
private theorem batch8226Part017_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 723 = true :=
  (join_windows (step := 48) (j := 723) (join_windows (step := 24) (j := 1446) batch8226Part017_window9_piece2892 batch8226Part017_window9_piece2893) (join_windows (step := 24) (j := 1447) batch8226Part017_window9_piece2894 batch8226Part017_window9_piece2895))
private theorem batch8226Part017_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 10 = true := Projected.grow batch8226Part017_through8 batch8226Part017_window9
private theorem batch8226Part017_window10_piece2896 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2896=true := by kernel_check_true
private theorem batch8226Part017_window10_piece2897 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2897=true := by kernel_check_true
private theorem batch8226Part017_window10_piece2898 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2898=true := by kernel_check_true
private theorem batch8226Part017_window10_piece2899 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2899=true := by kernel_check_true
private theorem batch8226Part017_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 724 = true :=
  (join_windows (step := 48) (j := 724) (join_windows (step := 24) (j := 1448) batch8226Part017_window10_piece2896 batch8226Part017_window10_piece2897) (join_windows (step := 24) (j := 1449) batch8226Part017_window10_piece2898 batch8226Part017_window10_piece2899))
private theorem batch8226Part017_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 11 = true := Projected.grow batch8226Part017_through9 batch8226Part017_window10
private theorem batch8226Part017_window11_piece2900 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2900=true := by kernel_check_true
private theorem batch8226Part017_window11_piece2901 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2901=true := by kernel_check_true
private theorem batch8226Part017_window11_piece2902 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2902=true := by kernel_check_true
private theorem batch8226Part017_window11_piece2903 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2903=true := by kernel_check_true
private theorem batch8226Part017_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 725 = true :=
  (join_windows (step := 48) (j := 725) (join_windows (step := 24) (j := 1450) batch8226Part017_window11_piece2900 batch8226Part017_window11_piece2901) (join_windows (step := 24) (j := 1451) batch8226Part017_window11_piece2902 batch8226Part017_window11_piece2903))
private theorem batch8226Part017_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 12 = true := Projected.grow batch8226Part017_through10 batch8226Part017_window11
private theorem batch8226Part017_window12_piece2904 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2904=true := by kernel_check_true
private theorem batch8226Part017_window12_piece2905 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2905=true := by kernel_check_true
private theorem batch8226Part017_window12_piece2906 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2906=true := by kernel_check_true
private theorem batch8226Part017_window12_piece2907 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2907=true := by kernel_check_true
private theorem batch8226Part017_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 726 = true :=
  (join_windows (step := 48) (j := 726) (join_windows (step := 24) (j := 1452) batch8226Part017_window12_piece2904 batch8226Part017_window12_piece2905) (join_windows (step := 24) (j := 1453) batch8226Part017_window12_piece2906 batch8226Part017_window12_piece2907))
private theorem batch8226Part017_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 13 = true := Projected.grow batch8226Part017_through11 batch8226Part017_window12
private theorem batch8226Part017_window13_piece2908 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2908=true := by kernel_check_true
private theorem batch8226Part017_window13_piece2909 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2909=true := by kernel_check_true
private theorem batch8226Part017_window13_piece2910 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2910=true := by kernel_check_true
private theorem batch8226Part017_window13_piece2911 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2911=true := by kernel_check_true
private theorem batch8226Part017_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 727 = true :=
  (join_windows (step := 48) (j := 727) (join_windows (step := 24) (j := 1454) batch8226Part017_window13_piece2908 batch8226Part017_window13_piece2909) (join_windows (step := 24) (j := 1455) batch8226Part017_window13_piece2910 batch8226Part017_window13_piece2911))
private theorem batch8226Part017_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 14 = true := Projected.grow batch8226Part017_through12 batch8226Part017_window13
private theorem batch8226Part017_window14_piece2912 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2912=true := by kernel_check_true
private theorem batch8226Part017_window14_piece2913 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2913=true := by kernel_check_true
private theorem batch8226Part017_window14_piece2914 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2914=true := by kernel_check_true
private theorem batch8226Part017_window14_piece2915 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2915=true := by kernel_check_true
private theorem batch8226Part017_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 728 = true :=
  (join_windows (step := 48) (j := 728) (join_windows (step := 24) (j := 1456) batch8226Part017_window14_piece2912 batch8226Part017_window14_piece2913) (join_windows (step := 24) (j := 1457) batch8226Part017_window14_piece2914 batch8226Part017_window14_piece2915))
private theorem batch8226Part017_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 15 = true := Projected.grow batch8226Part017_through13 batch8226Part017_window14
private theorem batch8226Part017_window15_piece2916 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2916=true := by kernel_check_true
private theorem batch8226Part017_window15_piece2917 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2917=true := by kernel_check_true
private theorem batch8226Part017_window15_piece2918 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2918=true := by kernel_check_true
private theorem batch8226Part017_window15_piece2919 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2919=true := by kernel_check_true
private theorem batch8226Part017_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 729 = true :=
  (join_windows (step := 48) (j := 729) (join_windows (step := 24) (j := 1458) batch8226Part017_window15_piece2916 batch8226Part017_window15_piece2917) (join_windows (step := 24) (j := 1459) batch8226Part017_window15_piece2918 batch8226Part017_window15_piece2919))
private theorem batch8226Part017_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 16 = true := Projected.grow batch8226Part017_through14 batch8226Part017_window15
private theorem batch8226Part017_window16_piece2920 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2920=true := by kernel_check_true
private theorem batch8226Part017_window16_piece2921 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2921=true := by kernel_check_true
private theorem batch8226Part017_window16_piece2922 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2922=true := by kernel_check_true
private theorem batch8226Part017_window16_piece2923 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2923=true := by kernel_check_true
private theorem batch8226Part017_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 730 = true :=
  (join_windows (step := 48) (j := 730) (join_windows (step := 24) (j := 1460) batch8226Part017_window16_piece2920 batch8226Part017_window16_piece2921) (join_windows (step := 24) (j := 1461) batch8226Part017_window16_piece2922 batch8226Part017_window16_piece2923))
private theorem batch8226Part017_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 17 = true := Projected.grow batch8226Part017_through15 batch8226Part017_window16
private theorem batch8226Part017_window17_piece2924 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2924=true := by kernel_check_true
private theorem batch8226Part017_window17_piece2925 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2925=true := by kernel_check_true
private theorem batch8226Part017_window17_piece2926 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2926=true := by kernel_check_true
private theorem batch8226Part017_window17_piece2927 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2927=true := by kernel_check_true
private theorem batch8226Part017_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 731 = true :=
  (join_windows (step := 48) (j := 731) (join_windows (step := 24) (j := 1462) batch8226Part017_window17_piece2924 batch8226Part017_window17_piece2925) (join_windows (step := 24) (j := 1463) batch8226Part017_window17_piece2926 batch8226Part017_window17_piece2927))
private theorem batch8226Part017_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 18 = true := Projected.grow batch8226Part017_through16 batch8226Part017_window17
private theorem batch8226Part017_window18_piece2928 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2928=true := by kernel_check_true
private theorem batch8226Part017_window18_piece2929 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2929=true := by kernel_check_true
private theorem batch8226Part017_window18_piece2930 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2930=true := by kernel_check_true
private theorem batch8226Part017_window18_piece2931 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2931=true := by kernel_check_true
private theorem batch8226Part017_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 732 = true :=
  (join_windows (step := 48) (j := 732) (join_windows (step := 24) (j := 1464) batch8226Part017_window18_piece2928 batch8226Part017_window18_piece2929) (join_windows (step := 24) (j := 1465) batch8226Part017_window18_piece2930 batch8226Part017_window18_piece2931))
private theorem batch8226Part017_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 19 = true := Projected.grow batch8226Part017_through17 batch8226Part017_window18
private theorem batch8226Part017_window19_piece2932 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2932=true := by kernel_check_true
private theorem batch8226Part017_window19_piece2933 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2933=true := by kernel_check_true
private theorem batch8226Part017_window19_piece2934 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2934=true := by kernel_check_true
private theorem batch8226Part017_window19_piece2935 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2935=true := by kernel_check_true
private theorem batch8226Part017_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 733 = true :=
  (join_windows (step := 48) (j := 733) (join_windows (step := 24) (j := 1466) batch8226Part017_window19_piece2932 batch8226Part017_window19_piece2933) (join_windows (step := 24) (j := 1467) batch8226Part017_window19_piece2934 batch8226Part017_window19_piece2935))
private theorem batch8226Part017_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 20 = true := Projected.grow batch8226Part017_through18 batch8226Part017_window19
private theorem batch8226Part017_window20_piece2936 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2936=true := by kernel_check_true
private theorem batch8226Part017_window20_piece2937 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2937=true := by kernel_check_true
private theorem batch8226Part017_window20_piece2938 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2938=true := by kernel_check_true
private theorem batch8226Part017_window20_piece2939 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2939=true := by kernel_check_true
private theorem batch8226Part017_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 734 = true :=
  (join_windows (step := 48) (j := 734) (join_windows (step := 24) (j := 1468) batch8226Part017_window20_piece2936 batch8226Part017_window20_piece2937) (join_windows (step := 24) (j := 1469) batch8226Part017_window20_piece2938 batch8226Part017_window20_piece2939))
private theorem batch8226Part017_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 21 = true := Projected.grow batch8226Part017_through19 batch8226Part017_window20
private theorem batch8226Part017_window21_piece2940 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2940=true := by kernel_check_true
private theorem batch8226Part017_window21_piece2941 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2941=true := by kernel_check_true
private theorem batch8226Part017_window21_piece2942 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2942=true := by kernel_check_true
private theorem batch8226Part017_window21_piece2943 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2943=true := by kernel_check_true
private theorem batch8226Part017_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 735 = true :=
  (join_windows (step := 48) (j := 735) (join_windows (step := 24) (j := 1470) batch8226Part017_window21_piece2940 batch8226Part017_window21_piece2941) (join_windows (step := 24) (j := 1471) batch8226Part017_window21_piece2942 batch8226Part017_window21_piece2943))
private theorem batch8226Part017_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 22 = true := Projected.grow batch8226Part017_through20 batch8226Part017_window21
private theorem batch8226Part017_window22_piece2944 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2944=true := by kernel_check_true
private theorem batch8226Part017_window22_piece2945 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2945=true := by kernel_check_true
private theorem batch8226Part017_window22_piece2946 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2946=true := by kernel_check_true
private theorem batch8226Part017_window22_piece2947 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2947=true := by kernel_check_true
private theorem batch8226Part017_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 736 = true :=
  (join_windows (step := 48) (j := 736) (join_windows (step := 24) (j := 1472) batch8226Part017_window22_piece2944 batch8226Part017_window22_piece2945) (join_windows (step := 24) (j := 1473) batch8226Part017_window22_piece2946 batch8226Part017_window22_piece2947))
private theorem batch8226Part017_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 23 = true := Projected.grow batch8226Part017_through21 batch8226Part017_window22
private theorem batch8226Part017_window23_piece2948 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2948=true := by kernel_check_true
private theorem batch8226Part017_window23_piece2949 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2949=true := by kernel_check_true
private theorem batch8226Part017_window23_piece2950 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2950=true := by kernel_check_true
private theorem batch8226Part017_window23_piece2951 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2951=true := by kernel_check_true
private theorem batch8226Part017_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 737 = true :=
  (join_windows (step := 48) (j := 737) (join_windows (step := 24) (j := 1474) batch8226Part017_window23_piece2948 batch8226Part017_window23_piece2949) (join_windows (step := 24) (j := 1475) batch8226Part017_window23_piece2950 batch8226Part017_window23_piece2951))
private theorem batch8226Part017_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 24 = true := Projected.grow batch8226Part017_through22 batch8226Part017_window23
private theorem batch8226Part017_window24_piece2952 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2952=true := by kernel_check_true
private theorem batch8226Part017_window24_piece2953 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2953=true := by kernel_check_true
private theorem batch8226Part017_window24_piece2954 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2954=true := by kernel_check_true
private theorem batch8226Part017_window24_piece2955 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2955=true := by kernel_check_true
private theorem batch8226Part017_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 738 = true :=
  (join_windows (step := 48) (j := 738) (join_windows (step := 24) (j := 1476) batch8226Part017_window24_piece2952 batch8226Part017_window24_piece2953) (join_windows (step := 24) (j := 1477) batch8226Part017_window24_piece2954 batch8226Part017_window24_piece2955))
private theorem batch8226Part017_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 25 = true := Projected.grow batch8226Part017_through23 batch8226Part017_window24
private theorem batch8226Part017_window25_piece2956 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2956=true := by kernel_check_true
private theorem batch8226Part017_window25_piece2957 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2957=true := by kernel_check_true
private theorem batch8226Part017_window25_piece2958 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2958=true := by kernel_check_true
private theorem batch8226Part017_window25_piece2959 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2959=true := by kernel_check_true
private theorem batch8226Part017_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 739 = true :=
  (join_windows (step := 48) (j := 739) (join_windows (step := 24) (j := 1478) batch8226Part017_window25_piece2956 batch8226Part017_window25_piece2957) (join_windows (step := 24) (j := 1479) batch8226Part017_window25_piece2958 batch8226Part017_window25_piece2959))
private theorem batch8226Part017_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 26 = true := Projected.grow batch8226Part017_through24 batch8226Part017_window25
private theorem batch8226Part017_window26_piece2960 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2960=true := by kernel_check_true
private theorem batch8226Part017_window26_piece2961 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2961=true := by kernel_check_true
private theorem batch8226Part017_window26_piece2962 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2962=true := by kernel_check_true
private theorem batch8226Part017_window26_piece2963 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2963=true := by kernel_check_true
private theorem batch8226Part017_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 740 = true :=
  (join_windows (step := 48) (j := 740) (join_windows (step := 24) (j := 1480) batch8226Part017_window26_piece2960 batch8226Part017_window26_piece2961) (join_windows (step := 24) (j := 1481) batch8226Part017_window26_piece2962 batch8226Part017_window26_piece2963))
private theorem batch8226Part017_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 27 = true := Projected.grow batch8226Part017_through25 batch8226Part017_window26
private theorem batch8226Part017_window27_piece2964 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2964=true := by kernel_check_true
private theorem batch8226Part017_window27_piece2965 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2965=true := by kernel_check_true
private theorem batch8226Part017_window27_piece2966 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2966=true := by kernel_check_true
private theorem batch8226Part017_window27_piece2967 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2967=true := by kernel_check_true
private theorem batch8226Part017_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 741 = true :=
  (join_windows (step := 48) (j := 741) (join_windows (step := 24) (j := 1482) batch8226Part017_window27_piece2964 batch8226Part017_window27_piece2965) (join_windows (step := 24) (j := 1483) batch8226Part017_window27_piece2966 batch8226Part017_window27_piece2967))
private theorem batch8226Part017_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 28 = true := Projected.grow batch8226Part017_through26 batch8226Part017_window27
private theorem batch8226Part017_window28_piece2968 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2968=true := by kernel_check_true
private theorem batch8226Part017_window28_piece2969 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2969=true := by kernel_check_true
private theorem batch8226Part017_window28_piece2970 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2970=true := by kernel_check_true
private theorem batch8226Part017_window28_piece2971 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2971=true := by kernel_check_true
private theorem batch8226Part017_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 742 = true :=
  (join_windows (step := 48) (j := 742) (join_windows (step := 24) (j := 1484) batch8226Part017_window28_piece2968 batch8226Part017_window28_piece2969) (join_windows (step := 24) (j := 1485) batch8226Part017_window28_piece2970 batch8226Part017_window28_piece2971))
private theorem batch8226Part017_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 29 = true := Projected.grow batch8226Part017_through27 batch8226Part017_window28
private theorem batch8226Part017_window29_piece2972 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2972=true := by kernel_check_true
private theorem batch8226Part017_window29_piece2973 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2973=true := by kernel_check_true
private theorem batch8226Part017_window29_piece2974 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2974=true := by kernel_check_true
private theorem batch8226Part017_window29_piece2975 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2975=true := by kernel_check_true
private theorem batch8226Part017_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 743 = true :=
  (join_windows (step := 48) (j := 743) (join_windows (step := 24) (j := 1486) batch8226Part017_window29_piece2972 batch8226Part017_window29_piece2973) (join_windows (step := 24) (j := 1487) batch8226Part017_window29_piece2974 batch8226Part017_window29_piece2975))
private theorem batch8226Part017_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 30 = true := Projected.grow batch8226Part017_through28 batch8226Part017_window29
private theorem batch8226Part017_window30_piece2976 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2976=true := by kernel_check_true
private theorem batch8226Part017_window30_piece2977 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2977=true := by kernel_check_true
private theorem batch8226Part017_window30_piece2978 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2978=true := by kernel_check_true
private theorem batch8226Part017_window30_piece2979 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2979=true := by kernel_check_true
private theorem batch8226Part017_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 744 = true :=
  (join_windows (step := 48) (j := 744) (join_windows (step := 24) (j := 1488) batch8226Part017_window30_piece2976 batch8226Part017_window30_piece2977) (join_windows (step := 24) (j := 1489) batch8226Part017_window30_piece2978 batch8226Part017_window30_piece2979))
private theorem batch8226Part017_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 31 = true := Projected.grow batch8226Part017_through29 batch8226Part017_window30
private theorem batch8226Part017_window31_piece2980 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2980=true := by kernel_check_true
private theorem batch8226Part017_window31_piece2981 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2981=true := by kernel_check_true
private theorem batch8226Part017_window31_piece2982 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2982=true := by kernel_check_true
private theorem batch8226Part017_window31_piece2983 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2983=true := by kernel_check_true
private theorem batch8226Part017_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 745 = true :=
  (join_windows (step := 48) (j := 745) (join_windows (step := 24) (j := 1490) batch8226Part017_window31_piece2980 batch8226Part017_window31_piece2981) (join_windows (step := 24) (j := 1491) batch8226Part017_window31_piece2982 batch8226Part017_window31_piece2983))
private theorem batch8226Part017_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 32 = true := Projected.grow batch8226Part017_through30 batch8226Part017_window31
private theorem batch8226Part017_window32_piece2984 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2984=true := by kernel_check_true
private theorem batch8226Part017_window32_piece2985 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2985=true := by kernel_check_true
private theorem batch8226Part017_window32_piece2986 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2986=true := by kernel_check_true
private theorem batch8226Part017_window32_piece2987 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2987=true := by kernel_check_true
private theorem batch8226Part017_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 746 = true :=
  (join_windows (step := 48) (j := 746) (join_windows (step := 24) (j := 1492) batch8226Part017_window32_piece2984 batch8226Part017_window32_piece2985) (join_windows (step := 24) (j := 1493) batch8226Part017_window32_piece2986 batch8226Part017_window32_piece2987))
private theorem batch8226Part017_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 33 = true := Projected.grow batch8226Part017_through31 batch8226Part017_window32
private theorem batch8226Part017_window33_piece2988 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2988=true := by kernel_check_true
private theorem batch8226Part017_window33_piece2989 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2989=true := by kernel_check_true
private theorem batch8226Part017_window33_piece2990 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2990=true := by kernel_check_true
private theorem batch8226Part017_window33_piece2991 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2991=true := by kernel_check_true
private theorem batch8226Part017_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 747 = true :=
  (join_windows (step := 48) (j := 747) (join_windows (step := 24) (j := 1494) batch8226Part017_window33_piece2988 batch8226Part017_window33_piece2989) (join_windows (step := 24) (j := 1495) batch8226Part017_window33_piece2990 batch8226Part017_window33_piece2991))
private theorem batch8226Part017_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 34 = true := Projected.grow batch8226Part017_through32 batch8226Part017_window33
private theorem batch8226Part017_window34_piece2992 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2992=true := by kernel_check_true
private theorem batch8226Part017_window34_piece2993 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2993=true := by kernel_check_true
private theorem batch8226Part017_window34_piece2994 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2994=true := by kernel_check_true
private theorem batch8226Part017_window34_piece2995 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2995=true := by kernel_check_true
private theorem batch8226Part017_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 748 = true :=
  (join_windows (step := 48) (j := 748) (join_windows (step := 24) (j := 1496) batch8226Part017_window34_piece2992 batch8226Part017_window34_piece2993) (join_windows (step := 24) (j := 1497) batch8226Part017_window34_piece2994 batch8226Part017_window34_piece2995))
private theorem batch8226Part017_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 35 = true := Projected.grow batch8226Part017_through33 batch8226Part017_window34
private theorem batch8226Part017_window35_piece2996 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2996=true := by kernel_check_true
private theorem batch8226Part017_window35_piece2997 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2997=true := by kernel_check_true
private theorem batch8226Part017_window35_piece2998 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2998=true := by kernel_check_true
private theorem batch8226Part017_window35_piece2999 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2999=true := by kernel_check_true
private theorem batch8226Part017_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 749 = true :=
  (join_windows (step := 48) (j := 749) (join_windows (step := 24) (j := 1498) batch8226Part017_window35_piece2996 batch8226Part017_window35_piece2997) (join_windows (step := 24) (j := 1499) batch8226Part017_window35_piece2998 batch8226Part017_window35_piece2999))
private theorem batch8226Part017_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 36 = true := Projected.grow batch8226Part017_through34 batch8226Part017_window35
private theorem batch8226Part017_window36_piece3000 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3000=true := by kernel_check_true
private theorem batch8226Part017_window36_piece3001 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3001=true := by kernel_check_true
private theorem batch8226Part017_window36_piece3002 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3002=true := by kernel_check_true
private theorem batch8226Part017_window36_piece3003 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3003=true := by kernel_check_true
private theorem batch8226Part017_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 750 = true :=
  (join_windows (step := 48) (j := 750) (join_windows (step := 24) (j := 1500) batch8226Part017_window36_piece3000 batch8226Part017_window36_piece3001) (join_windows (step := 24) (j := 1501) batch8226Part017_window36_piece3002 batch8226Part017_window36_piece3003))
private theorem batch8226Part017_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 37 = true := Projected.grow batch8226Part017_through35 batch8226Part017_window36
private theorem batch8226Part017_window37_piece3004 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3004=true := by kernel_check_true
private theorem batch8226Part017_window37_piece3005 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3005=true := by kernel_check_true
private theorem batch8226Part017_window37_piece3006 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3006=true := by kernel_check_true
private theorem batch8226Part017_window37_piece3007 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3007=true := by kernel_check_true
private theorem batch8226Part017_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 751 = true :=
  (join_windows (step := 48) (j := 751) (join_windows (step := 24) (j := 1502) batch8226Part017_window37_piece3004 batch8226Part017_window37_piece3005) (join_windows (step := 24) (j := 1503) batch8226Part017_window37_piece3006 batch8226Part017_window37_piece3007))
private theorem batch8226Part017_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 38 = true := Projected.grow batch8226Part017_through36 batch8226Part017_window37
private theorem batch8226Part017_window38_piece3008 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3008=true := by kernel_check_true
private theorem batch8226Part017_window38_piece3009 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3009=true := by kernel_check_true
private theorem batch8226Part017_window38_piece3010 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3010=true := by kernel_check_true
private theorem batch8226Part017_window38_piece3011 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3011=true := by kernel_check_true
private theorem batch8226Part017_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 752 = true :=
  (join_windows (step := 48) (j := 752) (join_windows (step := 24) (j := 1504) batch8226Part017_window38_piece3008 batch8226Part017_window38_piece3009) (join_windows (step := 24) (j := 1505) batch8226Part017_window38_piece3010 batch8226Part017_window38_piece3011))
private theorem batch8226Part017_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 39 = true := Projected.grow batch8226Part017_through37 batch8226Part017_window38
private theorem batch8226Part017_window39_piece3012 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3012=true := by kernel_check_true
private theorem batch8226Part017_window39_piece3013 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3013=true := by kernel_check_true
private theorem batch8226Part017_window39_piece3014 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3014=true := by kernel_check_true
private theorem batch8226Part017_window39_piece3015 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3015=true := by kernel_check_true
private theorem batch8226Part017_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 753 = true :=
  (join_windows (step := 48) (j := 753) (join_windows (step := 24) (j := 1506) batch8226Part017_window39_piece3012 batch8226Part017_window39_piece3013) (join_windows (step := 24) (j := 1507) batch8226Part017_window39_piece3014 batch8226Part017_window39_piece3015))
private theorem batch8226Part017_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 40 = true := Projected.grow batch8226Part017_through38 batch8226Part017_window39
private theorem batch8226Part017_window40_piece3016 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3016=true := by kernel_check_true
private theorem batch8226Part017_window40_piece3017 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3017=true := by kernel_check_true
private theorem batch8226Part017_window40_piece3018 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3018=true := by kernel_check_true
private theorem batch8226Part017_window40_piece3019 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3019=true := by kernel_check_true
private theorem batch8226Part017_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 754 = true :=
  (join_windows (step := 48) (j := 754) (join_windows (step := 24) (j := 1508) batch8226Part017_window40_piece3016 batch8226Part017_window40_piece3017) (join_windows (step := 24) (j := 1509) batch8226Part017_window40_piece3018 batch8226Part017_window40_piece3019))
private theorem batch8226Part017_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 41 = true := Projected.grow batch8226Part017_through39 batch8226Part017_window40
private theorem batch8226Part017_window41_piece3020 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3020=true := by kernel_check_true
private theorem batch8226Part017_window41_piece3021 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3021=true := by kernel_check_true
private theorem batch8226Part017_window41_piece3022 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3022=true := by kernel_check_true
private theorem batch8226Part017_window41_piece3023 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3023=true := by kernel_check_true
private theorem batch8226Part017_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 755 = true :=
  (join_windows (step := 48) (j := 755) (join_windows (step := 24) (j := 1510) batch8226Part017_window41_piece3020 batch8226Part017_window41_piece3021) (join_windows (step := 24) (j := 1511) batch8226Part017_window41_piece3022 batch8226Part017_window41_piece3023))
private theorem batch8226Part017_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 42 = true := Projected.grow batch8226Part017_through40 batch8226Part017_window41
theorem batch8226Part017 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 714 42 = true := batch8226Part017_through41

end Levine.BookPair.IntegerChecks
