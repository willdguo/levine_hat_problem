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


private theorem batch2922Part005_initial : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 0 = true := rfl
private theorem batch2922Part005_window0_piece840 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 840=true := by kernel_check_true
private theorem batch2922Part005_window0_piece841 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 841=true := by kernel_check_true
private theorem batch2922Part005_window0_piece842 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 842=true := by kernel_check_true
private theorem batch2922Part005_window0_piece843 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 843=true := by kernel_check_true
private theorem batch2922Part005_window0 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 = true :=
  (join_windows (step := 48) (j := 210) (join_windows (step := 24) (j := 420) batch2922Part005_window0_piece840 batch2922Part005_window0_piece841) (join_windows (step := 24) (j := 421) batch2922Part005_window0_piece842 batch2922Part005_window0_piece843))
private theorem batch2922Part005_through0 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 1 = true := Projected.grow batch2922Part005_initial batch2922Part005_window0
private theorem batch2922Part005_window1_piece844 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 844=true := by kernel_check_true
private theorem batch2922Part005_window1_piece845 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 845=true := by kernel_check_true
private theorem batch2922Part005_window1_piece846 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 846=true := by kernel_check_true
private theorem batch2922Part005_window1_piece847 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 847=true := by kernel_check_true
private theorem batch2922Part005_window1 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 211 = true :=
  (join_windows (step := 48) (j := 211) (join_windows (step := 24) (j := 422) batch2922Part005_window1_piece844 batch2922Part005_window1_piece845) (join_windows (step := 24) (j := 423) batch2922Part005_window1_piece846 batch2922Part005_window1_piece847))
private theorem batch2922Part005_through1 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 2 = true := Projected.grow batch2922Part005_through0 batch2922Part005_window1
private theorem batch2922Part005_window2_piece848 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 848=true := by kernel_check_true
private theorem batch2922Part005_window2_piece849 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 849=true := by kernel_check_true
private theorem batch2922Part005_window2_piece850 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 850=true := by kernel_check_true
private theorem batch2922Part005_window2_piece851 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 851=true := by kernel_check_true
private theorem batch2922Part005_window2 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 212 = true :=
  (join_windows (step := 48) (j := 212) (join_windows (step := 24) (j := 424) batch2922Part005_window2_piece848 batch2922Part005_window2_piece849) (join_windows (step := 24) (j := 425) batch2922Part005_window2_piece850 batch2922Part005_window2_piece851))
private theorem batch2922Part005_through2 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 3 = true := Projected.grow batch2922Part005_through1 batch2922Part005_window2
private theorem batch2922Part005_window3_piece852 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 852=true := by kernel_check_true
private theorem batch2922Part005_window3_piece853 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 853=true := by kernel_check_true
private theorem batch2922Part005_window3_piece854 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 854=true := by kernel_check_true
private theorem batch2922Part005_window3_piece855 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 855=true := by kernel_check_true
private theorem batch2922Part005_window3 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 213 = true :=
  (join_windows (step := 48) (j := 213) (join_windows (step := 24) (j := 426) batch2922Part005_window3_piece852 batch2922Part005_window3_piece853) (join_windows (step := 24) (j := 427) batch2922Part005_window3_piece854 batch2922Part005_window3_piece855))
private theorem batch2922Part005_through3 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 4 = true := Projected.grow batch2922Part005_through2 batch2922Part005_window3
private theorem batch2922Part005_window4_piece856 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 856=true := by kernel_check_true
private theorem batch2922Part005_window4_piece857 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 857=true := by kernel_check_true
private theorem batch2922Part005_window4_piece858 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 858=true := by kernel_check_true
private theorem batch2922Part005_window4_piece859 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 859=true := by kernel_check_true
private theorem batch2922Part005_window4 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 214 = true :=
  (join_windows (step := 48) (j := 214) (join_windows (step := 24) (j := 428) batch2922Part005_window4_piece856 batch2922Part005_window4_piece857) (join_windows (step := 24) (j := 429) batch2922Part005_window4_piece858 batch2922Part005_window4_piece859))
private theorem batch2922Part005_through4 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 5 = true := Projected.grow batch2922Part005_through3 batch2922Part005_window4
private theorem batch2922Part005_window5_piece860 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 860=true := by kernel_check_true
private theorem batch2922Part005_window5_piece861 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 861=true := by kernel_check_true
private theorem batch2922Part005_window5_piece862 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 862=true := by kernel_check_true
private theorem batch2922Part005_window5_piece863 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 863=true := by kernel_check_true
private theorem batch2922Part005_window5 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 215 = true :=
  (join_windows (step := 48) (j := 215) (join_windows (step := 24) (j := 430) batch2922Part005_window5_piece860 batch2922Part005_window5_piece861) (join_windows (step := 24) (j := 431) batch2922Part005_window5_piece862 batch2922Part005_window5_piece863))
private theorem batch2922Part005_through5 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 6 = true := Projected.grow batch2922Part005_through4 batch2922Part005_window5
private theorem batch2922Part005_window6_piece864 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 864=true := by kernel_check_true
private theorem batch2922Part005_window6_piece865 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 865=true := by kernel_check_true
private theorem batch2922Part005_window6_piece866 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 866=true := by kernel_check_true
private theorem batch2922Part005_window6_piece867 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 867=true := by kernel_check_true
private theorem batch2922Part005_window6 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 216 = true :=
  (join_windows (step := 48) (j := 216) (join_windows (step := 24) (j := 432) batch2922Part005_window6_piece864 batch2922Part005_window6_piece865) (join_windows (step := 24) (j := 433) batch2922Part005_window6_piece866 batch2922Part005_window6_piece867))
private theorem batch2922Part005_through6 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 7 = true := Projected.grow batch2922Part005_through5 batch2922Part005_window6
private theorem batch2922Part005_window7_piece868 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 868=true := by kernel_check_true
private theorem batch2922Part005_window7_piece869 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 869=true := by kernel_check_true
private theorem batch2922Part005_window7_piece870 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 870=true := by kernel_check_true
private theorem batch2922Part005_window7_piece871 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 871=true := by kernel_check_true
private theorem batch2922Part005_window7 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 217 = true :=
  (join_windows (step := 48) (j := 217) (join_windows (step := 24) (j := 434) batch2922Part005_window7_piece868 batch2922Part005_window7_piece869) (join_windows (step := 24) (j := 435) batch2922Part005_window7_piece870 batch2922Part005_window7_piece871))
private theorem batch2922Part005_through7 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 8 = true := Projected.grow batch2922Part005_through6 batch2922Part005_window7
private theorem batch2922Part005_window8_piece872 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 872=true := by kernel_check_true
private theorem batch2922Part005_window8_piece873 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 873=true := by kernel_check_true
private theorem batch2922Part005_window8_piece874 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 874=true := by kernel_check_true
private theorem batch2922Part005_window8_piece875 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 875=true := by kernel_check_true
private theorem batch2922Part005_window8 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 218 = true :=
  (join_windows (step := 48) (j := 218) (join_windows (step := 24) (j := 436) batch2922Part005_window8_piece872 batch2922Part005_window8_piece873) (join_windows (step := 24) (j := 437) batch2922Part005_window8_piece874 batch2922Part005_window8_piece875))
private theorem batch2922Part005_through8 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 9 = true := Projected.grow batch2922Part005_through7 batch2922Part005_window8
private theorem batch2922Part005_window9_piece876 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 876=true := by kernel_check_true
private theorem batch2922Part005_window9_piece877 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 877=true := by kernel_check_true
private theorem batch2922Part005_window9_piece878 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 878=true := by kernel_check_true
private theorem batch2922Part005_window9_piece879 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 879=true := by kernel_check_true
private theorem batch2922Part005_window9 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 219 = true :=
  (join_windows (step := 48) (j := 219) (join_windows (step := 24) (j := 438) batch2922Part005_window9_piece876 batch2922Part005_window9_piece877) (join_windows (step := 24) (j := 439) batch2922Part005_window9_piece878 batch2922Part005_window9_piece879))
private theorem batch2922Part005_through9 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 10 = true := Projected.grow batch2922Part005_through8 batch2922Part005_window9
private theorem batch2922Part005_window10_piece880 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 880=true := by kernel_check_true
private theorem batch2922Part005_window10_piece881 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 881=true := by kernel_check_true
private theorem batch2922Part005_window10_piece882 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 882=true := by kernel_check_true
private theorem batch2922Part005_window10_piece883 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 883=true := by kernel_check_true
private theorem batch2922Part005_window10 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 220 = true :=
  (join_windows (step := 48) (j := 220) (join_windows (step := 24) (j := 440) batch2922Part005_window10_piece880 batch2922Part005_window10_piece881) (join_windows (step := 24) (j := 441) batch2922Part005_window10_piece882 batch2922Part005_window10_piece883))
private theorem batch2922Part005_through10 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 11 = true := Projected.grow batch2922Part005_through9 batch2922Part005_window10
private theorem batch2922Part005_window11_piece884 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 884=true := by kernel_check_true
private theorem batch2922Part005_window11_piece885 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 885=true := by kernel_check_true
private theorem batch2922Part005_window11_piece886 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 886=true := by kernel_check_true
private theorem batch2922Part005_window11_piece887 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 887=true := by kernel_check_true
private theorem batch2922Part005_window11 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 221 = true :=
  (join_windows (step := 48) (j := 221) (join_windows (step := 24) (j := 442) batch2922Part005_window11_piece884 batch2922Part005_window11_piece885) (join_windows (step := 24) (j := 443) batch2922Part005_window11_piece886 batch2922Part005_window11_piece887))
private theorem batch2922Part005_through11 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 12 = true := Projected.grow batch2922Part005_through10 batch2922Part005_window11
private theorem batch2922Part005_window12_piece888 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 888=true := by kernel_check_true
private theorem batch2922Part005_window12_piece889 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 889=true := by kernel_check_true
private theorem batch2922Part005_window12_piece890 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 890=true := by kernel_check_true
private theorem batch2922Part005_window12_piece891 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 891=true := by kernel_check_true
private theorem batch2922Part005_window12 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 222 = true :=
  (join_windows (step := 48) (j := 222) (join_windows (step := 24) (j := 444) batch2922Part005_window12_piece888 batch2922Part005_window12_piece889) (join_windows (step := 24) (j := 445) batch2922Part005_window12_piece890 batch2922Part005_window12_piece891))
private theorem batch2922Part005_through12 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 13 = true := Projected.grow batch2922Part005_through11 batch2922Part005_window12
private theorem batch2922Part005_window13_piece892 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 892=true := by kernel_check_true
private theorem batch2922Part005_window13_piece893 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 893=true := by kernel_check_true
private theorem batch2922Part005_window13_piece894 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 894=true := by kernel_check_true
private theorem batch2922Part005_window13_piece895 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 895=true := by kernel_check_true
private theorem batch2922Part005_window13 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 223 = true :=
  (join_windows (step := 48) (j := 223) (join_windows (step := 24) (j := 446) batch2922Part005_window13_piece892 batch2922Part005_window13_piece893) (join_windows (step := 24) (j := 447) batch2922Part005_window13_piece894 batch2922Part005_window13_piece895))
private theorem batch2922Part005_through13 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 14 = true := Projected.grow batch2922Part005_through12 batch2922Part005_window13
private theorem batch2922Part005_window14_piece896 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 896=true := by kernel_check_true
private theorem batch2922Part005_window14_piece897 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 897=true := by kernel_check_true
private theorem batch2922Part005_window14_piece898 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 898=true := by kernel_check_true
private theorem batch2922Part005_window14_piece899 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 899=true := by kernel_check_true
private theorem batch2922Part005_window14 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 224 = true :=
  (join_windows (step := 48) (j := 224) (join_windows (step := 24) (j := 448) batch2922Part005_window14_piece896 batch2922Part005_window14_piece897) (join_windows (step := 24) (j := 449) batch2922Part005_window14_piece898 batch2922Part005_window14_piece899))
private theorem batch2922Part005_through14 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 15 = true := Projected.grow batch2922Part005_through13 batch2922Part005_window14
private theorem batch2922Part005_window15_piece900 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 900=true := by kernel_check_true
private theorem batch2922Part005_window15_piece901 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 901=true := by kernel_check_true
private theorem batch2922Part005_window15_piece902 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 902=true := by kernel_check_true
private theorem batch2922Part005_window15_piece903 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 903=true := by kernel_check_true
private theorem batch2922Part005_window15 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 225 = true :=
  (join_windows (step := 48) (j := 225) (join_windows (step := 24) (j := 450) batch2922Part005_window15_piece900 batch2922Part005_window15_piece901) (join_windows (step := 24) (j := 451) batch2922Part005_window15_piece902 batch2922Part005_window15_piece903))
private theorem batch2922Part005_through15 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 16 = true := Projected.grow batch2922Part005_through14 batch2922Part005_window15
private theorem batch2922Part005_window16_piece904 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 904=true := by kernel_check_true
private theorem batch2922Part005_window16_piece905 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 905=true := by kernel_check_true
private theorem batch2922Part005_window16_piece906 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 906=true := by kernel_check_true
private theorem batch2922Part005_window16_piece907 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 907=true := by kernel_check_true
private theorem batch2922Part005_window16 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 226 = true :=
  (join_windows (step := 48) (j := 226) (join_windows (step := 24) (j := 452) batch2922Part005_window16_piece904 batch2922Part005_window16_piece905) (join_windows (step := 24) (j := 453) batch2922Part005_window16_piece906 batch2922Part005_window16_piece907))
private theorem batch2922Part005_through16 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 17 = true := Projected.grow batch2922Part005_through15 batch2922Part005_window16
private theorem batch2922Part005_window17_piece908 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 908=true := by kernel_check_true
private theorem batch2922Part005_window17_piece909 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 909=true := by kernel_check_true
private theorem batch2922Part005_window17_piece910 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 910=true := by kernel_check_true
private theorem batch2922Part005_window17_piece911 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 911=true := by kernel_check_true
private theorem batch2922Part005_window17 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 227 = true :=
  (join_windows (step := 48) (j := 227) (join_windows (step := 24) (j := 454) batch2922Part005_window17_piece908 batch2922Part005_window17_piece909) (join_windows (step := 24) (j := 455) batch2922Part005_window17_piece910 batch2922Part005_window17_piece911))
private theorem batch2922Part005_through17 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 18 = true := Projected.grow batch2922Part005_through16 batch2922Part005_window17
private theorem batch2922Part005_window18_piece912 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 912=true := by kernel_check_true
private theorem batch2922Part005_window18_piece913 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 913=true := by kernel_check_true
private theorem batch2922Part005_window18_piece914 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 914=true := by kernel_check_true
private theorem batch2922Part005_window18_piece915 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 915=true := by kernel_check_true
private theorem batch2922Part005_window18 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 228 = true :=
  (join_windows (step := 48) (j := 228) (join_windows (step := 24) (j := 456) batch2922Part005_window18_piece912 batch2922Part005_window18_piece913) (join_windows (step := 24) (j := 457) batch2922Part005_window18_piece914 batch2922Part005_window18_piece915))
private theorem batch2922Part005_through18 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 19 = true := Projected.grow batch2922Part005_through17 batch2922Part005_window18
private theorem batch2922Part005_window19_piece916 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 916=true := by kernel_check_true
private theorem batch2922Part005_window19_piece917 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 917=true := by kernel_check_true
private theorem batch2922Part005_window19_piece918 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 918=true := by kernel_check_true
private theorem batch2922Part005_window19_piece919 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 919=true := by kernel_check_true
private theorem batch2922Part005_window19 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 229 = true :=
  (join_windows (step := 48) (j := 229) (join_windows (step := 24) (j := 458) batch2922Part005_window19_piece916 batch2922Part005_window19_piece917) (join_windows (step := 24) (j := 459) batch2922Part005_window19_piece918 batch2922Part005_window19_piece919))
private theorem batch2922Part005_through19 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 20 = true := Projected.grow batch2922Part005_through18 batch2922Part005_window19
private theorem batch2922Part005_window20_piece920 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 920=true := by kernel_check_true
private theorem batch2922Part005_window20_piece921 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 921=true := by kernel_check_true
private theorem batch2922Part005_window20_piece922 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 922=true := by kernel_check_true
private theorem batch2922Part005_window20_piece923 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 923=true := by kernel_check_true
private theorem batch2922Part005_window20 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 230 = true :=
  (join_windows (step := 48) (j := 230) (join_windows (step := 24) (j := 460) batch2922Part005_window20_piece920 batch2922Part005_window20_piece921) (join_windows (step := 24) (j := 461) batch2922Part005_window20_piece922 batch2922Part005_window20_piece923))
private theorem batch2922Part005_through20 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 21 = true := Projected.grow batch2922Part005_through19 batch2922Part005_window20
private theorem batch2922Part005_window21_piece924 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 924=true := by kernel_check_true
private theorem batch2922Part005_window21_piece925 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 925=true := by kernel_check_true
private theorem batch2922Part005_window21_piece926 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 926=true := by kernel_check_true
private theorem batch2922Part005_window21_piece927 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 927=true := by kernel_check_true
private theorem batch2922Part005_window21 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 231 = true :=
  (join_windows (step := 48) (j := 231) (join_windows (step := 24) (j := 462) batch2922Part005_window21_piece924 batch2922Part005_window21_piece925) (join_windows (step := 24) (j := 463) batch2922Part005_window21_piece926 batch2922Part005_window21_piece927))
private theorem batch2922Part005_through21 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 22 = true := Projected.grow batch2922Part005_through20 batch2922Part005_window21
private theorem batch2922Part005_window22_piece928 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 928=true := by kernel_check_true
private theorem batch2922Part005_window22_piece929 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 929=true := by kernel_check_true
private theorem batch2922Part005_window22_piece930 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 930=true := by kernel_check_true
private theorem batch2922Part005_window22_piece931 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 931=true := by kernel_check_true
private theorem batch2922Part005_window22 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 232 = true :=
  (join_windows (step := 48) (j := 232) (join_windows (step := 24) (j := 464) batch2922Part005_window22_piece928 batch2922Part005_window22_piece929) (join_windows (step := 24) (j := 465) batch2922Part005_window22_piece930 batch2922Part005_window22_piece931))
private theorem batch2922Part005_through22 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 23 = true := Projected.grow batch2922Part005_through21 batch2922Part005_window22
private theorem batch2922Part005_window23_piece932 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 932=true := by kernel_check_true
private theorem batch2922Part005_window23_piece933 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 933=true := by kernel_check_true
private theorem batch2922Part005_window23_piece934 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 934=true := by kernel_check_true
private theorem batch2922Part005_window23_piece935 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 935=true := by kernel_check_true
private theorem batch2922Part005_window23 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 233 = true :=
  (join_windows (step := 48) (j := 233) (join_windows (step := 24) (j := 466) batch2922Part005_window23_piece932 batch2922Part005_window23_piece933) (join_windows (step := 24) (j := 467) batch2922Part005_window23_piece934 batch2922Part005_window23_piece935))
private theorem batch2922Part005_through23 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 24 = true := Projected.grow batch2922Part005_through22 batch2922Part005_window23
private theorem batch2922Part005_window24_piece936 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 936=true := by kernel_check_true
private theorem batch2922Part005_window24_piece937 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 937=true := by kernel_check_true
private theorem batch2922Part005_window24_piece938 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 938=true := by kernel_check_true
private theorem batch2922Part005_window24_piece939 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 939=true := by kernel_check_true
private theorem batch2922Part005_window24 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 234 = true :=
  (join_windows (step := 48) (j := 234) (join_windows (step := 24) (j := 468) batch2922Part005_window24_piece936 batch2922Part005_window24_piece937) (join_windows (step := 24) (j := 469) batch2922Part005_window24_piece938 batch2922Part005_window24_piece939))
private theorem batch2922Part005_through24 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 25 = true := Projected.grow batch2922Part005_through23 batch2922Part005_window24
private theorem batch2922Part005_window25_piece940 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 940=true := by kernel_check_true
private theorem batch2922Part005_window25_piece941 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 941=true := by kernel_check_true
private theorem batch2922Part005_window25_piece942 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 942=true := by kernel_check_true
private theorem batch2922Part005_window25_piece943 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 943=true := by kernel_check_true
private theorem batch2922Part005_window25 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 235 = true :=
  (join_windows (step := 48) (j := 235) (join_windows (step := 24) (j := 470) batch2922Part005_window25_piece940 batch2922Part005_window25_piece941) (join_windows (step := 24) (j := 471) batch2922Part005_window25_piece942 batch2922Part005_window25_piece943))
private theorem batch2922Part005_through25 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 26 = true := Projected.grow batch2922Part005_through24 batch2922Part005_window25
private theorem batch2922Part005_window26_piece944 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 944=true := by kernel_check_true
private theorem batch2922Part005_window26_piece945 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 945=true := by kernel_check_true
private theorem batch2922Part005_window26_piece946 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 946=true := by kernel_check_true
private theorem batch2922Part005_window26_piece947 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 947=true := by kernel_check_true
private theorem batch2922Part005_window26 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 236 = true :=
  (join_windows (step := 48) (j := 236) (join_windows (step := 24) (j := 472) batch2922Part005_window26_piece944 batch2922Part005_window26_piece945) (join_windows (step := 24) (j := 473) batch2922Part005_window26_piece946 batch2922Part005_window26_piece947))
private theorem batch2922Part005_through26 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 27 = true := Projected.grow batch2922Part005_through25 batch2922Part005_window26
private theorem batch2922Part005_window27_piece948 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 948=true := by kernel_check_true
private theorem batch2922Part005_window27_piece949 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 949=true := by kernel_check_true
private theorem batch2922Part005_window27_piece950 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 950=true := by kernel_check_true
private theorem batch2922Part005_window27_piece951 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 951=true := by kernel_check_true
private theorem batch2922Part005_window27 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 237 = true :=
  (join_windows (step := 48) (j := 237) (join_windows (step := 24) (j := 474) batch2922Part005_window27_piece948 batch2922Part005_window27_piece949) (join_windows (step := 24) (j := 475) batch2922Part005_window27_piece950 batch2922Part005_window27_piece951))
private theorem batch2922Part005_through27 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 28 = true := Projected.grow batch2922Part005_through26 batch2922Part005_window27
private theorem batch2922Part005_window28_piece952 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 952=true := by kernel_check_true
private theorem batch2922Part005_window28_piece953 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 953=true := by kernel_check_true
private theorem batch2922Part005_window28_piece954 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 954=true := by kernel_check_true
private theorem batch2922Part005_window28_piece955 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 955=true := by kernel_check_true
private theorem batch2922Part005_window28 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 238 = true :=
  (join_windows (step := 48) (j := 238) (join_windows (step := 24) (j := 476) batch2922Part005_window28_piece952 batch2922Part005_window28_piece953) (join_windows (step := 24) (j := 477) batch2922Part005_window28_piece954 batch2922Part005_window28_piece955))
private theorem batch2922Part005_through28 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 29 = true := Projected.grow batch2922Part005_through27 batch2922Part005_window28
private theorem batch2922Part005_window29_piece956 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 956=true := by kernel_check_true
private theorem batch2922Part005_window29_piece957 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 957=true := by kernel_check_true
private theorem batch2922Part005_window29_piece958 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 958=true := by kernel_check_true
private theorem batch2922Part005_window29_piece959 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 959=true := by kernel_check_true
private theorem batch2922Part005_window29 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 239 = true :=
  (join_windows (step := 48) (j := 239) (join_windows (step := 24) (j := 478) batch2922Part005_window29_piece956 batch2922Part005_window29_piece957) (join_windows (step := 24) (j := 479) batch2922Part005_window29_piece958 batch2922Part005_window29_piece959))
private theorem batch2922Part005_through29 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 30 = true := Projected.grow batch2922Part005_through28 batch2922Part005_window29
private theorem batch2922Part005_window30_piece960 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 960=true := by kernel_check_true
private theorem batch2922Part005_window30_piece961 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 961=true := by kernel_check_true
private theorem batch2922Part005_window30_piece962 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 962=true := by kernel_check_true
private theorem batch2922Part005_window30_piece963 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 963=true := by kernel_check_true
private theorem batch2922Part005_window30 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 240 = true :=
  (join_windows (step := 48) (j := 240) (join_windows (step := 24) (j := 480) batch2922Part005_window30_piece960 batch2922Part005_window30_piece961) (join_windows (step := 24) (j := 481) batch2922Part005_window30_piece962 batch2922Part005_window30_piece963))
private theorem batch2922Part005_through30 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 31 = true := Projected.grow batch2922Part005_through29 batch2922Part005_window30
private theorem batch2922Part005_window31_piece964 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 964=true := by kernel_check_true
private theorem batch2922Part005_window31_piece965 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 965=true := by kernel_check_true
private theorem batch2922Part005_window31_piece966 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 966=true := by kernel_check_true
private theorem batch2922Part005_window31_piece967 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 967=true := by kernel_check_true
private theorem batch2922Part005_window31 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 241 = true :=
  (join_windows (step := 48) (j := 241) (join_windows (step := 24) (j := 482) batch2922Part005_window31_piece964 batch2922Part005_window31_piece965) (join_windows (step := 24) (j := 483) batch2922Part005_window31_piece966 batch2922Part005_window31_piece967))
private theorem batch2922Part005_through31 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 32 = true := Projected.grow batch2922Part005_through30 batch2922Part005_window31
private theorem batch2922Part005_window32_piece968 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 968=true := by kernel_check_true
private theorem batch2922Part005_window32_piece969 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 969=true := by kernel_check_true
private theorem batch2922Part005_window32_piece970 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 970=true := by kernel_check_true
private theorem batch2922Part005_window32_piece971 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 971=true := by kernel_check_true
private theorem batch2922Part005_window32 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 242 = true :=
  (join_windows (step := 48) (j := 242) (join_windows (step := 24) (j := 484) batch2922Part005_window32_piece968 batch2922Part005_window32_piece969) (join_windows (step := 24) (j := 485) batch2922Part005_window32_piece970 batch2922Part005_window32_piece971))
private theorem batch2922Part005_through32 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 33 = true := Projected.grow batch2922Part005_through31 batch2922Part005_window32
private theorem batch2922Part005_window33_piece972 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 972=true := by kernel_check_true
private theorem batch2922Part005_window33_piece973 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 973=true := by kernel_check_true
private theorem batch2922Part005_window33_piece974 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 974=true := by kernel_check_true
private theorem batch2922Part005_window33_piece975 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 975=true := by kernel_check_true
private theorem batch2922Part005_window33 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 243 = true :=
  (join_windows (step := 48) (j := 243) (join_windows (step := 24) (j := 486) batch2922Part005_window33_piece972 batch2922Part005_window33_piece973) (join_windows (step := 24) (j := 487) batch2922Part005_window33_piece974 batch2922Part005_window33_piece975))
private theorem batch2922Part005_through33 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 34 = true := Projected.grow batch2922Part005_through32 batch2922Part005_window33
private theorem batch2922Part005_window34_piece976 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 976=true := by kernel_check_true
private theorem batch2922Part005_window34_piece977 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 977=true := by kernel_check_true
private theorem batch2922Part005_window34_piece978 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 978=true := by kernel_check_true
private theorem batch2922Part005_window34_piece979 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 979=true := by kernel_check_true
private theorem batch2922Part005_window34 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 244 = true :=
  (join_windows (step := 48) (j := 244) (join_windows (step := 24) (j := 488) batch2922Part005_window34_piece976 batch2922Part005_window34_piece977) (join_windows (step := 24) (j := 489) batch2922Part005_window34_piece978 batch2922Part005_window34_piece979))
private theorem batch2922Part005_through34 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 35 = true := Projected.grow batch2922Part005_through33 batch2922Part005_window34
private theorem batch2922Part005_window35_piece980 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 980=true := by kernel_check_true
private theorem batch2922Part005_window35_piece981 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 981=true := by kernel_check_true
private theorem batch2922Part005_window35_piece982 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 982=true := by kernel_check_true
private theorem batch2922Part005_window35_piece983 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 983=true := by kernel_check_true
private theorem batch2922Part005_window35 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 245 = true :=
  (join_windows (step := 48) (j := 245) (join_windows (step := 24) (j := 490) batch2922Part005_window35_piece980 batch2922Part005_window35_piece981) (join_windows (step := 24) (j := 491) batch2922Part005_window35_piece982 batch2922Part005_window35_piece983))
private theorem batch2922Part005_through35 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 36 = true := Projected.grow batch2922Part005_through34 batch2922Part005_window35
private theorem batch2922Part005_window36_piece984 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 984=true := by kernel_check_true
private theorem batch2922Part005_window36_piece985 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 985=true := by kernel_check_true
private theorem batch2922Part005_window36_piece986 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 986=true := by kernel_check_true
private theorem batch2922Part005_window36_piece987 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 987=true := by kernel_check_true
private theorem batch2922Part005_window36 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 246 = true :=
  (join_windows (step := 48) (j := 246) (join_windows (step := 24) (j := 492) batch2922Part005_window36_piece984 batch2922Part005_window36_piece985) (join_windows (step := 24) (j := 493) batch2922Part005_window36_piece986 batch2922Part005_window36_piece987))
private theorem batch2922Part005_through36 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 37 = true := Projected.grow batch2922Part005_through35 batch2922Part005_window36
private theorem batch2922Part005_window37_piece988 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 988=true := by kernel_check_true
private theorem batch2922Part005_window37_piece989 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 989=true := by kernel_check_true
private theorem batch2922Part005_window37_piece990 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 990=true := by kernel_check_true
private theorem batch2922Part005_window37_piece991 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 991=true := by kernel_check_true
private theorem batch2922Part005_window37 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 247 = true :=
  (join_windows (step := 48) (j := 247) (join_windows (step := 24) (j := 494) batch2922Part005_window37_piece988 batch2922Part005_window37_piece989) (join_windows (step := 24) (j := 495) batch2922Part005_window37_piece990 batch2922Part005_window37_piece991))
private theorem batch2922Part005_through37 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 38 = true := Projected.grow batch2922Part005_through36 batch2922Part005_window37
private theorem batch2922Part005_window38_piece992 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 992=true := by kernel_check_true
private theorem batch2922Part005_window38_piece993 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 993=true := by kernel_check_true
private theorem batch2922Part005_window38_piece994 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 994=true := by kernel_check_true
private theorem batch2922Part005_window38_piece995 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 995=true := by kernel_check_true
private theorem batch2922Part005_window38 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 248 = true :=
  (join_windows (step := 48) (j := 248) (join_windows (step := 24) (j := 496) batch2922Part005_window38_piece992 batch2922Part005_window38_piece993) (join_windows (step := 24) (j := 497) batch2922Part005_window38_piece994 batch2922Part005_window38_piece995))
private theorem batch2922Part005_through38 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 39 = true := Projected.grow batch2922Part005_through37 batch2922Part005_window38
private theorem batch2922Part005_window39_piece996 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 996=true := by kernel_check_true
private theorem batch2922Part005_window39_piece997 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 997=true := by kernel_check_true
private theorem batch2922Part005_window39_piece998 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 998=true := by kernel_check_true
private theorem batch2922Part005_window39_piece999 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 999=true := by kernel_check_true
private theorem batch2922Part005_window39 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 249 = true :=
  (join_windows (step := 48) (j := 249) (join_windows (step := 24) (j := 498) batch2922Part005_window39_piece996 batch2922Part005_window39_piece997) (join_windows (step := 24) (j := 499) batch2922Part005_window39_piece998 batch2922Part005_window39_piece999))
private theorem batch2922Part005_through39 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 40 = true := Projected.grow batch2922Part005_through38 batch2922Part005_window39
private theorem batch2922Part005_window40_piece1000 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1000=true := by kernel_check_true
private theorem batch2922Part005_window40_piece1001 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1001=true := by kernel_check_true
private theorem batch2922Part005_window40_piece1002 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1002=true := by kernel_check_true
private theorem batch2922Part005_window40_piece1003 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1003=true := by kernel_check_true
private theorem batch2922Part005_window40 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 250 = true :=
  (join_windows (step := 48) (j := 250) (join_windows (step := 24) (j := 500) batch2922Part005_window40_piece1000 batch2922Part005_window40_piece1001) (join_windows (step := 24) (j := 501) batch2922Part005_window40_piece1002 batch2922Part005_window40_piece1003))
private theorem batch2922Part005_through40 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 41 = true := Projected.grow batch2922Part005_through39 batch2922Part005_window40
private theorem batch2922Part005_window41_piece1004 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1004=true := by kernel_check_true
private theorem batch2922Part005_window41_piece1005 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1005=true := by kernel_check_true
private theorem batch2922Part005_window41_piece1006 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1006=true := by kernel_check_true
private theorem batch2922Part005_window41_piece1007 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1007=true := by kernel_check_true
private theorem batch2922Part005_window41 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 251 = true :=
  (join_windows (step := 48) (j := 251) (join_windows (step := 24) (j := 502) batch2922Part005_window41_piece1004 batch2922Part005_window41_piece1005) (join_windows (step := 24) (j := 503) batch2922Part005_window41_piece1006 batch2922Part005_window41_piece1007))
private theorem batch2922Part005_through41 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 42 = true := Projected.grow batch2922Part005_through40 batch2922Part005_window41
theorem batch2922Part005 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 210 42 = true := batch2922Part005_through41

end Levine.BookPair.IntegerChecks
