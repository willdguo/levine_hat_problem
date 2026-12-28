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


private theorem batch8226Part023_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 0 = true := rfl
private theorem batch8226Part023_window0_piece3864 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3864=true := by kernel_check_true
private theorem batch8226Part023_window0_piece3865 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3865=true := by kernel_check_true
private theorem batch8226Part023_window0_piece3866 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3866=true := by kernel_check_true
private theorem batch8226Part023_window0_piece3867 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3867=true := by kernel_check_true
private theorem batch8226Part023_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 = true :=
  (join_windows (step := 48) (j := 966) (join_windows (step := 24) (j := 1932) batch8226Part023_window0_piece3864 batch8226Part023_window0_piece3865) (join_windows (step := 24) (j := 1933) batch8226Part023_window0_piece3866 batch8226Part023_window0_piece3867))
private theorem batch8226Part023_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 1 = true := Projected.grow batch8226Part023_initial batch8226Part023_window0
private theorem batch8226Part023_window1_piece3868 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3868=true := by kernel_check_true
private theorem batch8226Part023_window1_piece3869 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3869=true := by kernel_check_true
private theorem batch8226Part023_window1_piece3870 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3870=true := by kernel_check_true
private theorem batch8226Part023_window1_piece3871 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3871=true := by kernel_check_true
private theorem batch8226Part023_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 967 = true :=
  (join_windows (step := 48) (j := 967) (join_windows (step := 24) (j := 1934) batch8226Part023_window1_piece3868 batch8226Part023_window1_piece3869) (join_windows (step := 24) (j := 1935) batch8226Part023_window1_piece3870 batch8226Part023_window1_piece3871))
private theorem batch8226Part023_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 2 = true := Projected.grow batch8226Part023_through0 batch8226Part023_window1
private theorem batch8226Part023_window2_piece3872 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3872=true := by kernel_check_true
private theorem batch8226Part023_window2_piece3873 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3873=true := by kernel_check_true
private theorem batch8226Part023_window2_piece3874 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3874=true := by kernel_check_true
private theorem batch8226Part023_window2_piece3875 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3875=true := by kernel_check_true
private theorem batch8226Part023_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 968 = true :=
  (join_windows (step := 48) (j := 968) (join_windows (step := 24) (j := 1936) batch8226Part023_window2_piece3872 batch8226Part023_window2_piece3873) (join_windows (step := 24) (j := 1937) batch8226Part023_window2_piece3874 batch8226Part023_window2_piece3875))
private theorem batch8226Part023_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 3 = true := Projected.grow batch8226Part023_through1 batch8226Part023_window2
private theorem batch8226Part023_window3_piece3876 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3876=true := by kernel_check_true
private theorem batch8226Part023_window3_piece3877 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3877=true := by kernel_check_true
private theorem batch8226Part023_window3_piece3878 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3878=true := by kernel_check_true
private theorem batch8226Part023_window3_piece3879 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3879=true := by kernel_check_true
private theorem batch8226Part023_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 969 = true :=
  (join_windows (step := 48) (j := 969) (join_windows (step := 24) (j := 1938) batch8226Part023_window3_piece3876 batch8226Part023_window3_piece3877) (join_windows (step := 24) (j := 1939) batch8226Part023_window3_piece3878 batch8226Part023_window3_piece3879))
private theorem batch8226Part023_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 4 = true := Projected.grow batch8226Part023_through2 batch8226Part023_window3
private theorem batch8226Part023_window4_piece3880 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3880=true := by kernel_check_true
private theorem batch8226Part023_window4_piece3881 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3881=true := by kernel_check_true
private theorem batch8226Part023_window4_piece3882 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3882=true := by kernel_check_true
private theorem batch8226Part023_window4_piece3883 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3883=true := by kernel_check_true
private theorem batch8226Part023_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 970 = true :=
  (join_windows (step := 48) (j := 970) (join_windows (step := 24) (j := 1940) batch8226Part023_window4_piece3880 batch8226Part023_window4_piece3881) (join_windows (step := 24) (j := 1941) batch8226Part023_window4_piece3882 batch8226Part023_window4_piece3883))
private theorem batch8226Part023_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 5 = true := Projected.grow batch8226Part023_through3 batch8226Part023_window4
private theorem batch8226Part023_window5_piece3884 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3884=true := by kernel_check_true
private theorem batch8226Part023_window5_piece3885 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3885=true := by kernel_check_true
private theorem batch8226Part023_window5_piece3886 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3886=true := by kernel_check_true
private theorem batch8226Part023_window5_piece3887 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3887=true := by kernel_check_true
private theorem batch8226Part023_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 971 = true :=
  (join_windows (step := 48) (j := 971) (join_windows (step := 24) (j := 1942) batch8226Part023_window5_piece3884 batch8226Part023_window5_piece3885) (join_windows (step := 24) (j := 1943) batch8226Part023_window5_piece3886 batch8226Part023_window5_piece3887))
private theorem batch8226Part023_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 6 = true := Projected.grow batch8226Part023_through4 batch8226Part023_window5
private theorem batch8226Part023_window6_piece3888 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3888=true := by kernel_check_true
private theorem batch8226Part023_window6_piece3889 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3889=true := by kernel_check_true
private theorem batch8226Part023_window6_piece3890 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3890=true := by kernel_check_true
private theorem batch8226Part023_window6_piece3891 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3891=true := by kernel_check_true
private theorem batch8226Part023_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 972 = true :=
  (join_windows (step := 48) (j := 972) (join_windows (step := 24) (j := 1944) batch8226Part023_window6_piece3888 batch8226Part023_window6_piece3889) (join_windows (step := 24) (j := 1945) batch8226Part023_window6_piece3890 batch8226Part023_window6_piece3891))
private theorem batch8226Part023_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 7 = true := Projected.grow batch8226Part023_through5 batch8226Part023_window6
private theorem batch8226Part023_window7_piece3892 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3892=true := by kernel_check_true
private theorem batch8226Part023_window7_piece3893 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3893=true := by kernel_check_true
private theorem batch8226Part023_window7_piece3894 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3894=true := by kernel_check_true
private theorem batch8226Part023_window7_piece3895 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3895=true := by kernel_check_true
private theorem batch8226Part023_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 973 = true :=
  (join_windows (step := 48) (j := 973) (join_windows (step := 24) (j := 1946) batch8226Part023_window7_piece3892 batch8226Part023_window7_piece3893) (join_windows (step := 24) (j := 1947) batch8226Part023_window7_piece3894 batch8226Part023_window7_piece3895))
private theorem batch8226Part023_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 8 = true := Projected.grow batch8226Part023_through6 batch8226Part023_window7
private theorem batch8226Part023_window8_piece3896 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3896=true := by kernel_check_true
private theorem batch8226Part023_window8_piece3897 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3897=true := by kernel_check_true
private theorem batch8226Part023_window8_piece3898 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3898=true := by kernel_check_true
private theorem batch8226Part023_window8_piece3899 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3899=true := by kernel_check_true
private theorem batch8226Part023_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 974 = true :=
  (join_windows (step := 48) (j := 974) (join_windows (step := 24) (j := 1948) batch8226Part023_window8_piece3896 batch8226Part023_window8_piece3897) (join_windows (step := 24) (j := 1949) batch8226Part023_window8_piece3898 batch8226Part023_window8_piece3899))
private theorem batch8226Part023_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 9 = true := Projected.grow batch8226Part023_through7 batch8226Part023_window8
private theorem batch8226Part023_window9_piece3900 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3900=true := by kernel_check_true
private theorem batch8226Part023_window9_piece3901 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3901=true := by kernel_check_true
private theorem batch8226Part023_window9_piece3902 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3902=true := by kernel_check_true
private theorem batch8226Part023_window9_piece3903 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3903=true := by kernel_check_true
private theorem batch8226Part023_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 975 = true :=
  (join_windows (step := 48) (j := 975) (join_windows (step := 24) (j := 1950) batch8226Part023_window9_piece3900 batch8226Part023_window9_piece3901) (join_windows (step := 24) (j := 1951) batch8226Part023_window9_piece3902 batch8226Part023_window9_piece3903))
private theorem batch8226Part023_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 10 = true := Projected.grow batch8226Part023_through8 batch8226Part023_window9
private theorem batch8226Part023_window10_piece3904 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3904=true := by kernel_check_true
private theorem batch8226Part023_window10_piece3905 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3905=true := by kernel_check_true
private theorem batch8226Part023_window10_piece3906 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3906=true := by kernel_check_true
private theorem batch8226Part023_window10_piece3907 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3907=true := by kernel_check_true
private theorem batch8226Part023_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 976 = true :=
  (join_windows (step := 48) (j := 976) (join_windows (step := 24) (j := 1952) batch8226Part023_window10_piece3904 batch8226Part023_window10_piece3905) (join_windows (step := 24) (j := 1953) batch8226Part023_window10_piece3906 batch8226Part023_window10_piece3907))
private theorem batch8226Part023_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 11 = true := Projected.grow batch8226Part023_through9 batch8226Part023_window10
private theorem batch8226Part023_window11_piece3908 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3908=true := by kernel_check_true
private theorem batch8226Part023_window11_piece3909 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3909=true := by kernel_check_true
private theorem batch8226Part023_window11_piece3910 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3910=true := by kernel_check_true
private theorem batch8226Part023_window11_piece3911 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3911=true := by kernel_check_true
private theorem batch8226Part023_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 977 = true :=
  (join_windows (step := 48) (j := 977) (join_windows (step := 24) (j := 1954) batch8226Part023_window11_piece3908 batch8226Part023_window11_piece3909) (join_windows (step := 24) (j := 1955) batch8226Part023_window11_piece3910 batch8226Part023_window11_piece3911))
private theorem batch8226Part023_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 12 = true := Projected.grow batch8226Part023_through10 batch8226Part023_window11
private theorem batch8226Part023_window12_piece3912 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3912=true := by kernel_check_true
private theorem batch8226Part023_window12_piece3913 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3913=true := by kernel_check_true
private theorem batch8226Part023_window12_piece3914 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3914=true := by kernel_check_true
private theorem batch8226Part023_window12_piece3915 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3915=true := by kernel_check_true
private theorem batch8226Part023_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 978 = true :=
  (join_windows (step := 48) (j := 978) (join_windows (step := 24) (j := 1956) batch8226Part023_window12_piece3912 batch8226Part023_window12_piece3913) (join_windows (step := 24) (j := 1957) batch8226Part023_window12_piece3914 batch8226Part023_window12_piece3915))
private theorem batch8226Part023_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 13 = true := Projected.grow batch8226Part023_through11 batch8226Part023_window12
private theorem batch8226Part023_window13_piece3916 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3916=true := by kernel_check_true
private theorem batch8226Part023_window13_piece3917 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3917=true := by kernel_check_true
private theorem batch8226Part023_window13_piece3918 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3918=true := by kernel_check_true
private theorem batch8226Part023_window13_piece3919 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3919=true := by kernel_check_true
private theorem batch8226Part023_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 979 = true :=
  (join_windows (step := 48) (j := 979) (join_windows (step := 24) (j := 1958) batch8226Part023_window13_piece3916 batch8226Part023_window13_piece3917) (join_windows (step := 24) (j := 1959) batch8226Part023_window13_piece3918 batch8226Part023_window13_piece3919))
private theorem batch8226Part023_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 14 = true := Projected.grow batch8226Part023_through12 batch8226Part023_window13
private theorem batch8226Part023_window14_piece3920 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3920=true := by kernel_check_true
private theorem batch8226Part023_window14_piece3921 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3921=true := by kernel_check_true
private theorem batch8226Part023_window14_piece3922 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3922=true := by kernel_check_true
private theorem batch8226Part023_window14_piece3923 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3923=true := by kernel_check_true
private theorem batch8226Part023_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 980 = true :=
  (join_windows (step := 48) (j := 980) (join_windows (step := 24) (j := 1960) batch8226Part023_window14_piece3920 batch8226Part023_window14_piece3921) (join_windows (step := 24) (j := 1961) batch8226Part023_window14_piece3922 batch8226Part023_window14_piece3923))
private theorem batch8226Part023_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 15 = true := Projected.grow batch8226Part023_through13 batch8226Part023_window14
private theorem batch8226Part023_window15_piece3924 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3924=true := by kernel_check_true
private theorem batch8226Part023_window15_piece3925 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3925=true := by kernel_check_true
private theorem batch8226Part023_window15_piece3926 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3926=true := by kernel_check_true
private theorem batch8226Part023_window15_piece3927 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3927=true := by kernel_check_true
private theorem batch8226Part023_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 981 = true :=
  (join_windows (step := 48) (j := 981) (join_windows (step := 24) (j := 1962) batch8226Part023_window15_piece3924 batch8226Part023_window15_piece3925) (join_windows (step := 24) (j := 1963) batch8226Part023_window15_piece3926 batch8226Part023_window15_piece3927))
private theorem batch8226Part023_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 16 = true := Projected.grow batch8226Part023_through14 batch8226Part023_window15
private theorem batch8226Part023_window16_piece3928 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3928=true := by kernel_check_true
private theorem batch8226Part023_window16_piece3929 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3929=true := by kernel_check_true
private theorem batch8226Part023_window16_piece3930 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3930=true := by kernel_check_true
private theorem batch8226Part023_window16_piece3931 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3931=true := by kernel_check_true
private theorem batch8226Part023_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 982 = true :=
  (join_windows (step := 48) (j := 982) (join_windows (step := 24) (j := 1964) batch8226Part023_window16_piece3928 batch8226Part023_window16_piece3929) (join_windows (step := 24) (j := 1965) batch8226Part023_window16_piece3930 batch8226Part023_window16_piece3931))
private theorem batch8226Part023_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 17 = true := Projected.grow batch8226Part023_through15 batch8226Part023_window16
private theorem batch8226Part023_window17_piece3932 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3932=true := by kernel_check_true
private theorem batch8226Part023_window17_piece3933 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3933=true := by kernel_check_true
private theorem batch8226Part023_window17_piece3934 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3934=true := by kernel_check_true
private theorem batch8226Part023_window17_piece3935 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3935=true := by kernel_check_true
private theorem batch8226Part023_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 983 = true :=
  (join_windows (step := 48) (j := 983) (join_windows (step := 24) (j := 1966) batch8226Part023_window17_piece3932 batch8226Part023_window17_piece3933) (join_windows (step := 24) (j := 1967) batch8226Part023_window17_piece3934 batch8226Part023_window17_piece3935))
private theorem batch8226Part023_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 18 = true := Projected.grow batch8226Part023_through16 batch8226Part023_window17
private theorem batch8226Part023_window18_piece3936 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3936=true := by kernel_check_true
private theorem batch8226Part023_window18_piece3937 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3937=true := by kernel_check_true
private theorem batch8226Part023_window18_piece3938 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3938=true := by kernel_check_true
private theorem batch8226Part023_window18_piece3939 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3939=true := by kernel_check_true
private theorem batch8226Part023_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 984 = true :=
  (join_windows (step := 48) (j := 984) (join_windows (step := 24) (j := 1968) batch8226Part023_window18_piece3936 batch8226Part023_window18_piece3937) (join_windows (step := 24) (j := 1969) batch8226Part023_window18_piece3938 batch8226Part023_window18_piece3939))
private theorem batch8226Part023_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 19 = true := Projected.grow batch8226Part023_through17 batch8226Part023_window18
private theorem batch8226Part023_window19_piece3940 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3940=true := by kernel_check_true
private theorem batch8226Part023_window19_piece3941 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3941=true := by kernel_check_true
private theorem batch8226Part023_window19_piece3942 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3942=true := by kernel_check_true
private theorem batch8226Part023_window19_piece3943 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3943=true := by kernel_check_true
private theorem batch8226Part023_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 985 = true :=
  (join_windows (step := 48) (j := 985) (join_windows (step := 24) (j := 1970) batch8226Part023_window19_piece3940 batch8226Part023_window19_piece3941) (join_windows (step := 24) (j := 1971) batch8226Part023_window19_piece3942 batch8226Part023_window19_piece3943))
private theorem batch8226Part023_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 20 = true := Projected.grow batch8226Part023_through18 batch8226Part023_window19
private theorem batch8226Part023_window20_piece3944 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3944=true := by kernel_check_true
private theorem batch8226Part023_window20_piece3945 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3945=true := by kernel_check_true
private theorem batch8226Part023_window20_piece3946 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3946=true := by kernel_check_true
private theorem batch8226Part023_window20_piece3947 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3947=true := by kernel_check_true
private theorem batch8226Part023_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 986 = true :=
  (join_windows (step := 48) (j := 986) (join_windows (step := 24) (j := 1972) batch8226Part023_window20_piece3944 batch8226Part023_window20_piece3945) (join_windows (step := 24) (j := 1973) batch8226Part023_window20_piece3946 batch8226Part023_window20_piece3947))
private theorem batch8226Part023_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 21 = true := Projected.grow batch8226Part023_through19 batch8226Part023_window20
private theorem batch8226Part023_window21_piece3948 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3948=true := by kernel_check_true
private theorem batch8226Part023_window21_piece3949 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3949=true := by kernel_check_true
private theorem batch8226Part023_window21_piece3950 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3950=true := by kernel_check_true
private theorem batch8226Part023_window21_piece3951 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3951=true := by kernel_check_true
private theorem batch8226Part023_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 987 = true :=
  (join_windows (step := 48) (j := 987) (join_windows (step := 24) (j := 1974) batch8226Part023_window21_piece3948 batch8226Part023_window21_piece3949) (join_windows (step := 24) (j := 1975) batch8226Part023_window21_piece3950 batch8226Part023_window21_piece3951))
private theorem batch8226Part023_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 22 = true := Projected.grow batch8226Part023_through20 batch8226Part023_window21
private theorem batch8226Part023_window22_piece3952 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3952=true := by kernel_check_true
private theorem batch8226Part023_window22_piece3953 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3953=true := by kernel_check_true
private theorem batch8226Part023_window22_piece3954 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3954=true := by kernel_check_true
private theorem batch8226Part023_window22_piece3955 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3955=true := by kernel_check_true
private theorem batch8226Part023_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 988 = true :=
  (join_windows (step := 48) (j := 988) (join_windows (step := 24) (j := 1976) batch8226Part023_window22_piece3952 batch8226Part023_window22_piece3953) (join_windows (step := 24) (j := 1977) batch8226Part023_window22_piece3954 batch8226Part023_window22_piece3955))
private theorem batch8226Part023_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 23 = true := Projected.grow batch8226Part023_through21 batch8226Part023_window22
private theorem batch8226Part023_window23_piece3956 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3956=true := by kernel_check_true
private theorem batch8226Part023_window23_piece3957 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3957=true := by kernel_check_true
private theorem batch8226Part023_window23_piece3958 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3958=true := by kernel_check_true
private theorem batch8226Part023_window23_piece3959 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3959=true := by kernel_check_true
private theorem batch8226Part023_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 989 = true :=
  (join_windows (step := 48) (j := 989) (join_windows (step := 24) (j := 1978) batch8226Part023_window23_piece3956 batch8226Part023_window23_piece3957) (join_windows (step := 24) (j := 1979) batch8226Part023_window23_piece3958 batch8226Part023_window23_piece3959))
private theorem batch8226Part023_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 24 = true := Projected.grow batch8226Part023_through22 batch8226Part023_window23
private theorem batch8226Part023_window24_piece3960 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3960=true := by kernel_check_true
private theorem batch8226Part023_window24_piece3961 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3961=true := by kernel_check_true
private theorem batch8226Part023_window24_piece3962 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3962=true := by kernel_check_true
private theorem batch8226Part023_window24_piece3963 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3963=true := by kernel_check_true
private theorem batch8226Part023_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 990 = true :=
  (join_windows (step := 48) (j := 990) (join_windows (step := 24) (j := 1980) batch8226Part023_window24_piece3960 batch8226Part023_window24_piece3961) (join_windows (step := 24) (j := 1981) batch8226Part023_window24_piece3962 batch8226Part023_window24_piece3963))
private theorem batch8226Part023_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 25 = true := Projected.grow batch8226Part023_through23 batch8226Part023_window24
private theorem batch8226Part023_window25_piece3964 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3964=true := by kernel_check_true
private theorem batch8226Part023_window25_piece3965 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3965=true := by kernel_check_true
private theorem batch8226Part023_window25_piece3966 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3966=true := by kernel_check_true
private theorem batch8226Part023_window25_piece3967 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3967=true := by kernel_check_true
private theorem batch8226Part023_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 991 = true :=
  (join_windows (step := 48) (j := 991) (join_windows (step := 24) (j := 1982) batch8226Part023_window25_piece3964 batch8226Part023_window25_piece3965) (join_windows (step := 24) (j := 1983) batch8226Part023_window25_piece3966 batch8226Part023_window25_piece3967))
private theorem batch8226Part023_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 26 = true := Projected.grow batch8226Part023_through24 batch8226Part023_window25
private theorem batch8226Part023_window26_piece3968 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3968=true := by kernel_check_true
private theorem batch8226Part023_window26_piece3969 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3969=true := by kernel_check_true
private theorem batch8226Part023_window26_piece3970 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3970=true := by kernel_check_true
private theorem batch8226Part023_window26_piece3971 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3971=true := by kernel_check_true
private theorem batch8226Part023_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 992 = true :=
  (join_windows (step := 48) (j := 992) (join_windows (step := 24) (j := 1984) batch8226Part023_window26_piece3968 batch8226Part023_window26_piece3969) (join_windows (step := 24) (j := 1985) batch8226Part023_window26_piece3970 batch8226Part023_window26_piece3971))
private theorem batch8226Part023_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 27 = true := Projected.grow batch8226Part023_through25 batch8226Part023_window26
private theorem batch8226Part023_window27_piece3972 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3972=true := by kernel_check_true
private theorem batch8226Part023_window27_piece3973 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3973=true := by kernel_check_true
private theorem batch8226Part023_window27_piece3974 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3974=true := by kernel_check_true
private theorem batch8226Part023_window27_piece3975 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3975=true := by kernel_check_true
private theorem batch8226Part023_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 993 = true :=
  (join_windows (step := 48) (j := 993) (join_windows (step := 24) (j := 1986) batch8226Part023_window27_piece3972 batch8226Part023_window27_piece3973) (join_windows (step := 24) (j := 1987) batch8226Part023_window27_piece3974 batch8226Part023_window27_piece3975))
private theorem batch8226Part023_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 28 = true := Projected.grow batch8226Part023_through26 batch8226Part023_window27
private theorem batch8226Part023_window28_piece3976 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3976=true := by kernel_check_true
private theorem batch8226Part023_window28_piece3977 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3977=true := by kernel_check_true
private theorem batch8226Part023_window28_piece3978 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3978=true := by kernel_check_true
private theorem batch8226Part023_window28_piece3979 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3979=true := by kernel_check_true
private theorem batch8226Part023_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 994 = true :=
  (join_windows (step := 48) (j := 994) (join_windows (step := 24) (j := 1988) batch8226Part023_window28_piece3976 batch8226Part023_window28_piece3977) (join_windows (step := 24) (j := 1989) batch8226Part023_window28_piece3978 batch8226Part023_window28_piece3979))
private theorem batch8226Part023_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 29 = true := Projected.grow batch8226Part023_through27 batch8226Part023_window28
private theorem batch8226Part023_window29_piece3980 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3980=true := by kernel_check_true
private theorem batch8226Part023_window29_piece3981 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3981=true := by kernel_check_true
private theorem batch8226Part023_window29_piece3982 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3982=true := by kernel_check_true
private theorem batch8226Part023_window29_piece3983 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3983=true := by kernel_check_true
private theorem batch8226Part023_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 995 = true :=
  (join_windows (step := 48) (j := 995) (join_windows (step := 24) (j := 1990) batch8226Part023_window29_piece3980 batch8226Part023_window29_piece3981) (join_windows (step := 24) (j := 1991) batch8226Part023_window29_piece3982 batch8226Part023_window29_piece3983))
private theorem batch8226Part023_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 30 = true := Projected.grow batch8226Part023_through28 batch8226Part023_window29
private theorem batch8226Part023_window30_piece3984 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3984=true := by kernel_check_true
private theorem batch8226Part023_window30_piece3985 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3985=true := by kernel_check_true
private theorem batch8226Part023_window30_piece3986 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3986=true := by kernel_check_true
private theorem batch8226Part023_window30_piece3987 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3987=true := by kernel_check_true
private theorem batch8226Part023_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 996 = true :=
  (join_windows (step := 48) (j := 996) (join_windows (step := 24) (j := 1992) batch8226Part023_window30_piece3984 batch8226Part023_window30_piece3985) (join_windows (step := 24) (j := 1993) batch8226Part023_window30_piece3986 batch8226Part023_window30_piece3987))
private theorem batch8226Part023_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 31 = true := Projected.grow batch8226Part023_through29 batch8226Part023_window30
private theorem batch8226Part023_window31_piece3988 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3988=true := by kernel_check_true
private theorem batch8226Part023_window31_piece3989 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3989=true := by kernel_check_true
private theorem batch8226Part023_window31_piece3990 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3990=true := by kernel_check_true
private theorem batch8226Part023_window31_piece3991 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3991=true := by kernel_check_true
private theorem batch8226Part023_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 997 = true :=
  (join_windows (step := 48) (j := 997) (join_windows (step := 24) (j := 1994) batch8226Part023_window31_piece3988 batch8226Part023_window31_piece3989) (join_windows (step := 24) (j := 1995) batch8226Part023_window31_piece3990 batch8226Part023_window31_piece3991))
private theorem batch8226Part023_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 32 = true := Projected.grow batch8226Part023_through30 batch8226Part023_window31
private theorem batch8226Part023_window32_piece3992 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3992=true := by kernel_check_true
private theorem batch8226Part023_window32_piece3993 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3993=true := by kernel_check_true
private theorem batch8226Part023_window32_piece3994 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3994=true := by kernel_check_true
private theorem batch8226Part023_window32_piece3995 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3995=true := by kernel_check_true
private theorem batch8226Part023_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 998 = true :=
  (join_windows (step := 48) (j := 998) (join_windows (step := 24) (j := 1996) batch8226Part023_window32_piece3992 batch8226Part023_window32_piece3993) (join_windows (step := 24) (j := 1997) batch8226Part023_window32_piece3994 batch8226Part023_window32_piece3995))
private theorem batch8226Part023_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 33 = true := Projected.grow batch8226Part023_through31 batch8226Part023_window32
private theorem batch8226Part023_window33_piece3996 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3996=true := by kernel_check_true
private theorem batch8226Part023_window33_piece3997 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3997=true := by kernel_check_true
private theorem batch8226Part023_window33_piece3998 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3998=true := by kernel_check_true
private theorem batch8226Part023_window33_piece3999 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3999=true := by kernel_check_true
private theorem batch8226Part023_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 999 = true :=
  (join_windows (step := 48) (j := 999) (join_windows (step := 24) (j := 1998) batch8226Part023_window33_piece3996 batch8226Part023_window33_piece3997) (join_windows (step := 24) (j := 1999) batch8226Part023_window33_piece3998 batch8226Part023_window33_piece3999))
private theorem batch8226Part023_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 34 = true := Projected.grow batch8226Part023_through32 batch8226Part023_window33
private theorem batch8226Part023_window34_piece4000 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4000=true := by kernel_check_true
private theorem batch8226Part023_window34_piece4001 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4001=true := by kernel_check_true
private theorem batch8226Part023_window34_piece4002 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4002=true := by kernel_check_true
private theorem batch8226Part023_window34_piece4003 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4003=true := by kernel_check_true
private theorem batch8226Part023_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1000 = true :=
  (join_windows (step := 48) (j := 1000) (join_windows (step := 24) (j := 2000) batch8226Part023_window34_piece4000 batch8226Part023_window34_piece4001) (join_windows (step := 24) (j := 2001) batch8226Part023_window34_piece4002 batch8226Part023_window34_piece4003))
private theorem batch8226Part023_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 35 = true := Projected.grow batch8226Part023_through33 batch8226Part023_window34
private theorem batch8226Part023_window35_piece4004 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4004=true := by kernel_check_true
private theorem batch8226Part023_window35_piece4005 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4005=true := by kernel_check_true
private theorem batch8226Part023_window35_piece4006 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4006=true := by kernel_check_true
private theorem batch8226Part023_window35_piece4007 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4007=true := by kernel_check_true
private theorem batch8226Part023_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1001 = true :=
  (join_windows (step := 48) (j := 1001) (join_windows (step := 24) (j := 2002) batch8226Part023_window35_piece4004 batch8226Part023_window35_piece4005) (join_windows (step := 24) (j := 2003) batch8226Part023_window35_piece4006 batch8226Part023_window35_piece4007))
private theorem batch8226Part023_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 36 = true := Projected.grow batch8226Part023_through34 batch8226Part023_window35
private theorem batch8226Part023_window36_piece4008 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4008=true := by kernel_check_true
private theorem batch8226Part023_window36_piece4009 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4009=true := by kernel_check_true
private theorem batch8226Part023_window36_piece4010 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4010=true := by kernel_check_true
private theorem batch8226Part023_window36_piece4011 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4011=true := by kernel_check_true
private theorem batch8226Part023_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1002 = true :=
  (join_windows (step := 48) (j := 1002) (join_windows (step := 24) (j := 2004) batch8226Part023_window36_piece4008 batch8226Part023_window36_piece4009) (join_windows (step := 24) (j := 2005) batch8226Part023_window36_piece4010 batch8226Part023_window36_piece4011))
private theorem batch8226Part023_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 37 = true := Projected.grow batch8226Part023_through35 batch8226Part023_window36
private theorem batch8226Part023_window37_piece4012 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4012=true := by kernel_check_true
private theorem batch8226Part023_window37_piece4013 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4013=true := by kernel_check_true
private theorem batch8226Part023_window37_piece4014 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4014=true := by kernel_check_true
private theorem batch8226Part023_window37_piece4015 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4015=true := by kernel_check_true
private theorem batch8226Part023_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1003 = true :=
  (join_windows (step := 48) (j := 1003) (join_windows (step := 24) (j := 2006) batch8226Part023_window37_piece4012 batch8226Part023_window37_piece4013) (join_windows (step := 24) (j := 2007) batch8226Part023_window37_piece4014 batch8226Part023_window37_piece4015))
private theorem batch8226Part023_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 38 = true := Projected.grow batch8226Part023_through36 batch8226Part023_window37
private theorem batch8226Part023_window38_piece4016 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4016=true := by kernel_check_true
private theorem batch8226Part023_window38_piece4017 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4017=true := by kernel_check_true
private theorem batch8226Part023_window38_piece4018 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4018=true := by kernel_check_true
private theorem batch8226Part023_window38_piece4019 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4019=true := by kernel_check_true
private theorem batch8226Part023_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1004 = true :=
  (join_windows (step := 48) (j := 1004) (join_windows (step := 24) (j := 2008) batch8226Part023_window38_piece4016 batch8226Part023_window38_piece4017) (join_windows (step := 24) (j := 2009) batch8226Part023_window38_piece4018 batch8226Part023_window38_piece4019))
private theorem batch8226Part023_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 39 = true := Projected.grow batch8226Part023_through37 batch8226Part023_window38
private theorem batch8226Part023_window39_piece4020 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4020=true := by kernel_check_true
private theorem batch8226Part023_window39_piece4021 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4021=true := by kernel_check_true
private theorem batch8226Part023_window39_piece4022 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4022=true := by kernel_check_true
private theorem batch8226Part023_window39_piece4023 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4023=true := by kernel_check_true
private theorem batch8226Part023_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1005 = true :=
  (join_windows (step := 48) (j := 1005) (join_windows (step := 24) (j := 2010) batch8226Part023_window39_piece4020 batch8226Part023_window39_piece4021) (join_windows (step := 24) (j := 2011) batch8226Part023_window39_piece4022 batch8226Part023_window39_piece4023))
private theorem batch8226Part023_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 40 = true := Projected.grow batch8226Part023_through38 batch8226Part023_window39
private theorem batch8226Part023_window40_piece4024 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4024=true := by kernel_check_true
private theorem batch8226Part023_window40_piece4025 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4025=true := by kernel_check_true
private theorem batch8226Part023_window40_piece4026 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4026=true := by kernel_check_true
private theorem batch8226Part023_window40_piece4027 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4027=true := by kernel_check_true
private theorem batch8226Part023_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1006 = true :=
  (join_windows (step := 48) (j := 1006) (join_windows (step := 24) (j := 2012) batch8226Part023_window40_piece4024 batch8226Part023_window40_piece4025) (join_windows (step := 24) (j := 2013) batch8226Part023_window40_piece4026 batch8226Part023_window40_piece4027))
private theorem batch8226Part023_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 41 = true := Projected.grow batch8226Part023_through39 batch8226Part023_window40
private theorem batch8226Part023_window41_piece4028 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4028=true := by kernel_check_true
private theorem batch8226Part023_window41_piece4029 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4029=true := by kernel_check_true
private theorem batch8226Part023_window41_piece4030 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4030=true := by kernel_check_true
private theorem batch8226Part023_window41_piece4031 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4031=true := by kernel_check_true
private theorem batch8226Part023_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1007 = true :=
  (join_windows (step := 48) (j := 1007) (join_windows (step := 24) (j := 2014) batch8226Part023_window41_piece4028 batch8226Part023_window41_piece4029) (join_windows (step := 24) (j := 2015) batch8226Part023_window41_piece4030 batch8226Part023_window41_piece4031))
private theorem batch8226Part023_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 42 = true := Projected.grow batch8226Part023_through40 batch8226Part023_window41
theorem batch8226Part023 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 966 42 = true := batch8226Part023_through41

end Levine.BookPair.IntegerChecks
