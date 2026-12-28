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


private theorem batch8226Part022_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 0 = true := rfl
private theorem batch8226Part022_window0_piece3696 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3696=true := by kernel_check_true
private theorem batch8226Part022_window0_piece3697 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3697=true := by kernel_check_true
private theorem batch8226Part022_window0_piece3698 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3698=true := by kernel_check_true
private theorem batch8226Part022_window0_piece3699 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3699=true := by kernel_check_true
private theorem batch8226Part022_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 = true :=
  (join_windows (step := 48) (j := 924) (join_windows (step := 24) (j := 1848) batch8226Part022_window0_piece3696 batch8226Part022_window0_piece3697) (join_windows (step := 24) (j := 1849) batch8226Part022_window0_piece3698 batch8226Part022_window0_piece3699))
private theorem batch8226Part022_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 1 = true := Projected.grow batch8226Part022_initial batch8226Part022_window0
private theorem batch8226Part022_window1_piece3700 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3700=true := by kernel_check_true
private theorem batch8226Part022_window1_piece3701 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3701=true := by kernel_check_true
private theorem batch8226Part022_window1_piece3702 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3702=true := by kernel_check_true
private theorem batch8226Part022_window1_piece3703 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3703=true := by kernel_check_true
private theorem batch8226Part022_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 925 = true :=
  (join_windows (step := 48) (j := 925) (join_windows (step := 24) (j := 1850) batch8226Part022_window1_piece3700 batch8226Part022_window1_piece3701) (join_windows (step := 24) (j := 1851) batch8226Part022_window1_piece3702 batch8226Part022_window1_piece3703))
private theorem batch8226Part022_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 2 = true := Projected.grow batch8226Part022_through0 batch8226Part022_window1
private theorem batch8226Part022_window2_piece3704 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3704=true := by kernel_check_true
private theorem batch8226Part022_window2_piece3705 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3705=true := by kernel_check_true
private theorem batch8226Part022_window2_piece3706 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3706=true := by kernel_check_true
private theorem batch8226Part022_window2_piece3707 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3707=true := by kernel_check_true
private theorem batch8226Part022_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 926 = true :=
  (join_windows (step := 48) (j := 926) (join_windows (step := 24) (j := 1852) batch8226Part022_window2_piece3704 batch8226Part022_window2_piece3705) (join_windows (step := 24) (j := 1853) batch8226Part022_window2_piece3706 batch8226Part022_window2_piece3707))
private theorem batch8226Part022_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 3 = true := Projected.grow batch8226Part022_through1 batch8226Part022_window2
private theorem batch8226Part022_window3_piece3708 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3708=true := by kernel_check_true
private theorem batch8226Part022_window3_piece3709 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3709=true := by kernel_check_true
private theorem batch8226Part022_window3_piece3710 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3710=true := by kernel_check_true
private theorem batch8226Part022_window3_piece3711 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3711=true := by kernel_check_true
private theorem batch8226Part022_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 927 = true :=
  (join_windows (step := 48) (j := 927) (join_windows (step := 24) (j := 1854) batch8226Part022_window3_piece3708 batch8226Part022_window3_piece3709) (join_windows (step := 24) (j := 1855) batch8226Part022_window3_piece3710 batch8226Part022_window3_piece3711))
private theorem batch8226Part022_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 4 = true := Projected.grow batch8226Part022_through2 batch8226Part022_window3
private theorem batch8226Part022_window4_piece3712 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3712=true := by kernel_check_true
private theorem batch8226Part022_window4_piece3713 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3713=true := by kernel_check_true
private theorem batch8226Part022_window4_piece3714 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3714=true := by kernel_check_true
private theorem batch8226Part022_window4_piece3715 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3715=true := by kernel_check_true
private theorem batch8226Part022_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 928 = true :=
  (join_windows (step := 48) (j := 928) (join_windows (step := 24) (j := 1856) batch8226Part022_window4_piece3712 batch8226Part022_window4_piece3713) (join_windows (step := 24) (j := 1857) batch8226Part022_window4_piece3714 batch8226Part022_window4_piece3715))
private theorem batch8226Part022_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 5 = true := Projected.grow batch8226Part022_through3 batch8226Part022_window4
private theorem batch8226Part022_window5_piece3716 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3716=true := by kernel_check_true
private theorem batch8226Part022_window5_piece3717 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3717=true := by kernel_check_true
private theorem batch8226Part022_window5_piece3718 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3718=true := by kernel_check_true
private theorem batch8226Part022_window5_piece3719 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3719=true := by kernel_check_true
private theorem batch8226Part022_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 929 = true :=
  (join_windows (step := 48) (j := 929) (join_windows (step := 24) (j := 1858) batch8226Part022_window5_piece3716 batch8226Part022_window5_piece3717) (join_windows (step := 24) (j := 1859) batch8226Part022_window5_piece3718 batch8226Part022_window5_piece3719))
private theorem batch8226Part022_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 6 = true := Projected.grow batch8226Part022_through4 batch8226Part022_window5
private theorem batch8226Part022_window6_piece3720 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3720=true := by kernel_check_true
private theorem batch8226Part022_window6_piece3721 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3721=true := by kernel_check_true
private theorem batch8226Part022_window6_piece3722 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3722=true := by kernel_check_true
private theorem batch8226Part022_window6_piece3723 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3723=true := by kernel_check_true
private theorem batch8226Part022_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 930 = true :=
  (join_windows (step := 48) (j := 930) (join_windows (step := 24) (j := 1860) batch8226Part022_window6_piece3720 batch8226Part022_window6_piece3721) (join_windows (step := 24) (j := 1861) batch8226Part022_window6_piece3722 batch8226Part022_window6_piece3723))
private theorem batch8226Part022_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 7 = true := Projected.grow batch8226Part022_through5 batch8226Part022_window6
private theorem batch8226Part022_window7_piece3724 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3724=true := by kernel_check_true
private theorem batch8226Part022_window7_piece3725 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3725=true := by kernel_check_true
private theorem batch8226Part022_window7_piece3726 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3726=true := by kernel_check_true
private theorem batch8226Part022_window7_piece3727 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3727=true := by kernel_check_true
private theorem batch8226Part022_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 931 = true :=
  (join_windows (step := 48) (j := 931) (join_windows (step := 24) (j := 1862) batch8226Part022_window7_piece3724 batch8226Part022_window7_piece3725) (join_windows (step := 24) (j := 1863) batch8226Part022_window7_piece3726 batch8226Part022_window7_piece3727))
private theorem batch8226Part022_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 8 = true := Projected.grow batch8226Part022_through6 batch8226Part022_window7
private theorem batch8226Part022_window8_piece3728 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3728=true := by kernel_check_true
private theorem batch8226Part022_window8_piece3729 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3729=true := by kernel_check_true
private theorem batch8226Part022_window8_piece3730 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3730=true := by kernel_check_true
private theorem batch8226Part022_window8_piece3731 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3731=true := by kernel_check_true
private theorem batch8226Part022_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 932 = true :=
  (join_windows (step := 48) (j := 932) (join_windows (step := 24) (j := 1864) batch8226Part022_window8_piece3728 batch8226Part022_window8_piece3729) (join_windows (step := 24) (j := 1865) batch8226Part022_window8_piece3730 batch8226Part022_window8_piece3731))
private theorem batch8226Part022_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 9 = true := Projected.grow batch8226Part022_through7 batch8226Part022_window8
private theorem batch8226Part022_window9_piece3732 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3732=true := by kernel_check_true
private theorem batch8226Part022_window9_piece3733 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3733=true := by kernel_check_true
private theorem batch8226Part022_window9_piece3734 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3734=true := by kernel_check_true
private theorem batch8226Part022_window9_piece3735 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3735=true := by kernel_check_true
private theorem batch8226Part022_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 933 = true :=
  (join_windows (step := 48) (j := 933) (join_windows (step := 24) (j := 1866) batch8226Part022_window9_piece3732 batch8226Part022_window9_piece3733) (join_windows (step := 24) (j := 1867) batch8226Part022_window9_piece3734 batch8226Part022_window9_piece3735))
private theorem batch8226Part022_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 10 = true := Projected.grow batch8226Part022_through8 batch8226Part022_window9
private theorem batch8226Part022_window10_piece3736 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3736=true := by kernel_check_true
private theorem batch8226Part022_window10_piece3737 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3737=true := by kernel_check_true
private theorem batch8226Part022_window10_piece3738 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3738=true := by kernel_check_true
private theorem batch8226Part022_window10_piece3739 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3739=true := by kernel_check_true
private theorem batch8226Part022_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 934 = true :=
  (join_windows (step := 48) (j := 934) (join_windows (step := 24) (j := 1868) batch8226Part022_window10_piece3736 batch8226Part022_window10_piece3737) (join_windows (step := 24) (j := 1869) batch8226Part022_window10_piece3738 batch8226Part022_window10_piece3739))
private theorem batch8226Part022_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 11 = true := Projected.grow batch8226Part022_through9 batch8226Part022_window10
private theorem batch8226Part022_window11_piece3740 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3740=true := by kernel_check_true
private theorem batch8226Part022_window11_piece3741 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3741=true := by kernel_check_true
private theorem batch8226Part022_window11_piece3742 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3742=true := by kernel_check_true
private theorem batch8226Part022_window11_piece3743 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3743=true := by kernel_check_true
private theorem batch8226Part022_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 935 = true :=
  (join_windows (step := 48) (j := 935) (join_windows (step := 24) (j := 1870) batch8226Part022_window11_piece3740 batch8226Part022_window11_piece3741) (join_windows (step := 24) (j := 1871) batch8226Part022_window11_piece3742 batch8226Part022_window11_piece3743))
private theorem batch8226Part022_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 12 = true := Projected.grow batch8226Part022_through10 batch8226Part022_window11
private theorem batch8226Part022_window12_piece3744 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3744=true := by kernel_check_true
private theorem batch8226Part022_window12_piece3745 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3745=true := by kernel_check_true
private theorem batch8226Part022_window12_piece3746 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3746=true := by kernel_check_true
private theorem batch8226Part022_window12_piece3747 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3747=true := by kernel_check_true
private theorem batch8226Part022_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 936 = true :=
  (join_windows (step := 48) (j := 936) (join_windows (step := 24) (j := 1872) batch8226Part022_window12_piece3744 batch8226Part022_window12_piece3745) (join_windows (step := 24) (j := 1873) batch8226Part022_window12_piece3746 batch8226Part022_window12_piece3747))
private theorem batch8226Part022_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 13 = true := Projected.grow batch8226Part022_through11 batch8226Part022_window12
private theorem batch8226Part022_window13_piece3748 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3748=true := by kernel_check_true
private theorem batch8226Part022_window13_piece3749 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3749=true := by kernel_check_true
private theorem batch8226Part022_window13_piece3750 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3750=true := by kernel_check_true
private theorem batch8226Part022_window13_piece3751 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3751=true := by kernel_check_true
private theorem batch8226Part022_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 937 = true :=
  (join_windows (step := 48) (j := 937) (join_windows (step := 24) (j := 1874) batch8226Part022_window13_piece3748 batch8226Part022_window13_piece3749) (join_windows (step := 24) (j := 1875) batch8226Part022_window13_piece3750 batch8226Part022_window13_piece3751))
private theorem batch8226Part022_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 14 = true := Projected.grow batch8226Part022_through12 batch8226Part022_window13
private theorem batch8226Part022_window14_piece3752 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3752=true := by kernel_check_true
private theorem batch8226Part022_window14_piece3753 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3753=true := by kernel_check_true
private theorem batch8226Part022_window14_piece3754 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3754=true := by kernel_check_true
private theorem batch8226Part022_window14_piece3755 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3755=true := by kernel_check_true
private theorem batch8226Part022_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 938 = true :=
  (join_windows (step := 48) (j := 938) (join_windows (step := 24) (j := 1876) batch8226Part022_window14_piece3752 batch8226Part022_window14_piece3753) (join_windows (step := 24) (j := 1877) batch8226Part022_window14_piece3754 batch8226Part022_window14_piece3755))
private theorem batch8226Part022_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 15 = true := Projected.grow batch8226Part022_through13 batch8226Part022_window14
private theorem batch8226Part022_window15_piece3756 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3756=true := by kernel_check_true
private theorem batch8226Part022_window15_piece3757 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3757=true := by kernel_check_true
private theorem batch8226Part022_window15_piece3758 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3758=true := by kernel_check_true
private theorem batch8226Part022_window15_piece3759 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3759=true := by kernel_check_true
private theorem batch8226Part022_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 939 = true :=
  (join_windows (step := 48) (j := 939) (join_windows (step := 24) (j := 1878) batch8226Part022_window15_piece3756 batch8226Part022_window15_piece3757) (join_windows (step := 24) (j := 1879) batch8226Part022_window15_piece3758 batch8226Part022_window15_piece3759))
private theorem batch8226Part022_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 16 = true := Projected.grow batch8226Part022_through14 batch8226Part022_window15
private theorem batch8226Part022_window16_piece3760 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3760=true := by kernel_check_true
private theorem batch8226Part022_window16_piece3761 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3761=true := by kernel_check_true
private theorem batch8226Part022_window16_piece3762 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3762=true := by kernel_check_true
private theorem batch8226Part022_window16_piece3763 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3763=true := by kernel_check_true
private theorem batch8226Part022_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 940 = true :=
  (join_windows (step := 48) (j := 940) (join_windows (step := 24) (j := 1880) batch8226Part022_window16_piece3760 batch8226Part022_window16_piece3761) (join_windows (step := 24) (j := 1881) batch8226Part022_window16_piece3762 batch8226Part022_window16_piece3763))
private theorem batch8226Part022_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 17 = true := Projected.grow batch8226Part022_through15 batch8226Part022_window16
private theorem batch8226Part022_window17_piece3764 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3764=true := by kernel_check_true
private theorem batch8226Part022_window17_piece3765 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3765=true := by kernel_check_true
private theorem batch8226Part022_window17_piece3766 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3766=true := by kernel_check_true
private theorem batch8226Part022_window17_piece3767 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3767=true := by kernel_check_true
private theorem batch8226Part022_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 941 = true :=
  (join_windows (step := 48) (j := 941) (join_windows (step := 24) (j := 1882) batch8226Part022_window17_piece3764 batch8226Part022_window17_piece3765) (join_windows (step := 24) (j := 1883) batch8226Part022_window17_piece3766 batch8226Part022_window17_piece3767))
private theorem batch8226Part022_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 18 = true := Projected.grow batch8226Part022_through16 batch8226Part022_window17
private theorem batch8226Part022_window18_piece3768 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3768=true := by kernel_check_true
private theorem batch8226Part022_window18_piece3769 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3769=true := by kernel_check_true
private theorem batch8226Part022_window18_piece3770 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3770=true := by kernel_check_true
private theorem batch8226Part022_window18_piece3771 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3771=true := by kernel_check_true
private theorem batch8226Part022_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 942 = true :=
  (join_windows (step := 48) (j := 942) (join_windows (step := 24) (j := 1884) batch8226Part022_window18_piece3768 batch8226Part022_window18_piece3769) (join_windows (step := 24) (j := 1885) batch8226Part022_window18_piece3770 batch8226Part022_window18_piece3771))
private theorem batch8226Part022_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 19 = true := Projected.grow batch8226Part022_through17 batch8226Part022_window18
private theorem batch8226Part022_window19_piece3772 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3772=true := by kernel_check_true
private theorem batch8226Part022_window19_piece3773 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3773=true := by kernel_check_true
private theorem batch8226Part022_window19_piece3774 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3774=true := by kernel_check_true
private theorem batch8226Part022_window19_piece3775 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3775=true := by kernel_check_true
private theorem batch8226Part022_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 943 = true :=
  (join_windows (step := 48) (j := 943) (join_windows (step := 24) (j := 1886) batch8226Part022_window19_piece3772 batch8226Part022_window19_piece3773) (join_windows (step := 24) (j := 1887) batch8226Part022_window19_piece3774 batch8226Part022_window19_piece3775))
private theorem batch8226Part022_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 20 = true := Projected.grow batch8226Part022_through18 batch8226Part022_window19
private theorem batch8226Part022_window20_piece3776 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3776=true := by kernel_check_true
private theorem batch8226Part022_window20_piece3777 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3777=true := by kernel_check_true
private theorem batch8226Part022_window20_piece3778 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3778=true := by kernel_check_true
private theorem batch8226Part022_window20_piece3779 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3779=true := by kernel_check_true
private theorem batch8226Part022_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 944 = true :=
  (join_windows (step := 48) (j := 944) (join_windows (step := 24) (j := 1888) batch8226Part022_window20_piece3776 batch8226Part022_window20_piece3777) (join_windows (step := 24) (j := 1889) batch8226Part022_window20_piece3778 batch8226Part022_window20_piece3779))
private theorem batch8226Part022_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 21 = true := Projected.grow batch8226Part022_through19 batch8226Part022_window20
private theorem batch8226Part022_window21_piece3780 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3780=true := by kernel_check_true
private theorem batch8226Part022_window21_piece3781 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3781=true := by kernel_check_true
private theorem batch8226Part022_window21_piece3782 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3782=true := by kernel_check_true
private theorem batch8226Part022_window21_piece3783 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3783=true := by kernel_check_true
private theorem batch8226Part022_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 945 = true :=
  (join_windows (step := 48) (j := 945) (join_windows (step := 24) (j := 1890) batch8226Part022_window21_piece3780 batch8226Part022_window21_piece3781) (join_windows (step := 24) (j := 1891) batch8226Part022_window21_piece3782 batch8226Part022_window21_piece3783))
private theorem batch8226Part022_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 22 = true := Projected.grow batch8226Part022_through20 batch8226Part022_window21
private theorem batch8226Part022_window22_piece3784 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3784=true := by kernel_check_true
private theorem batch8226Part022_window22_piece3785 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3785=true := by kernel_check_true
private theorem batch8226Part022_window22_piece3786 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3786=true := by kernel_check_true
private theorem batch8226Part022_window22_piece3787 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3787=true := by kernel_check_true
private theorem batch8226Part022_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 946 = true :=
  (join_windows (step := 48) (j := 946) (join_windows (step := 24) (j := 1892) batch8226Part022_window22_piece3784 batch8226Part022_window22_piece3785) (join_windows (step := 24) (j := 1893) batch8226Part022_window22_piece3786 batch8226Part022_window22_piece3787))
private theorem batch8226Part022_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 23 = true := Projected.grow batch8226Part022_through21 batch8226Part022_window22
private theorem batch8226Part022_window23_piece3788 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3788=true := by kernel_check_true
private theorem batch8226Part022_window23_piece3789 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3789=true := by kernel_check_true
private theorem batch8226Part022_window23_piece3790 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3790=true := by kernel_check_true
private theorem batch8226Part022_window23_piece3791 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3791=true := by kernel_check_true
private theorem batch8226Part022_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 947 = true :=
  (join_windows (step := 48) (j := 947) (join_windows (step := 24) (j := 1894) batch8226Part022_window23_piece3788 batch8226Part022_window23_piece3789) (join_windows (step := 24) (j := 1895) batch8226Part022_window23_piece3790 batch8226Part022_window23_piece3791))
private theorem batch8226Part022_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 24 = true := Projected.grow batch8226Part022_through22 batch8226Part022_window23
private theorem batch8226Part022_window24_piece3792 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3792=true := by kernel_check_true
private theorem batch8226Part022_window24_piece3793 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3793=true := by kernel_check_true
private theorem batch8226Part022_window24_piece3794 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3794=true := by kernel_check_true
private theorem batch8226Part022_window24_piece3795 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3795=true := by kernel_check_true
private theorem batch8226Part022_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 948 = true :=
  (join_windows (step := 48) (j := 948) (join_windows (step := 24) (j := 1896) batch8226Part022_window24_piece3792 batch8226Part022_window24_piece3793) (join_windows (step := 24) (j := 1897) batch8226Part022_window24_piece3794 batch8226Part022_window24_piece3795))
private theorem batch8226Part022_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 25 = true := Projected.grow batch8226Part022_through23 batch8226Part022_window24
private theorem batch8226Part022_window25_piece3796 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3796=true := by kernel_check_true
private theorem batch8226Part022_window25_piece3797 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3797=true := by kernel_check_true
private theorem batch8226Part022_window25_piece3798 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3798=true := by kernel_check_true
private theorem batch8226Part022_window25_piece3799 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3799=true := by kernel_check_true
private theorem batch8226Part022_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 949 = true :=
  (join_windows (step := 48) (j := 949) (join_windows (step := 24) (j := 1898) batch8226Part022_window25_piece3796 batch8226Part022_window25_piece3797) (join_windows (step := 24) (j := 1899) batch8226Part022_window25_piece3798 batch8226Part022_window25_piece3799))
private theorem batch8226Part022_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 26 = true := Projected.grow batch8226Part022_through24 batch8226Part022_window25
private theorem batch8226Part022_window26_piece3800 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3800=true := by kernel_check_true
private theorem batch8226Part022_window26_piece3801 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3801=true := by kernel_check_true
private theorem batch8226Part022_window26_piece3802 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3802=true := by kernel_check_true
private theorem batch8226Part022_window26_piece3803 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3803=true := by kernel_check_true
private theorem batch8226Part022_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 950 = true :=
  (join_windows (step := 48) (j := 950) (join_windows (step := 24) (j := 1900) batch8226Part022_window26_piece3800 batch8226Part022_window26_piece3801) (join_windows (step := 24) (j := 1901) batch8226Part022_window26_piece3802 batch8226Part022_window26_piece3803))
private theorem batch8226Part022_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 27 = true := Projected.grow batch8226Part022_through25 batch8226Part022_window26
private theorem batch8226Part022_window27_piece3804 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3804=true := by kernel_check_true
private theorem batch8226Part022_window27_piece3805 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3805=true := by kernel_check_true
private theorem batch8226Part022_window27_piece3806 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3806=true := by kernel_check_true
private theorem batch8226Part022_window27_piece3807 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3807=true := by kernel_check_true
private theorem batch8226Part022_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 951 = true :=
  (join_windows (step := 48) (j := 951) (join_windows (step := 24) (j := 1902) batch8226Part022_window27_piece3804 batch8226Part022_window27_piece3805) (join_windows (step := 24) (j := 1903) batch8226Part022_window27_piece3806 batch8226Part022_window27_piece3807))
private theorem batch8226Part022_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 28 = true := Projected.grow batch8226Part022_through26 batch8226Part022_window27
private theorem batch8226Part022_window28_piece3808 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3808=true := by kernel_check_true
private theorem batch8226Part022_window28_piece3809 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3809=true := by kernel_check_true
private theorem batch8226Part022_window28_piece3810 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3810=true := by kernel_check_true
private theorem batch8226Part022_window28_piece3811 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3811=true := by kernel_check_true
private theorem batch8226Part022_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 952 = true :=
  (join_windows (step := 48) (j := 952) (join_windows (step := 24) (j := 1904) batch8226Part022_window28_piece3808 batch8226Part022_window28_piece3809) (join_windows (step := 24) (j := 1905) batch8226Part022_window28_piece3810 batch8226Part022_window28_piece3811))
private theorem batch8226Part022_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 29 = true := Projected.grow batch8226Part022_through27 batch8226Part022_window28
private theorem batch8226Part022_window29_piece3812 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3812=true := by kernel_check_true
private theorem batch8226Part022_window29_piece3813 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3813=true := by kernel_check_true
private theorem batch8226Part022_window29_piece3814 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3814=true := by kernel_check_true
private theorem batch8226Part022_window29_piece3815 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3815=true := by kernel_check_true
private theorem batch8226Part022_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 953 = true :=
  (join_windows (step := 48) (j := 953) (join_windows (step := 24) (j := 1906) batch8226Part022_window29_piece3812 batch8226Part022_window29_piece3813) (join_windows (step := 24) (j := 1907) batch8226Part022_window29_piece3814 batch8226Part022_window29_piece3815))
private theorem batch8226Part022_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 30 = true := Projected.grow batch8226Part022_through28 batch8226Part022_window29
private theorem batch8226Part022_window30_piece3816 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3816=true := by kernel_check_true
private theorem batch8226Part022_window30_piece3817 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3817=true := by kernel_check_true
private theorem batch8226Part022_window30_piece3818 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3818=true := by kernel_check_true
private theorem batch8226Part022_window30_piece3819 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3819=true := by kernel_check_true
private theorem batch8226Part022_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 954 = true :=
  (join_windows (step := 48) (j := 954) (join_windows (step := 24) (j := 1908) batch8226Part022_window30_piece3816 batch8226Part022_window30_piece3817) (join_windows (step := 24) (j := 1909) batch8226Part022_window30_piece3818 batch8226Part022_window30_piece3819))
private theorem batch8226Part022_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 31 = true := Projected.grow batch8226Part022_through29 batch8226Part022_window30
private theorem batch8226Part022_window31_piece3820 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3820=true := by kernel_check_true
private theorem batch8226Part022_window31_piece3821 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3821=true := by kernel_check_true
private theorem batch8226Part022_window31_piece3822 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3822=true := by kernel_check_true
private theorem batch8226Part022_window31_piece3823 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3823=true := by kernel_check_true
private theorem batch8226Part022_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 955 = true :=
  (join_windows (step := 48) (j := 955) (join_windows (step := 24) (j := 1910) batch8226Part022_window31_piece3820 batch8226Part022_window31_piece3821) (join_windows (step := 24) (j := 1911) batch8226Part022_window31_piece3822 batch8226Part022_window31_piece3823))
private theorem batch8226Part022_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 32 = true := Projected.grow batch8226Part022_through30 batch8226Part022_window31
private theorem batch8226Part022_window32_piece3824 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3824=true := by kernel_check_true
private theorem batch8226Part022_window32_piece3825 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3825=true := by kernel_check_true
private theorem batch8226Part022_window32_piece3826 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3826=true := by kernel_check_true
private theorem batch8226Part022_window32_piece3827 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3827=true := by kernel_check_true
private theorem batch8226Part022_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 956 = true :=
  (join_windows (step := 48) (j := 956) (join_windows (step := 24) (j := 1912) batch8226Part022_window32_piece3824 batch8226Part022_window32_piece3825) (join_windows (step := 24) (j := 1913) batch8226Part022_window32_piece3826 batch8226Part022_window32_piece3827))
private theorem batch8226Part022_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 33 = true := Projected.grow batch8226Part022_through31 batch8226Part022_window32
private theorem batch8226Part022_window33_piece3828 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3828=true := by kernel_check_true
private theorem batch8226Part022_window33_piece3829 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3829=true := by kernel_check_true
private theorem batch8226Part022_window33_piece3830 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3830=true := by kernel_check_true
private theorem batch8226Part022_window33_piece3831 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3831=true := by kernel_check_true
private theorem batch8226Part022_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 957 = true :=
  (join_windows (step := 48) (j := 957) (join_windows (step := 24) (j := 1914) batch8226Part022_window33_piece3828 batch8226Part022_window33_piece3829) (join_windows (step := 24) (j := 1915) batch8226Part022_window33_piece3830 batch8226Part022_window33_piece3831))
private theorem batch8226Part022_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 34 = true := Projected.grow batch8226Part022_through32 batch8226Part022_window33
private theorem batch8226Part022_window34_piece3832 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3832=true := by kernel_check_true
private theorem batch8226Part022_window34_piece3833 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3833=true := by kernel_check_true
private theorem batch8226Part022_window34_piece3834 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3834=true := by kernel_check_true
private theorem batch8226Part022_window34_piece3835 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3835=true := by kernel_check_true
private theorem batch8226Part022_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 958 = true :=
  (join_windows (step := 48) (j := 958) (join_windows (step := 24) (j := 1916) batch8226Part022_window34_piece3832 batch8226Part022_window34_piece3833) (join_windows (step := 24) (j := 1917) batch8226Part022_window34_piece3834 batch8226Part022_window34_piece3835))
private theorem batch8226Part022_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 35 = true := Projected.grow batch8226Part022_through33 batch8226Part022_window34
private theorem batch8226Part022_window35_piece3836 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3836=true := by kernel_check_true
private theorem batch8226Part022_window35_piece3837 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3837=true := by kernel_check_true
private theorem batch8226Part022_window35_piece3838 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3838=true := by kernel_check_true
private theorem batch8226Part022_window35_piece3839 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3839=true := by kernel_check_true
private theorem batch8226Part022_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 959 = true :=
  (join_windows (step := 48) (j := 959) (join_windows (step := 24) (j := 1918) batch8226Part022_window35_piece3836 batch8226Part022_window35_piece3837) (join_windows (step := 24) (j := 1919) batch8226Part022_window35_piece3838 batch8226Part022_window35_piece3839))
private theorem batch8226Part022_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 36 = true := Projected.grow batch8226Part022_through34 batch8226Part022_window35
private theorem batch8226Part022_window36_piece3840 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3840=true := by kernel_check_true
private theorem batch8226Part022_window36_piece3841 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3841=true := by kernel_check_true
private theorem batch8226Part022_window36_piece3842 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3842=true := by kernel_check_true
private theorem batch8226Part022_window36_piece3843 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3843=true := by kernel_check_true
private theorem batch8226Part022_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 960 = true :=
  (join_windows (step := 48) (j := 960) (join_windows (step := 24) (j := 1920) batch8226Part022_window36_piece3840 batch8226Part022_window36_piece3841) (join_windows (step := 24) (j := 1921) batch8226Part022_window36_piece3842 batch8226Part022_window36_piece3843))
private theorem batch8226Part022_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 37 = true := Projected.grow batch8226Part022_through35 batch8226Part022_window36
private theorem batch8226Part022_window37_piece3844 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3844=true := by kernel_check_true
private theorem batch8226Part022_window37_piece3845 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3845=true := by kernel_check_true
private theorem batch8226Part022_window37_piece3846 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3846=true := by kernel_check_true
private theorem batch8226Part022_window37_piece3847 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3847=true := by kernel_check_true
private theorem batch8226Part022_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 961 = true :=
  (join_windows (step := 48) (j := 961) (join_windows (step := 24) (j := 1922) batch8226Part022_window37_piece3844 batch8226Part022_window37_piece3845) (join_windows (step := 24) (j := 1923) batch8226Part022_window37_piece3846 batch8226Part022_window37_piece3847))
private theorem batch8226Part022_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 38 = true := Projected.grow batch8226Part022_through36 batch8226Part022_window37
private theorem batch8226Part022_window38_piece3848 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3848=true := by kernel_check_true
private theorem batch8226Part022_window38_piece3849 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3849=true := by kernel_check_true
private theorem batch8226Part022_window38_piece3850 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3850=true := by kernel_check_true
private theorem batch8226Part022_window38_piece3851 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3851=true := by kernel_check_true
private theorem batch8226Part022_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 962 = true :=
  (join_windows (step := 48) (j := 962) (join_windows (step := 24) (j := 1924) batch8226Part022_window38_piece3848 batch8226Part022_window38_piece3849) (join_windows (step := 24) (j := 1925) batch8226Part022_window38_piece3850 batch8226Part022_window38_piece3851))
private theorem batch8226Part022_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 39 = true := Projected.grow batch8226Part022_through37 batch8226Part022_window38
private theorem batch8226Part022_window39_piece3852 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3852=true := by kernel_check_true
private theorem batch8226Part022_window39_piece3853 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3853=true := by kernel_check_true
private theorem batch8226Part022_window39_piece3854 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3854=true := by kernel_check_true
private theorem batch8226Part022_window39_piece3855 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3855=true := by kernel_check_true
private theorem batch8226Part022_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 963 = true :=
  (join_windows (step := 48) (j := 963) (join_windows (step := 24) (j := 1926) batch8226Part022_window39_piece3852 batch8226Part022_window39_piece3853) (join_windows (step := 24) (j := 1927) batch8226Part022_window39_piece3854 batch8226Part022_window39_piece3855))
private theorem batch8226Part022_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 40 = true := Projected.grow batch8226Part022_through38 batch8226Part022_window39
private theorem batch8226Part022_window40_piece3856 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3856=true := by kernel_check_true
private theorem batch8226Part022_window40_piece3857 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3857=true := by kernel_check_true
private theorem batch8226Part022_window40_piece3858 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3858=true := by kernel_check_true
private theorem batch8226Part022_window40_piece3859 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3859=true := by kernel_check_true
private theorem batch8226Part022_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 964 = true :=
  (join_windows (step := 48) (j := 964) (join_windows (step := 24) (j := 1928) batch8226Part022_window40_piece3856 batch8226Part022_window40_piece3857) (join_windows (step := 24) (j := 1929) batch8226Part022_window40_piece3858 batch8226Part022_window40_piece3859))
private theorem batch8226Part022_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 41 = true := Projected.grow batch8226Part022_through39 batch8226Part022_window40
private theorem batch8226Part022_window41_piece3860 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3860=true := by kernel_check_true
private theorem batch8226Part022_window41_piece3861 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3861=true := by kernel_check_true
private theorem batch8226Part022_window41_piece3862 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3862=true := by kernel_check_true
private theorem batch8226Part022_window41_piece3863 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3863=true := by kernel_check_true
private theorem batch8226Part022_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 965 = true :=
  (join_windows (step := 48) (j := 965) (join_windows (step := 24) (j := 1930) batch8226Part022_window41_piece3860 batch8226Part022_window41_piece3861) (join_windows (step := 24) (j := 1931) batch8226Part022_window41_piece3862 batch8226Part022_window41_piece3863))
private theorem batch8226Part022_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 42 = true := Projected.grow batch8226Part022_through40 batch8226Part022_window41
theorem batch8226Part022 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 924 42 = true := batch8226Part022_through41

end Levine.BookPair.IntegerChecks
