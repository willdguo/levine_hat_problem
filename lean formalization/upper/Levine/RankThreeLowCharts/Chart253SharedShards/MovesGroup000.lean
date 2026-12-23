import Levine.RankThreeLowCharts.Chart253SharedShards.Input
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup004

namespace Levine.RankThreeLowCharts.Chart253
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50838 : moveTest 50838 = true := by kernel_check_true
private theorem target50838 : target (flat 50838) = 17442 := of_decide_eq_true (by kernel_check_true)

private theorem move50839 : moveTest 50839 = true := by kernel_check_true
private theorem target50839 : target (flat 50839) = 17442 := of_decide_eq_true (by kernel_check_true)

private theorem move50840 : moveTest 50840 = true := by kernel_check_true
private theorem target50840 : target (flat 50840) = 17400 := of_decide_eq_true (by kernel_check_true)

private theorem move50841 : moveTest 50841 = true := by kernel_check_true
private theorem target50841 : target (flat 50841) = 17381 := of_decide_eq_true (by kernel_check_true)

private theorem move50842 : moveTest 50842 = true := by kernel_check_true
private theorem target50842 : target (flat 50842) = 17441 := of_decide_eq_true (by kernel_check_true)

private theorem move50843 : moveTest 50843 = true := by kernel_check_true
private theorem target50843 : target (flat 50843) = 17440 := of_decide_eq_true (by kernel_check_true)

private theorem move50844 : moveTest 50844 = true := by kernel_check_true
private theorem target50844 : target (flat 50844) = 17359 := of_decide_eq_true (by kernel_check_true)

private theorem move50845 : moveTest 50845 = true := by kernel_check_true
private theorem target50845 : target (flat 50845) = 17381 := of_decide_eq_true (by kernel_check_true)

private theorem move50846 : moveTest 50846 = true := by kernel_check_true
private theorem target50846 : target (flat 50846) = 17440 := of_decide_eq_true (by kernel_check_true)

private theorem move50847 : moveTest 50847 = true := by kernel_check_true
private theorem target50847 : target (flat 50847) = 17441 := of_decide_eq_true (by kernel_check_true)

private theorem move50848 : moveTest 50848 = true := by kernel_check_true
private theorem target50848 : target (flat 50848) = 17400 := of_decide_eq_true (by kernel_check_true)

private theorem move50849 : moveTest 50849 = true := by kernel_check_true
private theorem target50849 : target (flat 50849) = 17359 := of_decide_eq_true (by kernel_check_true)

private theorem move50850 : moveTest 50850 = true := by kernel_check_true
private theorem target50850 : target (flat 50850) = 17439 := of_decide_eq_true (by kernel_check_true)

private theorem move50851 : moveTest 50851 = true := by kernel_check_true
private theorem target50851 : target (flat 50851) = 17439 := of_decide_eq_true (by kernel_check_true)

private theorem move50852 : moveTest 50852 = true := by kernel_check_true
private theorem target50852 : target (flat 50852) = 17443 := of_decide_eq_true (by kernel_check_true)

private theorem move50853 : moveTest 50853 = true := by kernel_check_true
private theorem target50853 : target (flat 50853) = 17443 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 50838 ≤ a) (hi : a < 50854) :
    CheckedAddress a := by
  have choice : a = 50838 ∨ a = 50839 ∨ a = 50840 ∨ a = 50841 ∨ a = 50842 ∨ a = 50843 ∨ a = 50844 ∨ a = 50845 ∨ a = 50846 ∨ a = 50847 ∨ a = 50848 ∨ a = 50849 ∨ a = 50850 ∨ a = 50851 ∨ a = 50852 ∨ a = 50853 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50838]
    exact ⟨move50838, price17442⟩
  · unfold CheckedAddress
    rw [target50839]
    exact ⟨move50839, price17442⟩
  · unfold CheckedAddress
    rw [target50840]
    exact ⟨move50840, price17400⟩
  · unfold CheckedAddress
    rw [target50841]
    exact ⟨move50841, price17381⟩
  · unfold CheckedAddress
    rw [target50842]
    exact ⟨move50842, price17441⟩
  · unfold CheckedAddress
    rw [target50843]
    exact ⟨move50843, price17440⟩
  · unfold CheckedAddress
    rw [target50844]
    exact ⟨move50844, price17359⟩
  · unfold CheckedAddress
    rw [target50845]
    exact ⟨move50845, price17381⟩
  · unfold CheckedAddress
    rw [target50846]
    exact ⟨move50846, price17440⟩
  · unfold CheckedAddress
    rw [target50847]
    exact ⟨move50847, price17441⟩
  · unfold CheckedAddress
    rw [target50848]
    exact ⟨move50848, price17400⟩
  · unfold CheckedAddress
    rw [target50849]
    exact ⟨move50849, price17359⟩
  · unfold CheckedAddress
    rw [target50850]
    exact ⟨move50850, price17439⟩
  · unfold CheckedAddress
    rw [target50851]
    exact ⟨move50851, price17439⟩
  · unfold CheckedAddress
    rw [target50852]
    exact ⟨move50852, price17443⟩
  · unfold CheckedAddress
    rw [target50853]
    exact ⟨move50853, price17443⟩

private theorem move50854 : moveTest 50854 = true := by kernel_check_true
private theorem target50854 : target (flat 50854) = 17438 := of_decide_eq_true (by kernel_check_true)

private theorem move50855 : moveTest 50855 = true := by kernel_check_true
private theorem target50855 : target (flat 50855) = 17438 := of_decide_eq_true (by kernel_check_true)

private theorem move50856 : moveTest 50856 = true := by kernel_check_true
private theorem target50856 : target (flat 50856) = 17345 := of_decide_eq_true (by kernel_check_true)

private theorem move50857 : moveTest 50857 = true := by kernel_check_true
private theorem target50857 : target (flat 50857) = 17345 := of_decide_eq_true (by kernel_check_true)

private theorem move50858 : moveTest 50858 = true := by kernel_check_true
private theorem target50858 : target (flat 50858) = 17358 := of_decide_eq_true (by kernel_check_true)

private theorem move50859 : moveTest 50859 = true := by kernel_check_true
private theorem target50859 : target (flat 50859) = 17358 := of_decide_eq_true (by kernel_check_true)

private theorem move50860 : moveTest 50860 = true := by kernel_check_true
private theorem target50860 : target (flat 50860) = 17360 := of_decide_eq_true (by kernel_check_true)

private theorem move50861 : moveTest 50861 = true := by kernel_check_true
private theorem target50861 : target (flat 50861) = 17360 := of_decide_eq_true (by kernel_check_true)

private theorem move50862 : moveTest 50862 = true := by kernel_check_true
private theorem target50862 : target (flat 50862) = 17399 := of_decide_eq_true (by kernel_check_true)

private theorem move50863 : moveTest 50863 = true := by kernel_check_true
private theorem target50863 : target (flat 50863) = 17380 := of_decide_eq_true (by kernel_check_true)

private theorem move50864 : moveTest 50864 = true := by kernel_check_true
private theorem target50864 : target (flat 50864) = 17437 := of_decide_eq_true (by kernel_check_true)

private theorem move50865 : moveTest 50865 = true := by kernel_check_true
private theorem target50865 : target (flat 50865) = 17433 := of_decide_eq_true (by kernel_check_true)

private theorem move50866 : moveTest 50866 = true := by kernel_check_true
private theorem target50866 : target (flat 50866) = 17357 := of_decide_eq_true (by kernel_check_true)

private theorem move50867 : moveTest 50867 = true := by kernel_check_true
private theorem target50867 : target (flat 50867) = 17456 := of_decide_eq_true (by kernel_check_true)

private theorem move50868 : moveTest 50868 = true := by kernel_check_true
private theorem target50868 : target (flat 50868) = 17398 := of_decide_eq_true (by kernel_check_true)

private theorem move50869 : moveTest 50869 = true := by kernel_check_true
private theorem target50869 : target (flat 50869) = 17455 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 50854 ≤ a) (hi : a < 50870) :
    CheckedAddress a := by
  have choice : a = 50854 ∨ a = 50855 ∨ a = 50856 ∨ a = 50857 ∨ a = 50858 ∨ a = 50859 ∨ a = 50860 ∨ a = 50861 ∨ a = 50862 ∨ a = 50863 ∨ a = 50864 ∨ a = 50865 ∨ a = 50866 ∨ a = 50867 ∨ a = 50868 ∨ a = 50869 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50854]
    exact ⟨move50854, price17438⟩
  · unfold CheckedAddress
    rw [target50855]
    exact ⟨move50855, price17438⟩
  · unfold CheckedAddress
    rw [target50856]
    exact ⟨move50856, price17345⟩
  · unfold CheckedAddress
    rw [target50857]
    exact ⟨move50857, price17345⟩
  · unfold CheckedAddress
    rw [target50858]
    exact ⟨move50858, price17358⟩
  · unfold CheckedAddress
    rw [target50859]
    exact ⟨move50859, price17358⟩
  · unfold CheckedAddress
    rw [target50860]
    exact ⟨move50860, price17360⟩
  · unfold CheckedAddress
    rw [target50861]
    exact ⟨move50861, price17360⟩
  · unfold CheckedAddress
    rw [target50862]
    exact ⟨move50862, price17399⟩
  · unfold CheckedAddress
    rw [target50863]
    exact ⟨move50863, price17380⟩
  · unfold CheckedAddress
    rw [target50864]
    exact ⟨move50864, price17437⟩
  · unfold CheckedAddress
    rw [target50865]
    exact ⟨move50865, price17433⟩
  · unfold CheckedAddress
    rw [target50866]
    exact ⟨move50866, price17357⟩
  · unfold CheckedAddress
    rw [target50867]
    exact ⟨move50867, price17456⟩
  · unfold CheckedAddress
    rw [target50868]
    exact ⟨move50868, price17398⟩
  · unfold CheckedAddress
    rw [target50869]
    exact ⟨move50869, price17455⟩

private theorem move50870 : moveTest 50870 = true := by kernel_check_true
private theorem target50870 : target (flat 50870) = 17452 := of_decide_eq_true (by kernel_check_true)

private theorem move50871 : moveTest 50871 = true := by kernel_check_true
private theorem target50871 : target (flat 50871) = 17379 := of_decide_eq_true (by kernel_check_true)

private theorem move50872 : moveTest 50872 = true := by kernel_check_true
private theorem target50872 : target (flat 50872) = 17436 := of_decide_eq_true (by kernel_check_true)

private theorem move50873 : moveTest 50873 = true := by kernel_check_true
private theorem target50873 : target (flat 50873) = 17432 := of_decide_eq_true (by kernel_check_true)

private theorem move50874 : moveTest 50874 = true := by kernel_check_true
private theorem target50874 : target (flat 50874) = 17397 := of_decide_eq_true (by kernel_check_true)

private theorem move50875 : moveTest 50875 = true := by kernel_check_true
private theorem target50875 : target (flat 50875) = 17378 := of_decide_eq_true (by kernel_check_true)

private theorem move50876 : moveTest 50876 = true := by kernel_check_true
private theorem target50876 : target (flat 50876) = 17435 := of_decide_eq_true (by kernel_check_true)

private theorem move50877 : moveTest 50877 = true := by kernel_check_true
private theorem target50877 : target (flat 50877) = 17431 := of_decide_eq_true (by kernel_check_true)

private theorem move50878 : moveTest 50878 = true := by kernel_check_true
private theorem target50878 : target (flat 50878) = 17454 := of_decide_eq_true (by kernel_check_true)

private theorem move50879 : moveTest 50879 = true := by kernel_check_true
private theorem target50879 : target (flat 50879) = 17457 := of_decide_eq_true (by kernel_check_true)

private theorem move50880 : moveTest 50880 = true := by kernel_check_true
private theorem target50880 : target (flat 50880) = 17453 := of_decide_eq_true (by kernel_check_true)

private theorem move50881 : moveTest 50881 = true := by kernel_check_true
private theorem target50881 : target (flat 50881) = 17348 := of_decide_eq_true (by kernel_check_true)

private theorem move50882 : moveTest 50882 = true := by kernel_check_true
private theorem target50882 : target (flat 50882) = 17386 := of_decide_eq_true (by kernel_check_true)

private theorem move50883 : moveTest 50883 = true := by kernel_check_true
private theorem target50883 : target (flat 50883) = 17389 := of_decide_eq_true (by kernel_check_true)

private theorem move50884 : moveTest 50884 = true := by kernel_check_true
private theorem target50884 : target (flat 50884) = 17460 := of_decide_eq_true (by kernel_check_true)

private theorem move50885 : moveTest 50885 = true := by kernel_check_true
private theorem target50885 : target (flat 50885) = 17396 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 50870 ≤ a) (hi : a < 50886) :
    CheckedAddress a := by
  have choice : a = 50870 ∨ a = 50871 ∨ a = 50872 ∨ a = 50873 ∨ a = 50874 ∨ a = 50875 ∨ a = 50876 ∨ a = 50877 ∨ a = 50878 ∨ a = 50879 ∨ a = 50880 ∨ a = 50881 ∨ a = 50882 ∨ a = 50883 ∨ a = 50884 ∨ a = 50885 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50870]
    exact ⟨move50870, price17452⟩
  · unfold CheckedAddress
    rw [target50871]
    exact ⟨move50871, price17379⟩
  · unfold CheckedAddress
    rw [target50872]
    exact ⟨move50872, price17436⟩
  · unfold CheckedAddress
    rw [target50873]
    exact ⟨move50873, price17432⟩
  · unfold CheckedAddress
    rw [target50874]
    exact ⟨move50874, price17397⟩
  · unfold CheckedAddress
    rw [target50875]
    exact ⟨move50875, price17378⟩
  · unfold CheckedAddress
    rw [target50876]
    exact ⟨move50876, price17435⟩
  · unfold CheckedAddress
    rw [target50877]
    exact ⟨move50877, price17431⟩
  · unfold CheckedAddress
    rw [target50878]
    exact ⟨move50878, price17454⟩
  · unfold CheckedAddress
    rw [target50879]
    exact ⟨move50879, price17457⟩
  · unfold CheckedAddress
    rw [target50880]
    exact ⟨move50880, price17453⟩
  · unfold CheckedAddress
    rw [target50881]
    exact ⟨move50881, price17348⟩
  · unfold CheckedAddress
    rw [target50882]
    exact ⟨move50882, price17386⟩
  · unfold CheckedAddress
    rw [target50883]
    exact ⟨move50883, price17389⟩
  · unfold CheckedAddress
    rw [target50884]
    exact ⟨move50884, price17460⟩
  · unfold CheckedAddress
    rw [target50885]
    exact ⟨move50885, price17396⟩

private theorem move50886 : moveTest 50886 = true := by kernel_check_true
private theorem target50886 : target (flat 50886) = 17377 := of_decide_eq_true (by kernel_check_true)

private theorem move50887 : moveTest 50887 = true := by kernel_check_true
private theorem target50887 : target (flat 50887) = 17434 := of_decide_eq_true (by kernel_check_true)

private theorem move50888 : moveTest 50888 = true := by kernel_check_true
private theorem target50888 : target (flat 50888) = 17430 := of_decide_eq_true (by kernel_check_true)

private theorem move50889 : moveTest 50889 = true := by kernel_check_true
private theorem target50889 : target (flat 50889) = 17401 := of_decide_eq_true (by kernel_check_true)

private theorem move50890 : moveTest 50890 = true := by kernel_check_true
private theorem target50890 : target (flat 50890) = 17382 := of_decide_eq_true (by kernel_check_true)

private theorem move50891 : moveTest 50891 = true := by kernel_check_true
private theorem target50891 : target (flat 50891) = 17444 := of_decide_eq_true (by kernel_check_true)

private theorem move50892 : moveTest 50892 = true := by kernel_check_true
private theorem target50892 : target (flat 50892) = 17445 := of_decide_eq_true (by kernel_check_true)

private theorem move50893 : moveTest 50893 = true := by kernel_check_true
private theorem target50893 : target (flat 50893) = 17380 := of_decide_eq_true (by kernel_check_true)

private theorem move50894 : moveTest 50894 = true := by kernel_check_true
private theorem target50894 : target (flat 50894) = 17433 := of_decide_eq_true (by kernel_check_true)

private theorem move50895 : moveTest 50895 = true := by kernel_check_true
private theorem target50895 : target (flat 50895) = 17437 := of_decide_eq_true (by kernel_check_true)

private theorem move50896 : moveTest 50896 = true := by kernel_check_true
private theorem target50896 : target (flat 50896) = 17399 := of_decide_eq_true (by kernel_check_true)

private theorem move50897 : moveTest 50897 = true := by kernel_check_true
private theorem target50897 : target (flat 50897) = 17357 := of_decide_eq_true (by kernel_check_true)

private theorem move50898 : moveTest 50898 = true := by kernel_check_true
private theorem target50898 : target (flat 50898) = 17452 := of_decide_eq_true (by kernel_check_true)

private theorem move50899 : moveTest 50899 = true := by kernel_check_true
private theorem target50899 : target (flat 50899) = 17455 := of_decide_eq_true (by kernel_check_true)

private theorem move50900 : moveTest 50900 = true := by kernel_check_true
private theorem target50900 : target (flat 50900) = 17379 := of_decide_eq_true (by kernel_check_true)

private theorem move50901 : moveTest 50901 = true := by kernel_check_true
private theorem target50901 : target (flat 50901) = 17432 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 50886 ≤ a) (hi : a < 50902) :
    CheckedAddress a := by
  have choice : a = 50886 ∨ a = 50887 ∨ a = 50888 ∨ a = 50889 ∨ a = 50890 ∨ a = 50891 ∨ a = 50892 ∨ a = 50893 ∨ a = 50894 ∨ a = 50895 ∨ a = 50896 ∨ a = 50897 ∨ a = 50898 ∨ a = 50899 ∨ a = 50900 ∨ a = 50901 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50886]
    exact ⟨move50886, price17377⟩
  · unfold CheckedAddress
    rw [target50887]
    exact ⟨move50887, price17434⟩
  · unfold CheckedAddress
    rw [target50888]
    exact ⟨move50888, price17430⟩
  · unfold CheckedAddress
    rw [target50889]
    exact ⟨move50889, price17401⟩
  · unfold CheckedAddress
    rw [target50890]
    exact ⟨move50890, price17382⟩
  · unfold CheckedAddress
    rw [target50891]
    exact ⟨move50891, price17444⟩
  · unfold CheckedAddress
    rw [target50892]
    exact ⟨move50892, price17445⟩
  · unfold CheckedAddress
    rw [target50893]
    exact ⟨move50893, price17380⟩
  · unfold CheckedAddress
    rw [target50894]
    exact ⟨move50894, price17433⟩
  · unfold CheckedAddress
    rw [target50895]
    exact ⟨move50895, price17437⟩
  · unfold CheckedAddress
    rw [target50896]
    exact ⟨move50896, price17399⟩
  · unfold CheckedAddress
    rw [target50897]
    exact ⟨move50897, price17357⟩
  · unfold CheckedAddress
    rw [target50898]
    exact ⟨move50898, price17452⟩
  · unfold CheckedAddress
    rw [target50899]
    exact ⟨move50899, price17455⟩
  · unfold CheckedAddress
    rw [target50900]
    exact ⟨move50900, price17379⟩
  · unfold CheckedAddress
    rw [target50901]
    exact ⟨move50901, price17432⟩

end Levine.RankThreeLowCharts.Chart253
