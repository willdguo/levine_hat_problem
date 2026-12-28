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


private theorem batch8226Part012_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 0 = true := rfl
private theorem batch8226Part012_window0_piece2016 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2016=true := by kernel_check_true
private theorem batch8226Part012_window0_piece2017 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2017=true := by kernel_check_true
private theorem batch8226Part012_window0_piece2018 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2018=true := by kernel_check_true
private theorem batch8226Part012_window0_piece2019 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2019=true := by kernel_check_true
private theorem batch8226Part012_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 = true :=
  (join_windows (step := 48) (j := 504) (join_windows (step := 24) (j := 1008) batch8226Part012_window0_piece2016 batch8226Part012_window0_piece2017) (join_windows (step := 24) (j := 1009) batch8226Part012_window0_piece2018 batch8226Part012_window0_piece2019))
private theorem batch8226Part012_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 1 = true := Projected.grow batch8226Part012_initial batch8226Part012_window0
private theorem batch8226Part012_window1_piece2020 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2020=true := by kernel_check_true
private theorem batch8226Part012_window1_piece2021 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2021=true := by kernel_check_true
private theorem batch8226Part012_window1_piece2022 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2022=true := by kernel_check_true
private theorem batch8226Part012_window1_piece2023 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2023=true := by kernel_check_true
private theorem batch8226Part012_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 505 = true :=
  (join_windows (step := 48) (j := 505) (join_windows (step := 24) (j := 1010) batch8226Part012_window1_piece2020 batch8226Part012_window1_piece2021) (join_windows (step := 24) (j := 1011) batch8226Part012_window1_piece2022 batch8226Part012_window1_piece2023))
private theorem batch8226Part012_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 2 = true := Projected.grow batch8226Part012_through0 batch8226Part012_window1
private theorem batch8226Part012_window2_piece2024 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2024=true := by kernel_check_true
private theorem batch8226Part012_window2_piece2025 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2025=true := by kernel_check_true
private theorem batch8226Part012_window2_piece2026 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2026=true := by kernel_check_true
private theorem batch8226Part012_window2_piece2027 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2027=true := by kernel_check_true
private theorem batch8226Part012_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 506 = true :=
  (join_windows (step := 48) (j := 506) (join_windows (step := 24) (j := 1012) batch8226Part012_window2_piece2024 batch8226Part012_window2_piece2025) (join_windows (step := 24) (j := 1013) batch8226Part012_window2_piece2026 batch8226Part012_window2_piece2027))
private theorem batch8226Part012_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 3 = true := Projected.grow batch8226Part012_through1 batch8226Part012_window2
private theorem batch8226Part012_window3_piece2028 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2028=true := by kernel_check_true
private theorem batch8226Part012_window3_piece2029 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2029=true := by kernel_check_true
private theorem batch8226Part012_window3_piece2030 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2030=true := by kernel_check_true
private theorem batch8226Part012_window3_piece2031 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2031=true := by kernel_check_true
private theorem batch8226Part012_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 507 = true :=
  (join_windows (step := 48) (j := 507) (join_windows (step := 24) (j := 1014) batch8226Part012_window3_piece2028 batch8226Part012_window3_piece2029) (join_windows (step := 24) (j := 1015) batch8226Part012_window3_piece2030 batch8226Part012_window3_piece2031))
private theorem batch8226Part012_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 4 = true := Projected.grow batch8226Part012_through2 batch8226Part012_window3
private theorem batch8226Part012_window4_piece2032 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2032=true := by kernel_check_true
private theorem batch8226Part012_window4_piece2033 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2033=true := by kernel_check_true
private theorem batch8226Part012_window4_piece2034 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2034=true := by kernel_check_true
private theorem batch8226Part012_window4_piece2035 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2035=true := by kernel_check_true
private theorem batch8226Part012_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 508 = true :=
  (join_windows (step := 48) (j := 508) (join_windows (step := 24) (j := 1016) batch8226Part012_window4_piece2032 batch8226Part012_window4_piece2033) (join_windows (step := 24) (j := 1017) batch8226Part012_window4_piece2034 batch8226Part012_window4_piece2035))
private theorem batch8226Part012_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 5 = true := Projected.grow batch8226Part012_through3 batch8226Part012_window4
private theorem batch8226Part012_window5_piece2036 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2036=true := by kernel_check_true
private theorem batch8226Part012_window5_piece2037 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2037=true := by kernel_check_true
private theorem batch8226Part012_window5_piece2038 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2038=true := by kernel_check_true
private theorem batch8226Part012_window5_piece2039 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2039=true := by kernel_check_true
private theorem batch8226Part012_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 509 = true :=
  (join_windows (step := 48) (j := 509) (join_windows (step := 24) (j := 1018) batch8226Part012_window5_piece2036 batch8226Part012_window5_piece2037) (join_windows (step := 24) (j := 1019) batch8226Part012_window5_piece2038 batch8226Part012_window5_piece2039))
private theorem batch8226Part012_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 6 = true := Projected.grow batch8226Part012_through4 batch8226Part012_window5
private theorem batch8226Part012_window6_piece2040 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2040=true := by kernel_check_true
private theorem batch8226Part012_window6_piece2041 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2041=true := by kernel_check_true
private theorem batch8226Part012_window6_piece2042 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2042=true := by kernel_check_true
private theorem batch8226Part012_window6_piece2043 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2043=true := by kernel_check_true
private theorem batch8226Part012_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 510 = true :=
  (join_windows (step := 48) (j := 510) (join_windows (step := 24) (j := 1020) batch8226Part012_window6_piece2040 batch8226Part012_window6_piece2041) (join_windows (step := 24) (j := 1021) batch8226Part012_window6_piece2042 batch8226Part012_window6_piece2043))
private theorem batch8226Part012_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 7 = true := Projected.grow batch8226Part012_through5 batch8226Part012_window6
private theorem batch8226Part012_window7_piece2044 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2044=true := by kernel_check_true
private theorem batch8226Part012_window7_piece2045 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2045=true := by kernel_check_true
private theorem batch8226Part012_window7_piece2046 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2046=true := by kernel_check_true
private theorem batch8226Part012_window7_piece2047 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2047=true := by kernel_check_true
private theorem batch8226Part012_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 511 = true :=
  (join_windows (step := 48) (j := 511) (join_windows (step := 24) (j := 1022) batch8226Part012_window7_piece2044 batch8226Part012_window7_piece2045) (join_windows (step := 24) (j := 1023) batch8226Part012_window7_piece2046 batch8226Part012_window7_piece2047))
private theorem batch8226Part012_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 8 = true := Projected.grow batch8226Part012_through6 batch8226Part012_window7
private theorem batch8226Part012_window8_piece2048 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2048=true := by kernel_check_true
private theorem batch8226Part012_window8_piece2049 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2049=true := by kernel_check_true
private theorem batch8226Part012_window8_piece2050 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2050=true := by kernel_check_true
private theorem batch8226Part012_window8_piece2051 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2051=true := by kernel_check_true
private theorem batch8226Part012_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 512 = true :=
  (join_windows (step := 48) (j := 512) (join_windows (step := 24) (j := 1024) batch8226Part012_window8_piece2048 batch8226Part012_window8_piece2049) (join_windows (step := 24) (j := 1025) batch8226Part012_window8_piece2050 batch8226Part012_window8_piece2051))
private theorem batch8226Part012_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 9 = true := Projected.grow batch8226Part012_through7 batch8226Part012_window8
private theorem batch8226Part012_window9_piece2052 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2052=true := by kernel_check_true
private theorem batch8226Part012_window9_piece2053 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2053=true := by kernel_check_true
private theorem batch8226Part012_window9_piece2054 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2054=true := by kernel_check_true
private theorem batch8226Part012_window9_piece2055 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2055=true := by kernel_check_true
private theorem batch8226Part012_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 513 = true :=
  (join_windows (step := 48) (j := 513) (join_windows (step := 24) (j := 1026) batch8226Part012_window9_piece2052 batch8226Part012_window9_piece2053) (join_windows (step := 24) (j := 1027) batch8226Part012_window9_piece2054 batch8226Part012_window9_piece2055))
private theorem batch8226Part012_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 10 = true := Projected.grow batch8226Part012_through8 batch8226Part012_window9
private theorem batch8226Part012_window10_piece2056 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2056=true := by kernel_check_true
private theorem batch8226Part012_window10_piece2057 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2057=true := by kernel_check_true
private theorem batch8226Part012_window10_piece2058 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2058=true := by kernel_check_true
private theorem batch8226Part012_window10_piece2059 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2059=true := by kernel_check_true
private theorem batch8226Part012_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 514 = true :=
  (join_windows (step := 48) (j := 514) (join_windows (step := 24) (j := 1028) batch8226Part012_window10_piece2056 batch8226Part012_window10_piece2057) (join_windows (step := 24) (j := 1029) batch8226Part012_window10_piece2058 batch8226Part012_window10_piece2059))
private theorem batch8226Part012_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 11 = true := Projected.grow batch8226Part012_through9 batch8226Part012_window10
private theorem batch8226Part012_window11_piece2060 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2060=true := by kernel_check_true
private theorem batch8226Part012_window11_piece2061 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2061=true := by kernel_check_true
private theorem batch8226Part012_window11_piece2062 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2062=true := by kernel_check_true
private theorem batch8226Part012_window11_piece2063 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2063=true := by kernel_check_true
private theorem batch8226Part012_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 515 = true :=
  (join_windows (step := 48) (j := 515) (join_windows (step := 24) (j := 1030) batch8226Part012_window11_piece2060 batch8226Part012_window11_piece2061) (join_windows (step := 24) (j := 1031) batch8226Part012_window11_piece2062 batch8226Part012_window11_piece2063))
private theorem batch8226Part012_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 12 = true := Projected.grow batch8226Part012_through10 batch8226Part012_window11
private theorem batch8226Part012_window12_piece2064 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2064=true := by kernel_check_true
private theorem batch8226Part012_window12_piece2065 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2065=true := by kernel_check_true
private theorem batch8226Part012_window12_piece2066 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2066=true := by kernel_check_true
private theorem batch8226Part012_window12_piece2067 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2067=true := by kernel_check_true
private theorem batch8226Part012_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 516 = true :=
  (join_windows (step := 48) (j := 516) (join_windows (step := 24) (j := 1032) batch8226Part012_window12_piece2064 batch8226Part012_window12_piece2065) (join_windows (step := 24) (j := 1033) batch8226Part012_window12_piece2066 batch8226Part012_window12_piece2067))
private theorem batch8226Part012_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 13 = true := Projected.grow batch8226Part012_through11 batch8226Part012_window12
private theorem batch8226Part012_window13_piece2068 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2068=true := by kernel_check_true
private theorem batch8226Part012_window13_piece2069 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2069=true := by kernel_check_true
private theorem batch8226Part012_window13_piece2070 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2070=true := by kernel_check_true
private theorem batch8226Part012_window13_piece2071 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2071=true := by kernel_check_true
private theorem batch8226Part012_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 517 = true :=
  (join_windows (step := 48) (j := 517) (join_windows (step := 24) (j := 1034) batch8226Part012_window13_piece2068 batch8226Part012_window13_piece2069) (join_windows (step := 24) (j := 1035) batch8226Part012_window13_piece2070 batch8226Part012_window13_piece2071))
private theorem batch8226Part012_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 14 = true := Projected.grow batch8226Part012_through12 batch8226Part012_window13
private theorem batch8226Part012_window14_piece2072 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2072=true := by kernel_check_true
private theorem batch8226Part012_window14_piece2073 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2073=true := by kernel_check_true
private theorem batch8226Part012_window14_piece2074 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2074=true := by kernel_check_true
private theorem batch8226Part012_window14_piece2075 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2075=true := by kernel_check_true
private theorem batch8226Part012_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 518 = true :=
  (join_windows (step := 48) (j := 518) (join_windows (step := 24) (j := 1036) batch8226Part012_window14_piece2072 batch8226Part012_window14_piece2073) (join_windows (step := 24) (j := 1037) batch8226Part012_window14_piece2074 batch8226Part012_window14_piece2075))
private theorem batch8226Part012_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 15 = true := Projected.grow batch8226Part012_through13 batch8226Part012_window14
private theorem batch8226Part012_window15_piece2076 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2076=true := by kernel_check_true
private theorem batch8226Part012_window15_piece2077 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2077=true := by kernel_check_true
private theorem batch8226Part012_window15_piece2078 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2078=true := by kernel_check_true
private theorem batch8226Part012_window15_piece2079 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2079=true := by kernel_check_true
private theorem batch8226Part012_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 519 = true :=
  (join_windows (step := 48) (j := 519) (join_windows (step := 24) (j := 1038) batch8226Part012_window15_piece2076 batch8226Part012_window15_piece2077) (join_windows (step := 24) (j := 1039) batch8226Part012_window15_piece2078 batch8226Part012_window15_piece2079))
private theorem batch8226Part012_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 16 = true := Projected.grow batch8226Part012_through14 batch8226Part012_window15
private theorem batch8226Part012_window16_piece2080 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2080=true := by kernel_check_true
private theorem batch8226Part012_window16_piece2081 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2081=true := by kernel_check_true
private theorem batch8226Part012_window16_piece2082 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2082=true := by kernel_check_true
private theorem batch8226Part012_window16_piece2083 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2083=true := by kernel_check_true
private theorem batch8226Part012_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 520 = true :=
  (join_windows (step := 48) (j := 520) (join_windows (step := 24) (j := 1040) batch8226Part012_window16_piece2080 batch8226Part012_window16_piece2081) (join_windows (step := 24) (j := 1041) batch8226Part012_window16_piece2082 batch8226Part012_window16_piece2083))
private theorem batch8226Part012_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 17 = true := Projected.grow batch8226Part012_through15 batch8226Part012_window16
private theorem batch8226Part012_window17_piece2084 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2084=true := by kernel_check_true
private theorem batch8226Part012_window17_piece2085 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2085=true := by kernel_check_true
private theorem batch8226Part012_window17_piece2086 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2086=true := by kernel_check_true
private theorem batch8226Part012_window17_piece2087 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2087=true := by kernel_check_true
private theorem batch8226Part012_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 521 = true :=
  (join_windows (step := 48) (j := 521) (join_windows (step := 24) (j := 1042) batch8226Part012_window17_piece2084 batch8226Part012_window17_piece2085) (join_windows (step := 24) (j := 1043) batch8226Part012_window17_piece2086 batch8226Part012_window17_piece2087))
private theorem batch8226Part012_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 18 = true := Projected.grow batch8226Part012_through16 batch8226Part012_window17
private theorem batch8226Part012_window18_piece2088 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2088=true := by kernel_check_true
private theorem batch8226Part012_window18_piece2089 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2089=true := by kernel_check_true
private theorem batch8226Part012_window18_piece2090 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2090=true := by kernel_check_true
private theorem batch8226Part012_window18_piece2091 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2091=true := by kernel_check_true
private theorem batch8226Part012_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 522 = true :=
  (join_windows (step := 48) (j := 522) (join_windows (step := 24) (j := 1044) batch8226Part012_window18_piece2088 batch8226Part012_window18_piece2089) (join_windows (step := 24) (j := 1045) batch8226Part012_window18_piece2090 batch8226Part012_window18_piece2091))
private theorem batch8226Part012_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 19 = true := Projected.grow batch8226Part012_through17 batch8226Part012_window18
private theorem batch8226Part012_window19_piece2092 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2092=true := by kernel_check_true
private theorem batch8226Part012_window19_piece2093 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2093=true := by kernel_check_true
private theorem batch8226Part012_window19_piece2094 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2094=true := by kernel_check_true
private theorem batch8226Part012_window19_piece2095 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2095=true := by kernel_check_true
private theorem batch8226Part012_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 523 = true :=
  (join_windows (step := 48) (j := 523) (join_windows (step := 24) (j := 1046) batch8226Part012_window19_piece2092 batch8226Part012_window19_piece2093) (join_windows (step := 24) (j := 1047) batch8226Part012_window19_piece2094 batch8226Part012_window19_piece2095))
private theorem batch8226Part012_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 20 = true := Projected.grow batch8226Part012_through18 batch8226Part012_window19
private theorem batch8226Part012_window20_piece2096 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2096=true := by kernel_check_true
private theorem batch8226Part012_window20_piece2097 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2097=true := by kernel_check_true
private theorem batch8226Part012_window20_piece2098 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2098=true := by kernel_check_true
private theorem batch8226Part012_window20_piece2099 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2099=true := by kernel_check_true
private theorem batch8226Part012_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 524 = true :=
  (join_windows (step := 48) (j := 524) (join_windows (step := 24) (j := 1048) batch8226Part012_window20_piece2096 batch8226Part012_window20_piece2097) (join_windows (step := 24) (j := 1049) batch8226Part012_window20_piece2098 batch8226Part012_window20_piece2099))
private theorem batch8226Part012_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 21 = true := Projected.grow batch8226Part012_through19 batch8226Part012_window20
private theorem batch8226Part012_window21_piece2100 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2100=true := by kernel_check_true
private theorem batch8226Part012_window21_piece2101 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2101=true := by kernel_check_true
private theorem batch8226Part012_window21_piece2102 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2102=true := by kernel_check_true
private theorem batch8226Part012_window21_piece2103 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2103=true := by kernel_check_true
private theorem batch8226Part012_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 525 = true :=
  (join_windows (step := 48) (j := 525) (join_windows (step := 24) (j := 1050) batch8226Part012_window21_piece2100 batch8226Part012_window21_piece2101) (join_windows (step := 24) (j := 1051) batch8226Part012_window21_piece2102 batch8226Part012_window21_piece2103))
private theorem batch8226Part012_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 22 = true := Projected.grow batch8226Part012_through20 batch8226Part012_window21
private theorem batch8226Part012_window22_piece2104 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2104=true := by kernel_check_true
private theorem batch8226Part012_window22_piece2105 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2105=true := by kernel_check_true
private theorem batch8226Part012_window22_piece2106 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2106=true := by kernel_check_true
private theorem batch8226Part012_window22_piece2107 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2107=true := by kernel_check_true
private theorem batch8226Part012_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 526 = true :=
  (join_windows (step := 48) (j := 526) (join_windows (step := 24) (j := 1052) batch8226Part012_window22_piece2104 batch8226Part012_window22_piece2105) (join_windows (step := 24) (j := 1053) batch8226Part012_window22_piece2106 batch8226Part012_window22_piece2107))
private theorem batch8226Part012_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 23 = true := Projected.grow batch8226Part012_through21 batch8226Part012_window22
private theorem batch8226Part012_window23_piece2108 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2108=true := by kernel_check_true
private theorem batch8226Part012_window23_piece2109 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2109=true := by kernel_check_true
private theorem batch8226Part012_window23_piece2110 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2110=true := by kernel_check_true
private theorem batch8226Part012_window23_piece2111 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2111=true := by kernel_check_true
private theorem batch8226Part012_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 527 = true :=
  (join_windows (step := 48) (j := 527) (join_windows (step := 24) (j := 1054) batch8226Part012_window23_piece2108 batch8226Part012_window23_piece2109) (join_windows (step := 24) (j := 1055) batch8226Part012_window23_piece2110 batch8226Part012_window23_piece2111))
private theorem batch8226Part012_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 24 = true := Projected.grow batch8226Part012_through22 batch8226Part012_window23
private theorem batch8226Part012_window24_piece2112 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2112=true := by kernel_check_true
private theorem batch8226Part012_window24_piece2113 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2113=true := by kernel_check_true
private theorem batch8226Part012_window24_piece2114 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2114=true := by kernel_check_true
private theorem batch8226Part012_window24_piece2115 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2115=true := by kernel_check_true
private theorem batch8226Part012_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 528 = true :=
  (join_windows (step := 48) (j := 528) (join_windows (step := 24) (j := 1056) batch8226Part012_window24_piece2112 batch8226Part012_window24_piece2113) (join_windows (step := 24) (j := 1057) batch8226Part012_window24_piece2114 batch8226Part012_window24_piece2115))
private theorem batch8226Part012_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 25 = true := Projected.grow batch8226Part012_through23 batch8226Part012_window24
private theorem batch8226Part012_window25_piece2116 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2116=true := by kernel_check_true
private theorem batch8226Part012_window25_piece2117 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2117=true := by kernel_check_true
private theorem batch8226Part012_window25_piece2118 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2118=true := by kernel_check_true
private theorem batch8226Part012_window25_piece2119 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2119=true := by kernel_check_true
private theorem batch8226Part012_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 529 = true :=
  (join_windows (step := 48) (j := 529) (join_windows (step := 24) (j := 1058) batch8226Part012_window25_piece2116 batch8226Part012_window25_piece2117) (join_windows (step := 24) (j := 1059) batch8226Part012_window25_piece2118 batch8226Part012_window25_piece2119))
private theorem batch8226Part012_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 26 = true := Projected.grow batch8226Part012_through24 batch8226Part012_window25
private theorem batch8226Part012_window26_piece2120 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2120=true := by kernel_check_true
private theorem batch8226Part012_window26_piece2121 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2121=true := by kernel_check_true
private theorem batch8226Part012_window26_piece2122 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2122=true := by kernel_check_true
private theorem batch8226Part012_window26_piece2123 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2123=true := by kernel_check_true
private theorem batch8226Part012_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 530 = true :=
  (join_windows (step := 48) (j := 530) (join_windows (step := 24) (j := 1060) batch8226Part012_window26_piece2120 batch8226Part012_window26_piece2121) (join_windows (step := 24) (j := 1061) batch8226Part012_window26_piece2122 batch8226Part012_window26_piece2123))
private theorem batch8226Part012_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 27 = true := Projected.grow batch8226Part012_through25 batch8226Part012_window26
private theorem batch8226Part012_window27_piece2124 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2124=true := by kernel_check_true
private theorem batch8226Part012_window27_piece2125 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2125=true := by kernel_check_true
private theorem batch8226Part012_window27_piece2126 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2126=true := by kernel_check_true
private theorem batch8226Part012_window27_piece2127 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2127=true := by kernel_check_true
private theorem batch8226Part012_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 531 = true :=
  (join_windows (step := 48) (j := 531) (join_windows (step := 24) (j := 1062) batch8226Part012_window27_piece2124 batch8226Part012_window27_piece2125) (join_windows (step := 24) (j := 1063) batch8226Part012_window27_piece2126 batch8226Part012_window27_piece2127))
private theorem batch8226Part012_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 28 = true := Projected.grow batch8226Part012_through26 batch8226Part012_window27
private theorem batch8226Part012_window28_piece2128 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2128=true := by kernel_check_true
private theorem batch8226Part012_window28_piece2129 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2129=true := by kernel_check_true
private theorem batch8226Part012_window28_piece2130 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2130=true := by kernel_check_true
private theorem batch8226Part012_window28_piece2131 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2131=true := by kernel_check_true
private theorem batch8226Part012_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 532 = true :=
  (join_windows (step := 48) (j := 532) (join_windows (step := 24) (j := 1064) batch8226Part012_window28_piece2128 batch8226Part012_window28_piece2129) (join_windows (step := 24) (j := 1065) batch8226Part012_window28_piece2130 batch8226Part012_window28_piece2131))
private theorem batch8226Part012_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 29 = true := Projected.grow batch8226Part012_through27 batch8226Part012_window28
private theorem batch8226Part012_window29_piece2132 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2132=true := by kernel_check_true
private theorem batch8226Part012_window29_piece2133 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2133=true := by kernel_check_true
private theorem batch8226Part012_window29_piece2134 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2134=true := by kernel_check_true
private theorem batch8226Part012_window29_piece2135 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2135=true := by kernel_check_true
private theorem batch8226Part012_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 533 = true :=
  (join_windows (step := 48) (j := 533) (join_windows (step := 24) (j := 1066) batch8226Part012_window29_piece2132 batch8226Part012_window29_piece2133) (join_windows (step := 24) (j := 1067) batch8226Part012_window29_piece2134 batch8226Part012_window29_piece2135))
private theorem batch8226Part012_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 30 = true := Projected.grow batch8226Part012_through28 batch8226Part012_window29
private theorem batch8226Part012_window30_piece2136 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2136=true := by kernel_check_true
private theorem batch8226Part012_window30_piece2137 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2137=true := by kernel_check_true
private theorem batch8226Part012_window30_piece2138 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2138=true := by kernel_check_true
private theorem batch8226Part012_window30_piece2139 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2139=true := by kernel_check_true
private theorem batch8226Part012_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 534 = true :=
  (join_windows (step := 48) (j := 534) (join_windows (step := 24) (j := 1068) batch8226Part012_window30_piece2136 batch8226Part012_window30_piece2137) (join_windows (step := 24) (j := 1069) batch8226Part012_window30_piece2138 batch8226Part012_window30_piece2139))
private theorem batch8226Part012_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 31 = true := Projected.grow batch8226Part012_through29 batch8226Part012_window30
private theorem batch8226Part012_window31_piece2140 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2140=true := by kernel_check_true
private theorem batch8226Part012_window31_piece2141 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2141=true := by kernel_check_true
private theorem batch8226Part012_window31_piece2142 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2142=true := by kernel_check_true
private theorem batch8226Part012_window31_piece2143 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2143=true := by kernel_check_true
private theorem batch8226Part012_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 535 = true :=
  (join_windows (step := 48) (j := 535) (join_windows (step := 24) (j := 1070) batch8226Part012_window31_piece2140 batch8226Part012_window31_piece2141) (join_windows (step := 24) (j := 1071) batch8226Part012_window31_piece2142 batch8226Part012_window31_piece2143))
private theorem batch8226Part012_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 32 = true := Projected.grow batch8226Part012_through30 batch8226Part012_window31
private theorem batch8226Part012_window32_piece2144 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2144=true := by kernel_check_true
private theorem batch8226Part012_window32_piece2145 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2145=true := by kernel_check_true
private theorem batch8226Part012_window32_piece2146 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2146=true := by kernel_check_true
private theorem batch8226Part012_window32_piece2147 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2147=true := by kernel_check_true
private theorem batch8226Part012_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 536 = true :=
  (join_windows (step := 48) (j := 536) (join_windows (step := 24) (j := 1072) batch8226Part012_window32_piece2144 batch8226Part012_window32_piece2145) (join_windows (step := 24) (j := 1073) batch8226Part012_window32_piece2146 batch8226Part012_window32_piece2147))
private theorem batch8226Part012_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 33 = true := Projected.grow batch8226Part012_through31 batch8226Part012_window32
private theorem batch8226Part012_window33_piece2148 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2148=true := by kernel_check_true
private theorem batch8226Part012_window33_piece2149 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2149=true := by kernel_check_true
private theorem batch8226Part012_window33_piece2150 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2150=true := by kernel_check_true
private theorem batch8226Part012_window33_piece2151 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2151=true := by kernel_check_true
private theorem batch8226Part012_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 537 = true :=
  (join_windows (step := 48) (j := 537) (join_windows (step := 24) (j := 1074) batch8226Part012_window33_piece2148 batch8226Part012_window33_piece2149) (join_windows (step := 24) (j := 1075) batch8226Part012_window33_piece2150 batch8226Part012_window33_piece2151))
private theorem batch8226Part012_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 34 = true := Projected.grow batch8226Part012_through32 batch8226Part012_window33
private theorem batch8226Part012_window34_piece2152 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2152=true := by kernel_check_true
private theorem batch8226Part012_window34_piece2153 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2153=true := by kernel_check_true
private theorem batch8226Part012_window34_piece2154 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2154=true := by kernel_check_true
private theorem batch8226Part012_window34_piece2155 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2155=true := by kernel_check_true
private theorem batch8226Part012_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 538 = true :=
  (join_windows (step := 48) (j := 538) (join_windows (step := 24) (j := 1076) batch8226Part012_window34_piece2152 batch8226Part012_window34_piece2153) (join_windows (step := 24) (j := 1077) batch8226Part012_window34_piece2154 batch8226Part012_window34_piece2155))
private theorem batch8226Part012_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 35 = true := Projected.grow batch8226Part012_through33 batch8226Part012_window34
private theorem batch8226Part012_window35_piece2156 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2156=true := by kernel_check_true
private theorem batch8226Part012_window35_piece2157 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2157=true := by kernel_check_true
private theorem batch8226Part012_window35_piece2158 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2158=true := by kernel_check_true
private theorem batch8226Part012_window35_piece2159 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2159=true := by kernel_check_true
private theorem batch8226Part012_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 539 = true :=
  (join_windows (step := 48) (j := 539) (join_windows (step := 24) (j := 1078) batch8226Part012_window35_piece2156 batch8226Part012_window35_piece2157) (join_windows (step := 24) (j := 1079) batch8226Part012_window35_piece2158 batch8226Part012_window35_piece2159))
private theorem batch8226Part012_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 36 = true := Projected.grow batch8226Part012_through34 batch8226Part012_window35
private theorem batch8226Part012_window36_piece2160 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2160=true := by kernel_check_true
private theorem batch8226Part012_window36_piece2161 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2161=true := by kernel_check_true
private theorem batch8226Part012_window36_piece2162 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2162=true := by kernel_check_true
private theorem batch8226Part012_window36_piece2163 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2163=true := by kernel_check_true
private theorem batch8226Part012_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 540 = true :=
  (join_windows (step := 48) (j := 540) (join_windows (step := 24) (j := 1080) batch8226Part012_window36_piece2160 batch8226Part012_window36_piece2161) (join_windows (step := 24) (j := 1081) batch8226Part012_window36_piece2162 batch8226Part012_window36_piece2163))
private theorem batch8226Part012_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 37 = true := Projected.grow batch8226Part012_through35 batch8226Part012_window36
private theorem batch8226Part012_window37_piece2164 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2164=true := by kernel_check_true
private theorem batch8226Part012_window37_piece2165 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2165=true := by kernel_check_true
private theorem batch8226Part012_window37_piece2166 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2166=true := by kernel_check_true
private theorem batch8226Part012_window37_piece2167 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2167=true := by kernel_check_true
private theorem batch8226Part012_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 541 = true :=
  (join_windows (step := 48) (j := 541) (join_windows (step := 24) (j := 1082) batch8226Part012_window37_piece2164 batch8226Part012_window37_piece2165) (join_windows (step := 24) (j := 1083) batch8226Part012_window37_piece2166 batch8226Part012_window37_piece2167))
private theorem batch8226Part012_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 38 = true := Projected.grow batch8226Part012_through36 batch8226Part012_window37
private theorem batch8226Part012_window38_piece2168 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2168=true := by kernel_check_true
private theorem batch8226Part012_window38_piece2169 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2169=true := by kernel_check_true
private theorem batch8226Part012_window38_piece2170 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2170=true := by kernel_check_true
private theorem batch8226Part012_window38_piece2171 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2171=true := by kernel_check_true
private theorem batch8226Part012_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 542 = true :=
  (join_windows (step := 48) (j := 542) (join_windows (step := 24) (j := 1084) batch8226Part012_window38_piece2168 batch8226Part012_window38_piece2169) (join_windows (step := 24) (j := 1085) batch8226Part012_window38_piece2170 batch8226Part012_window38_piece2171))
private theorem batch8226Part012_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 39 = true := Projected.grow batch8226Part012_through37 batch8226Part012_window38
private theorem batch8226Part012_window39_piece2172 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2172=true := by kernel_check_true
private theorem batch8226Part012_window39_piece2173 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2173=true := by kernel_check_true
private theorem batch8226Part012_window39_piece2174 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2174=true := by kernel_check_true
private theorem batch8226Part012_window39_piece2175 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2175=true := by kernel_check_true
private theorem batch8226Part012_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 543 = true :=
  (join_windows (step := 48) (j := 543) (join_windows (step := 24) (j := 1086) batch8226Part012_window39_piece2172 batch8226Part012_window39_piece2173) (join_windows (step := 24) (j := 1087) batch8226Part012_window39_piece2174 batch8226Part012_window39_piece2175))
private theorem batch8226Part012_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 40 = true := Projected.grow batch8226Part012_through38 batch8226Part012_window39
private theorem batch8226Part012_window40_piece2176 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2176=true := by kernel_check_true
private theorem batch8226Part012_window40_piece2177 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2177=true := by kernel_check_true
private theorem batch8226Part012_window40_piece2178 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2178=true := by kernel_check_true
private theorem batch8226Part012_window40_piece2179 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2179=true := by kernel_check_true
private theorem batch8226Part012_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 544 = true :=
  (join_windows (step := 48) (j := 544) (join_windows (step := 24) (j := 1088) batch8226Part012_window40_piece2176 batch8226Part012_window40_piece2177) (join_windows (step := 24) (j := 1089) batch8226Part012_window40_piece2178 batch8226Part012_window40_piece2179))
private theorem batch8226Part012_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 41 = true := Projected.grow batch8226Part012_through39 batch8226Part012_window40
private theorem batch8226Part012_window41_piece2180 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2180=true := by kernel_check_true
private theorem batch8226Part012_window41_piece2181 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2181=true := by kernel_check_true
private theorem batch8226Part012_window41_piece2182 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2182=true := by kernel_check_true
private theorem batch8226Part012_window41_piece2183 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2183=true := by kernel_check_true
private theorem batch8226Part012_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 545 = true :=
  (join_windows (step := 48) (j := 545) (join_windows (step := 24) (j := 1090) batch8226Part012_window41_piece2180 batch8226Part012_window41_piece2181) (join_windows (step := 24) (j := 1091) batch8226Part012_window41_piece2182 batch8226Part012_window41_piece2183))
private theorem batch8226Part012_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 42 = true := Projected.grow batch8226Part012_through40 batch8226Part012_window41
theorem batch8226Part012 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 504 42 = true := batch8226Part012_through41

end Levine.BookPair.IntegerChecks
