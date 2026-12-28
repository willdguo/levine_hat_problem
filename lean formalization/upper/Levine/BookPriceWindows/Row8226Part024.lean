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


private theorem batch8226Part024_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 0 = true := rfl
private theorem batch8226Part024_window0_piece4032 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4032=true := by kernel_check_true
private theorem batch8226Part024_window0_piece4033 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4033=true := by kernel_check_true
private theorem batch8226Part024_window0_piece4034 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4034=true := by kernel_check_true
private theorem batch8226Part024_window0_piece4035 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4035=true := by kernel_check_true
private theorem batch8226Part024_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 = true :=
  (join_windows (step := 48) (j := 1008) (join_windows (step := 24) (j := 2016) batch8226Part024_window0_piece4032 batch8226Part024_window0_piece4033) (join_windows (step := 24) (j := 2017) batch8226Part024_window0_piece4034 batch8226Part024_window0_piece4035))
private theorem batch8226Part024_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 1 = true := Projected.grow batch8226Part024_initial batch8226Part024_window0
private theorem batch8226Part024_window1_piece4036 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4036=true := by kernel_check_true
private theorem batch8226Part024_window1_piece4037 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4037=true := by kernel_check_true
private theorem batch8226Part024_window1_piece4038 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4038=true := by kernel_check_true
private theorem batch8226Part024_window1_piece4039 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4039=true := by kernel_check_true
private theorem batch8226Part024_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1009 = true :=
  (join_windows (step := 48) (j := 1009) (join_windows (step := 24) (j := 2018) batch8226Part024_window1_piece4036 batch8226Part024_window1_piece4037) (join_windows (step := 24) (j := 2019) batch8226Part024_window1_piece4038 batch8226Part024_window1_piece4039))
private theorem batch8226Part024_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 2 = true := Projected.grow batch8226Part024_through0 batch8226Part024_window1
private theorem batch8226Part024_window2_piece4040 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4040=true := by kernel_check_true
private theorem batch8226Part024_window2_piece4041 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4041=true := by kernel_check_true
private theorem batch8226Part024_window2_piece4042 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4042=true := by kernel_check_true
private theorem batch8226Part024_window2_piece4043 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4043=true := by kernel_check_true
private theorem batch8226Part024_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1010 = true :=
  (join_windows (step := 48) (j := 1010) (join_windows (step := 24) (j := 2020) batch8226Part024_window2_piece4040 batch8226Part024_window2_piece4041) (join_windows (step := 24) (j := 2021) batch8226Part024_window2_piece4042 batch8226Part024_window2_piece4043))
private theorem batch8226Part024_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 3 = true := Projected.grow batch8226Part024_through1 batch8226Part024_window2
private theorem batch8226Part024_window3_piece4044 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4044=true := by kernel_check_true
private theorem batch8226Part024_window3_piece4045 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4045=true := by kernel_check_true
private theorem batch8226Part024_window3_piece4046 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4046=true := by kernel_check_true
private theorem batch8226Part024_window3_piece4047 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4047=true := by kernel_check_true
private theorem batch8226Part024_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1011 = true :=
  (join_windows (step := 48) (j := 1011) (join_windows (step := 24) (j := 2022) batch8226Part024_window3_piece4044 batch8226Part024_window3_piece4045) (join_windows (step := 24) (j := 2023) batch8226Part024_window3_piece4046 batch8226Part024_window3_piece4047))
private theorem batch8226Part024_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 4 = true := Projected.grow batch8226Part024_through2 batch8226Part024_window3
private theorem batch8226Part024_window4_piece4048 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4048=true := by kernel_check_true
private theorem batch8226Part024_window4_piece4049 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4049=true := by kernel_check_true
private theorem batch8226Part024_window4_piece4050 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4050=true := by kernel_check_true
private theorem batch8226Part024_window4_piece4051 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4051=true := by kernel_check_true
private theorem batch8226Part024_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1012 = true :=
  (join_windows (step := 48) (j := 1012) (join_windows (step := 24) (j := 2024) batch8226Part024_window4_piece4048 batch8226Part024_window4_piece4049) (join_windows (step := 24) (j := 2025) batch8226Part024_window4_piece4050 batch8226Part024_window4_piece4051))
private theorem batch8226Part024_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 5 = true := Projected.grow batch8226Part024_through3 batch8226Part024_window4
private theorem batch8226Part024_window5_piece4052 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4052=true := by kernel_check_true
private theorem batch8226Part024_window5_piece4053 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4053=true := by kernel_check_true
private theorem batch8226Part024_window5_piece4054 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4054=true := by kernel_check_true
private theorem batch8226Part024_window5_piece4055 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4055=true := by kernel_check_true
private theorem batch8226Part024_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1013 = true :=
  (join_windows (step := 48) (j := 1013) (join_windows (step := 24) (j := 2026) batch8226Part024_window5_piece4052 batch8226Part024_window5_piece4053) (join_windows (step := 24) (j := 2027) batch8226Part024_window5_piece4054 batch8226Part024_window5_piece4055))
private theorem batch8226Part024_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 6 = true := Projected.grow batch8226Part024_through4 batch8226Part024_window5
private theorem batch8226Part024_window6_piece4056 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4056=true := by kernel_check_true
private theorem batch8226Part024_window6_piece4057 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4057=true := by kernel_check_true
private theorem batch8226Part024_window6_piece4058 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4058=true := by kernel_check_true
private theorem batch8226Part024_window6_piece4059 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4059=true := by kernel_check_true
private theorem batch8226Part024_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1014 = true :=
  (join_windows (step := 48) (j := 1014) (join_windows (step := 24) (j := 2028) batch8226Part024_window6_piece4056 batch8226Part024_window6_piece4057) (join_windows (step := 24) (j := 2029) batch8226Part024_window6_piece4058 batch8226Part024_window6_piece4059))
private theorem batch8226Part024_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 7 = true := Projected.grow batch8226Part024_through5 batch8226Part024_window6
private theorem batch8226Part024_window7_piece4060 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4060=true := by kernel_check_true
private theorem batch8226Part024_window7_piece4061 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4061=true := by kernel_check_true
private theorem batch8226Part024_window7_piece4062 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4062=true := by kernel_check_true
private theorem batch8226Part024_window7_piece4063 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4063=true := by kernel_check_true
private theorem batch8226Part024_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1015 = true :=
  (join_windows (step := 48) (j := 1015) (join_windows (step := 24) (j := 2030) batch8226Part024_window7_piece4060 batch8226Part024_window7_piece4061) (join_windows (step := 24) (j := 2031) batch8226Part024_window7_piece4062 batch8226Part024_window7_piece4063))
private theorem batch8226Part024_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 8 = true := Projected.grow batch8226Part024_through6 batch8226Part024_window7
private theorem batch8226Part024_window8_piece4064 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4064=true := by kernel_check_true
private theorem batch8226Part024_window8_piece4065 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4065=true := by kernel_check_true
private theorem batch8226Part024_window8_piece4066 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4066=true := by kernel_check_true
private theorem batch8226Part024_window8_piece4067 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4067=true := by kernel_check_true
private theorem batch8226Part024_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1016 = true :=
  (join_windows (step := 48) (j := 1016) (join_windows (step := 24) (j := 2032) batch8226Part024_window8_piece4064 batch8226Part024_window8_piece4065) (join_windows (step := 24) (j := 2033) batch8226Part024_window8_piece4066 batch8226Part024_window8_piece4067))
private theorem batch8226Part024_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 9 = true := Projected.grow batch8226Part024_through7 batch8226Part024_window8
private theorem batch8226Part024_window9_piece4068 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4068=true := by kernel_check_true
private theorem batch8226Part024_window9_piece4069 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4069=true := by kernel_check_true
private theorem batch8226Part024_window9_piece4070 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4070=true := by kernel_check_true
private theorem batch8226Part024_window9_piece4071 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4071=true := by kernel_check_true
private theorem batch8226Part024_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1017 = true :=
  (join_windows (step := 48) (j := 1017) (join_windows (step := 24) (j := 2034) batch8226Part024_window9_piece4068 batch8226Part024_window9_piece4069) (join_windows (step := 24) (j := 2035) batch8226Part024_window9_piece4070 batch8226Part024_window9_piece4071))
private theorem batch8226Part024_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 10 = true := Projected.grow batch8226Part024_through8 batch8226Part024_window9
private theorem batch8226Part024_window10_piece4072 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4072=true := by kernel_check_true
private theorem batch8226Part024_window10_piece4073 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4073=true := by kernel_check_true
private theorem batch8226Part024_window10_piece4074 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4074=true := by kernel_check_true
private theorem batch8226Part024_window10_piece4075 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4075=true := by kernel_check_true
private theorem batch8226Part024_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1018 = true :=
  (join_windows (step := 48) (j := 1018) (join_windows (step := 24) (j := 2036) batch8226Part024_window10_piece4072 batch8226Part024_window10_piece4073) (join_windows (step := 24) (j := 2037) batch8226Part024_window10_piece4074 batch8226Part024_window10_piece4075))
private theorem batch8226Part024_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 11 = true := Projected.grow batch8226Part024_through9 batch8226Part024_window10
private theorem batch8226Part024_window11_piece4076 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4076=true := by kernel_check_true
private theorem batch8226Part024_window11_piece4077 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4077=true := by kernel_check_true
private theorem batch8226Part024_window11_piece4078 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4078=true := by kernel_check_true
private theorem batch8226Part024_window11_piece4079 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4079=true := by kernel_check_true
private theorem batch8226Part024_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1019 = true :=
  (join_windows (step := 48) (j := 1019) (join_windows (step := 24) (j := 2038) batch8226Part024_window11_piece4076 batch8226Part024_window11_piece4077) (join_windows (step := 24) (j := 2039) batch8226Part024_window11_piece4078 batch8226Part024_window11_piece4079))
private theorem batch8226Part024_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 12 = true := Projected.grow batch8226Part024_through10 batch8226Part024_window11
private theorem batch8226Part024_window12_piece4080 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4080=true := by kernel_check_true
private theorem batch8226Part024_window12_piece4081 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4081=true := by kernel_check_true
private theorem batch8226Part024_window12_piece4082 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4082=true := by kernel_check_true
private theorem batch8226Part024_window12_piece4083 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4083=true := by kernel_check_true
private theorem batch8226Part024_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1020 = true :=
  (join_windows (step := 48) (j := 1020) (join_windows (step := 24) (j := 2040) batch8226Part024_window12_piece4080 batch8226Part024_window12_piece4081) (join_windows (step := 24) (j := 2041) batch8226Part024_window12_piece4082 batch8226Part024_window12_piece4083))
private theorem batch8226Part024_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 13 = true := Projected.grow batch8226Part024_through11 batch8226Part024_window12
private theorem batch8226Part024_window13_piece4084 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4084=true := by kernel_check_true
private theorem batch8226Part024_window13_piece4085 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4085=true := by kernel_check_true
private theorem batch8226Part024_window13_piece4086 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4086=true := by kernel_check_true
private theorem batch8226Part024_window13_piece4087 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4087=true := by kernel_check_true
private theorem batch8226Part024_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1021 = true :=
  (join_windows (step := 48) (j := 1021) (join_windows (step := 24) (j := 2042) batch8226Part024_window13_piece4084 batch8226Part024_window13_piece4085) (join_windows (step := 24) (j := 2043) batch8226Part024_window13_piece4086 batch8226Part024_window13_piece4087))
private theorem batch8226Part024_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 14 = true := Projected.grow batch8226Part024_through12 batch8226Part024_window13
private theorem batch8226Part024_window14_piece4088 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4088=true := by kernel_check_true
private theorem batch8226Part024_window14_piece4089 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4089=true := by kernel_check_true
private theorem batch8226Part024_window14_piece4090 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4090=true := by kernel_check_true
private theorem batch8226Part024_window14_piece4091 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4091=true := by kernel_check_true
private theorem batch8226Part024_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1022 = true :=
  (join_windows (step := 48) (j := 1022) (join_windows (step := 24) (j := 2044) batch8226Part024_window14_piece4088 batch8226Part024_window14_piece4089) (join_windows (step := 24) (j := 2045) batch8226Part024_window14_piece4090 batch8226Part024_window14_piece4091))
private theorem batch8226Part024_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 15 = true := Projected.grow batch8226Part024_through13 batch8226Part024_window14
private theorem batch8226Part024_window15_piece4092 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4092=true := by kernel_check_true
private theorem batch8226Part024_window15_piece4093 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4093=true := by kernel_check_true
private theorem batch8226Part024_window15_piece4094 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4094=true := by kernel_check_true
private theorem batch8226Part024_window15_piece4095 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4095=true := by kernel_check_true
private theorem batch8226Part024_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1023 = true :=
  (join_windows (step := 48) (j := 1023) (join_windows (step := 24) (j := 2046) batch8226Part024_window15_piece4092 batch8226Part024_window15_piece4093) (join_windows (step := 24) (j := 2047) batch8226Part024_window15_piece4094 batch8226Part024_window15_piece4095))
private theorem batch8226Part024_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 16 = true := Projected.grow batch8226Part024_through14 batch8226Part024_window15
private theorem batch8226Part024_window16_piece4096 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4096=true := by kernel_check_true
private theorem batch8226Part024_window16_piece4097 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4097=true := by kernel_check_true
private theorem batch8226Part024_window16_piece4098 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4098=true := by kernel_check_true
private theorem batch8226Part024_window16_piece4099 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4099=true := by kernel_check_true
private theorem batch8226Part024_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1024 = true :=
  (join_windows (step := 48) (j := 1024) (join_windows (step := 24) (j := 2048) batch8226Part024_window16_piece4096 batch8226Part024_window16_piece4097) (join_windows (step := 24) (j := 2049) batch8226Part024_window16_piece4098 batch8226Part024_window16_piece4099))
private theorem batch8226Part024_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 17 = true := Projected.grow batch8226Part024_through15 batch8226Part024_window16
private theorem batch8226Part024_window17_piece4100 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4100=true := by kernel_check_true
private theorem batch8226Part024_window17_piece4101 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4101=true := by kernel_check_true
private theorem batch8226Part024_window17_piece4102 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4102=true := by kernel_check_true
private theorem batch8226Part024_window17_piece4103 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4103=true := by kernel_check_true
private theorem batch8226Part024_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1025 = true :=
  (join_windows (step := 48) (j := 1025) (join_windows (step := 24) (j := 2050) batch8226Part024_window17_piece4100 batch8226Part024_window17_piece4101) (join_windows (step := 24) (j := 2051) batch8226Part024_window17_piece4102 batch8226Part024_window17_piece4103))
private theorem batch8226Part024_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 18 = true := Projected.grow batch8226Part024_through16 batch8226Part024_window17
private theorem batch8226Part024_window18_piece4104 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4104=true := by kernel_check_true
private theorem batch8226Part024_window18_piece4105 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4105=true := by kernel_check_true
private theorem batch8226Part024_window18_piece4106 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4106=true := by kernel_check_true
private theorem batch8226Part024_window18_piece4107 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4107=true := by kernel_check_true
private theorem batch8226Part024_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1026 = true :=
  (join_windows (step := 48) (j := 1026) (join_windows (step := 24) (j := 2052) batch8226Part024_window18_piece4104 batch8226Part024_window18_piece4105) (join_windows (step := 24) (j := 2053) batch8226Part024_window18_piece4106 batch8226Part024_window18_piece4107))
private theorem batch8226Part024_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 19 = true := Projected.grow batch8226Part024_through17 batch8226Part024_window18
private theorem batch8226Part024_window19_piece4108 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4108=true := by kernel_check_true
private theorem batch8226Part024_window19_piece4109 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4109=true := by kernel_check_true
private theorem batch8226Part024_window19_piece4110 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4110=true := by kernel_check_true
private theorem batch8226Part024_window19_piece4111 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4111=true := by kernel_check_true
private theorem batch8226Part024_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1027 = true :=
  (join_windows (step := 48) (j := 1027) (join_windows (step := 24) (j := 2054) batch8226Part024_window19_piece4108 batch8226Part024_window19_piece4109) (join_windows (step := 24) (j := 2055) batch8226Part024_window19_piece4110 batch8226Part024_window19_piece4111))
private theorem batch8226Part024_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 20 = true := Projected.grow batch8226Part024_through18 batch8226Part024_window19
private theorem batch8226Part024_window20_piece4112 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4112=true := by kernel_check_true
private theorem batch8226Part024_window20_piece4113 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4113=true := by kernel_check_true
private theorem batch8226Part024_window20_piece4114 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4114=true := by kernel_check_true
private theorem batch8226Part024_window20_piece4115 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4115=true := by kernel_check_true
private theorem batch8226Part024_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1028 = true :=
  (join_windows (step := 48) (j := 1028) (join_windows (step := 24) (j := 2056) batch8226Part024_window20_piece4112 batch8226Part024_window20_piece4113) (join_windows (step := 24) (j := 2057) batch8226Part024_window20_piece4114 batch8226Part024_window20_piece4115))
private theorem batch8226Part024_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 21 = true := Projected.grow batch8226Part024_through19 batch8226Part024_window20
private theorem batch8226Part024_window21_piece4116 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4116=true := by kernel_check_true
private theorem batch8226Part024_window21_piece4117 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4117=true := by kernel_check_true
private theorem batch8226Part024_window21_piece4118 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4118=true := by kernel_check_true
private theorem batch8226Part024_window21_piece4119 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4119=true := by kernel_check_true
private theorem batch8226Part024_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1029 = true :=
  (join_windows (step := 48) (j := 1029) (join_windows (step := 24) (j := 2058) batch8226Part024_window21_piece4116 batch8226Part024_window21_piece4117) (join_windows (step := 24) (j := 2059) batch8226Part024_window21_piece4118 batch8226Part024_window21_piece4119))
private theorem batch8226Part024_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 22 = true := Projected.grow batch8226Part024_through20 batch8226Part024_window21
private theorem batch8226Part024_window22_piece4120 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4120=true := by kernel_check_true
private theorem batch8226Part024_window22_piece4121 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4121=true := by kernel_check_true
private theorem batch8226Part024_window22_piece4122 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4122=true := by kernel_check_true
private theorem batch8226Part024_window22_piece4123 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4123=true := by kernel_check_true
private theorem batch8226Part024_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1030 = true :=
  (join_windows (step := 48) (j := 1030) (join_windows (step := 24) (j := 2060) batch8226Part024_window22_piece4120 batch8226Part024_window22_piece4121) (join_windows (step := 24) (j := 2061) batch8226Part024_window22_piece4122 batch8226Part024_window22_piece4123))
private theorem batch8226Part024_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 23 = true := Projected.grow batch8226Part024_through21 batch8226Part024_window22
private theorem batch8226Part024_window23_piece4124 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4124=true := by kernel_check_true
private theorem batch8226Part024_window23_piece4125 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4125=true := by kernel_check_true
private theorem batch8226Part024_window23_piece4126 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4126=true := by kernel_check_true
private theorem batch8226Part024_window23_piece4127 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4127=true := by kernel_check_true
private theorem batch8226Part024_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1031 = true :=
  (join_windows (step := 48) (j := 1031) (join_windows (step := 24) (j := 2062) batch8226Part024_window23_piece4124 batch8226Part024_window23_piece4125) (join_windows (step := 24) (j := 2063) batch8226Part024_window23_piece4126 batch8226Part024_window23_piece4127))
private theorem batch8226Part024_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 24 = true := Projected.grow batch8226Part024_through22 batch8226Part024_window23
private theorem batch8226Part024_window24_piece4128 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4128=true := by kernel_check_true
private theorem batch8226Part024_window24_piece4129 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4129=true := by kernel_check_true
private theorem batch8226Part024_window24_piece4130 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4130=true := by kernel_check_true
private theorem batch8226Part024_window24_piece4131 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4131=true := by kernel_check_true
private theorem batch8226Part024_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1032 = true :=
  (join_windows (step := 48) (j := 1032) (join_windows (step := 24) (j := 2064) batch8226Part024_window24_piece4128 batch8226Part024_window24_piece4129) (join_windows (step := 24) (j := 2065) batch8226Part024_window24_piece4130 batch8226Part024_window24_piece4131))
private theorem batch8226Part024_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 25 = true := Projected.grow batch8226Part024_through23 batch8226Part024_window24
private theorem batch8226Part024_window25_piece4132 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4132=true := by kernel_check_true
private theorem batch8226Part024_window25_piece4133 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4133=true := by kernel_check_true
private theorem batch8226Part024_window25_piece4134 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4134=true := by kernel_check_true
private theorem batch8226Part024_window25_piece4135 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4135=true := by kernel_check_true
private theorem batch8226Part024_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1033 = true :=
  (join_windows (step := 48) (j := 1033) (join_windows (step := 24) (j := 2066) batch8226Part024_window25_piece4132 batch8226Part024_window25_piece4133) (join_windows (step := 24) (j := 2067) batch8226Part024_window25_piece4134 batch8226Part024_window25_piece4135))
private theorem batch8226Part024_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 26 = true := Projected.grow batch8226Part024_through24 batch8226Part024_window25
private theorem batch8226Part024_window26_piece4136 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4136=true := by kernel_check_true
private theorem batch8226Part024_window26_piece4137 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4137=true := by kernel_check_true
private theorem batch8226Part024_window26_piece4138 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4138=true := by kernel_check_true
private theorem batch8226Part024_window26_piece4139 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4139=true := by kernel_check_true
private theorem batch8226Part024_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1034 = true :=
  (join_windows (step := 48) (j := 1034) (join_windows (step := 24) (j := 2068) batch8226Part024_window26_piece4136 batch8226Part024_window26_piece4137) (join_windows (step := 24) (j := 2069) batch8226Part024_window26_piece4138 batch8226Part024_window26_piece4139))
private theorem batch8226Part024_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 27 = true := Projected.grow batch8226Part024_through25 batch8226Part024_window26
private theorem batch8226Part024_window27_piece4140 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4140=true := by kernel_check_true
private theorem batch8226Part024_window27_piece4141 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4141=true := by kernel_check_true
private theorem batch8226Part024_window27_piece4142 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4142=true := by kernel_check_true
private theorem batch8226Part024_window27_piece4143 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4143=true := by kernel_check_true
private theorem batch8226Part024_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1035 = true :=
  (join_windows (step := 48) (j := 1035) (join_windows (step := 24) (j := 2070) batch8226Part024_window27_piece4140 batch8226Part024_window27_piece4141) (join_windows (step := 24) (j := 2071) batch8226Part024_window27_piece4142 batch8226Part024_window27_piece4143))
private theorem batch8226Part024_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 28 = true := Projected.grow batch8226Part024_through26 batch8226Part024_window27
private theorem batch8226Part024_window28_piece4144 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4144=true := by kernel_check_true
private theorem batch8226Part024_window28_piece4145 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4145=true := by kernel_check_true
private theorem batch8226Part024_window28_piece4146 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4146=true := by kernel_check_true
private theorem batch8226Part024_window28_piece4147 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4147=true := by kernel_check_true
private theorem batch8226Part024_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1036 = true :=
  (join_windows (step := 48) (j := 1036) (join_windows (step := 24) (j := 2072) batch8226Part024_window28_piece4144 batch8226Part024_window28_piece4145) (join_windows (step := 24) (j := 2073) batch8226Part024_window28_piece4146 batch8226Part024_window28_piece4147))
private theorem batch8226Part024_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 29 = true := Projected.grow batch8226Part024_through27 batch8226Part024_window28
private theorem batch8226Part024_window29_piece4148 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4148=true := by kernel_check_true
private theorem batch8226Part024_window29_piece4149 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4149=true := by kernel_check_true
private theorem batch8226Part024_window29_piece4150 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4150=true := by kernel_check_true
private theorem batch8226Part024_window29_piece4151 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4151=true := by kernel_check_true
private theorem batch8226Part024_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1037 = true :=
  (join_windows (step := 48) (j := 1037) (join_windows (step := 24) (j := 2074) batch8226Part024_window29_piece4148 batch8226Part024_window29_piece4149) (join_windows (step := 24) (j := 2075) batch8226Part024_window29_piece4150 batch8226Part024_window29_piece4151))
private theorem batch8226Part024_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 30 = true := Projected.grow batch8226Part024_through28 batch8226Part024_window29
private theorem batch8226Part024_window30_piece4152 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4152=true := by kernel_check_true
private theorem batch8226Part024_window30_piece4153 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4153=true := by kernel_check_true
private theorem batch8226Part024_window30_piece4154 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4154=true := by kernel_check_true
private theorem batch8226Part024_window30_piece4155 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4155=true := by kernel_check_true
private theorem batch8226Part024_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1038 = true :=
  (join_windows (step := 48) (j := 1038) (join_windows (step := 24) (j := 2076) batch8226Part024_window30_piece4152 batch8226Part024_window30_piece4153) (join_windows (step := 24) (j := 2077) batch8226Part024_window30_piece4154 batch8226Part024_window30_piece4155))
private theorem batch8226Part024_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 31 = true := Projected.grow batch8226Part024_through29 batch8226Part024_window30
private theorem batch8226Part024_window31_piece4156 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4156=true := by kernel_check_true
private theorem batch8226Part024_window31_piece4157 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4157=true := by kernel_check_true
private theorem batch8226Part024_window31_piece4158 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4158=true := by kernel_check_true
private theorem batch8226Part024_window31_piece4159 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4159=true := by kernel_check_true
private theorem batch8226Part024_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1039 = true :=
  (join_windows (step := 48) (j := 1039) (join_windows (step := 24) (j := 2078) batch8226Part024_window31_piece4156 batch8226Part024_window31_piece4157) (join_windows (step := 24) (j := 2079) batch8226Part024_window31_piece4158 batch8226Part024_window31_piece4159))
private theorem batch8226Part024_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 32 = true := Projected.grow batch8226Part024_through30 batch8226Part024_window31
private theorem batch8226Part024_window32_piece4160 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4160=true := by kernel_check_true
private theorem batch8226Part024_window32_piece4161 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4161=true := by kernel_check_true
private theorem batch8226Part024_window32_piece4162 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4162=true := by kernel_check_true
private theorem batch8226Part024_window32_piece4163 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4163=true := by kernel_check_true
private theorem batch8226Part024_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1040 = true :=
  (join_windows (step := 48) (j := 1040) (join_windows (step := 24) (j := 2080) batch8226Part024_window32_piece4160 batch8226Part024_window32_piece4161) (join_windows (step := 24) (j := 2081) batch8226Part024_window32_piece4162 batch8226Part024_window32_piece4163))
private theorem batch8226Part024_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 33 = true := Projected.grow batch8226Part024_through31 batch8226Part024_window32
private theorem batch8226Part024_window33_piece4164 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4164=true := by kernel_check_true
private theorem batch8226Part024_window33_piece4165 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4165=true := by kernel_check_true
private theorem batch8226Part024_window33_piece4166 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4166=true := by kernel_check_true
private theorem batch8226Part024_window33_piece4167 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4167=true := by kernel_check_true
private theorem batch8226Part024_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1041 = true :=
  (join_windows (step := 48) (j := 1041) (join_windows (step := 24) (j := 2082) batch8226Part024_window33_piece4164 batch8226Part024_window33_piece4165) (join_windows (step := 24) (j := 2083) batch8226Part024_window33_piece4166 batch8226Part024_window33_piece4167))
private theorem batch8226Part024_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 34 = true := Projected.grow batch8226Part024_through32 batch8226Part024_window33
private theorem batch8226Part024_window34_piece4168 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4168=true := by kernel_check_true
private theorem batch8226Part024_window34_piece4169 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4169=true := by kernel_check_true
private theorem batch8226Part024_window34_piece4170 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4170=true := by kernel_check_true
private theorem batch8226Part024_window34_piece4171 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4171=true := by kernel_check_true
private theorem batch8226Part024_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1042 = true :=
  (join_windows (step := 48) (j := 1042) (join_windows (step := 24) (j := 2084) batch8226Part024_window34_piece4168 batch8226Part024_window34_piece4169) (join_windows (step := 24) (j := 2085) batch8226Part024_window34_piece4170 batch8226Part024_window34_piece4171))
private theorem batch8226Part024_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 35 = true := Projected.grow batch8226Part024_through33 batch8226Part024_window34
private theorem batch8226Part024_window35_piece4172 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4172=true := by kernel_check_true
private theorem batch8226Part024_window35_piece4173 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4173=true := by kernel_check_true
private theorem batch8226Part024_window35_piece4174 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4174=true := by kernel_check_true
private theorem batch8226Part024_window35_piece4175 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4175=true := by kernel_check_true
private theorem batch8226Part024_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1043 = true :=
  (join_windows (step := 48) (j := 1043) (join_windows (step := 24) (j := 2086) batch8226Part024_window35_piece4172 batch8226Part024_window35_piece4173) (join_windows (step := 24) (j := 2087) batch8226Part024_window35_piece4174 batch8226Part024_window35_piece4175))
private theorem batch8226Part024_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 36 = true := Projected.grow batch8226Part024_through34 batch8226Part024_window35
private theorem batch8226Part024_window36_piece4176 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4176=true := by kernel_check_true
private theorem batch8226Part024_window36_piece4177 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4177=true := by kernel_check_true
private theorem batch8226Part024_window36_piece4178 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4178=true := by kernel_check_true
private theorem batch8226Part024_window36_piece4179 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4179=true := by kernel_check_true
private theorem batch8226Part024_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1044 = true :=
  (join_windows (step := 48) (j := 1044) (join_windows (step := 24) (j := 2088) batch8226Part024_window36_piece4176 batch8226Part024_window36_piece4177) (join_windows (step := 24) (j := 2089) batch8226Part024_window36_piece4178 batch8226Part024_window36_piece4179))
private theorem batch8226Part024_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 37 = true := Projected.grow batch8226Part024_through35 batch8226Part024_window36
private theorem batch8226Part024_window37_piece4180 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4180=true := by kernel_check_true
private theorem batch8226Part024_window37_piece4181 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4181=true := by kernel_check_true
private theorem batch8226Part024_window37_piece4182 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4182=true := by kernel_check_true
private theorem batch8226Part024_window37_piece4183 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4183=true := by kernel_check_true
private theorem batch8226Part024_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1045 = true :=
  (join_windows (step := 48) (j := 1045) (join_windows (step := 24) (j := 2090) batch8226Part024_window37_piece4180 batch8226Part024_window37_piece4181) (join_windows (step := 24) (j := 2091) batch8226Part024_window37_piece4182 batch8226Part024_window37_piece4183))
private theorem batch8226Part024_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 38 = true := Projected.grow batch8226Part024_through36 batch8226Part024_window37
private theorem batch8226Part024_window38_piece4184 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4184=true := by kernel_check_true
private theorem batch8226Part024_window38_piece4185 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4185=true := by kernel_check_true
private theorem batch8226Part024_window38_piece4186 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4186=true := by kernel_check_true
private theorem batch8226Part024_window38_piece4187 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4187=true := by kernel_check_true
private theorem batch8226Part024_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1046 = true :=
  (join_windows (step := 48) (j := 1046) (join_windows (step := 24) (j := 2092) batch8226Part024_window38_piece4184 batch8226Part024_window38_piece4185) (join_windows (step := 24) (j := 2093) batch8226Part024_window38_piece4186 batch8226Part024_window38_piece4187))
private theorem batch8226Part024_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 39 = true := Projected.grow batch8226Part024_through37 batch8226Part024_window38
private theorem batch8226Part024_window39_piece4188 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4188=true := by kernel_check_true
private theorem batch8226Part024_window39_piece4189 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4189=true := by kernel_check_true
private theorem batch8226Part024_window39_piece4190 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4190=true := by kernel_check_true
private theorem batch8226Part024_window39_piece4191 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4191=true := by kernel_check_true
private theorem batch8226Part024_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1047 = true :=
  (join_windows (step := 48) (j := 1047) (join_windows (step := 24) (j := 2094) batch8226Part024_window39_piece4188 batch8226Part024_window39_piece4189) (join_windows (step := 24) (j := 2095) batch8226Part024_window39_piece4190 batch8226Part024_window39_piece4191))
private theorem batch8226Part024_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 40 = true := Projected.grow batch8226Part024_through38 batch8226Part024_window39
private theorem batch8226Part024_window40_piece4192 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4192=true := by kernel_check_true
private theorem batch8226Part024_window40_piece4193 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4193=true := by kernel_check_true
private theorem batch8226Part024_window40_piece4194 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4194=true := by kernel_check_true
private theorem batch8226Part024_window40_piece4195 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4195=true := by kernel_check_true
private theorem batch8226Part024_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1048 = true :=
  (join_windows (step := 48) (j := 1048) (join_windows (step := 24) (j := 2096) batch8226Part024_window40_piece4192 batch8226Part024_window40_piece4193) (join_windows (step := 24) (j := 2097) batch8226Part024_window40_piece4194 batch8226Part024_window40_piece4195))
private theorem batch8226Part024_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 41 = true := Projected.grow batch8226Part024_through39 batch8226Part024_window40
private theorem batch8226Part024_window41_piece4196 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4196=true := by kernel_check_true
private theorem batch8226Part024_window41_piece4197 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4197=true := by kernel_check_true
private theorem batch8226Part024_window41_piece4198 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4198=true := by kernel_check_true
private theorem batch8226Part024_window41_piece4199 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4199=true := by kernel_check_true
private theorem batch8226Part024_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1049 = true :=
  (join_windows (step := 48) (j := 1049) (join_windows (step := 24) (j := 2098) batch8226Part024_window41_piece4196 batch8226Part024_window41_piece4197) (join_windows (step := 24) (j := 2099) batch8226Part024_window41_piece4198 batch8226Part024_window41_piece4199))
private theorem batch8226Part024_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 42 = true := Projected.grow batch8226Part024_through40 batch8226Part024_window41
theorem batch8226Part024 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1008 42 = true := batch8226Part024_through41

end Levine.BookPair.IntegerChecks
