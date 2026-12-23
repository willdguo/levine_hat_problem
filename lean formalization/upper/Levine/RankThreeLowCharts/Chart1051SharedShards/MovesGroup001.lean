import Levine.RankThreeLowCharts.Chart1051SharedShards.Input
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup003

namespace Levine.RankThreeLowCharts.Chart1051
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107871 : moveTest 107871 = true := by kernel_check_true
private theorem target107871 : target (flat 107871) = 45491 := of_decide_eq_true (by kernel_check_true)

private theorem move107872 : moveTest 107872 = true := by kernel_check_true
private theorem target107872 : target (flat 107872) = 45490 := of_decide_eq_true (by kernel_check_true)

private theorem move107873 : moveTest 107873 = true := by kernel_check_true
private theorem target107873 : target (flat 107873) = 45449 := of_decide_eq_true (by kernel_check_true)

private theorem move107874 : moveTest 107874 = true := by kernel_check_true
private theorem target107874 : target (flat 107874) = 45493 := of_decide_eq_true (by kernel_check_true)

private theorem move107875 : moveTest 107875 = true := by kernel_check_true
private theorem target107875 : target (flat 107875) = 45450 := of_decide_eq_true (by kernel_check_true)

private theorem move107876 : moveTest 107876 = true := by kernel_check_true
private theorem target107876 : target (flat 107876) = 45494 := of_decide_eq_true (by kernel_check_true)

private theorem move107877 : moveTest 107877 = true := by kernel_check_true
private theorem target107877 : target (flat 107877) = 45450 := of_decide_eq_true (by kernel_check_true)

private theorem move107878 : moveTest 107878 = true := by kernel_check_true
private theorem target107878 : target (flat 107878) = 45494 := of_decide_eq_true (by kernel_check_true)

private theorem move107879 : moveTest 107879 = true := by kernel_check_true
private theorem target107879 : target (flat 107879) = 45449 := of_decide_eq_true (by kernel_check_true)

private theorem move107880 : moveTest 107880 = true := by kernel_check_true
private theorem target107880 : target (flat 107880) = 45493 := of_decide_eq_true (by kernel_check_true)

private theorem move107881 : moveTest 107881 = true := by kernel_check_true
private theorem target107881 : target (flat 107881) = 45490 := of_decide_eq_true (by kernel_check_true)

private theorem move107882 : moveTest 107882 = true := by kernel_check_true
private theorem target107882 : target (flat 107882) = 45491 := of_decide_eq_true (by kernel_check_true)

private theorem move107883 : moveTest 107883 = true := by kernel_check_true
private theorem target107883 : target (flat 107883) = 45491 := of_decide_eq_true (by kernel_check_true)

private theorem move107884 : moveTest 107884 = true := by kernel_check_true
private theorem target107884 : target (flat 107884) = 45490 := of_decide_eq_true (by kernel_check_true)

private theorem move107885 : moveTest 107885 = true := by kernel_check_true
private theorem target107885 : target (flat 107885) = 45505 := of_decide_eq_true (by kernel_check_true)

private theorem move107886 : moveTest 107886 = true := by kernel_check_true
private theorem target107886 : target (flat 107886) = 45506 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 107871 ≤ a) (hi : a < 107887) :
    CheckedAddress a := by
  have choice : a = 107871 ∨ a = 107872 ∨ a = 107873 ∨ a = 107874 ∨ a = 107875 ∨ a = 107876 ∨ a = 107877 ∨ a = 107878 ∨ a = 107879 ∨ a = 107880 ∨ a = 107881 ∨ a = 107882 ∨ a = 107883 ∨ a = 107884 ∨ a = 107885 ∨ a = 107886 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107871]
    exact ⟨move107871, price45491⟩
  · unfold CheckedAddress
    rw [target107872]
    exact ⟨move107872, price45490⟩
  · unfold CheckedAddress
    rw [target107873]
    exact ⟨move107873, price45449⟩
  · unfold CheckedAddress
    rw [target107874]
    exact ⟨move107874, price45493⟩
  · unfold CheckedAddress
    rw [target107875]
    exact ⟨move107875, price45450⟩
  · unfold CheckedAddress
    rw [target107876]
    exact ⟨move107876, price45494⟩
  · unfold CheckedAddress
    rw [target107877]
    exact ⟨move107877, price45450⟩
  · unfold CheckedAddress
    rw [target107878]
    exact ⟨move107878, price45494⟩
  · unfold CheckedAddress
    rw [target107879]
    exact ⟨move107879, price45449⟩
  · unfold CheckedAddress
    rw [target107880]
    exact ⟨move107880, price45493⟩
  · unfold CheckedAddress
    rw [target107881]
    exact ⟨move107881, price45490⟩
  · unfold CheckedAddress
    rw [target107882]
    exact ⟨move107882, price45491⟩
  · unfold CheckedAddress
    rw [target107883]
    exact ⟨move107883, price45491⟩
  · unfold CheckedAddress
    rw [target107884]
    exact ⟨move107884, price45490⟩
  · unfold CheckedAddress
    rw [target107885]
    exact ⟨move107885, price45505⟩
  · unfold CheckedAddress
    rw [target107886]
    exact ⟨move107886, price45506⟩

private theorem move107887 : moveTest 107887 = true := by kernel_check_true
private theorem target107887 : target (flat 107887) = 45493 := of_decide_eq_true (by kernel_check_true)

private theorem move107888 : moveTest 107888 = true := by kernel_check_true
private theorem target107888 : target (flat 107888) = 45494 := of_decide_eq_true (by kernel_check_true)

private theorem move107889 : moveTest 107889 = true := by kernel_check_true
private theorem target107889 : target (flat 107889) = 45504 := of_decide_eq_true (by kernel_check_true)

private theorem move107890 : moveTest 107890 = true := by kernel_check_true
private theorem target107890 : target (flat 107890) = 45449 := of_decide_eq_true (by kernel_check_true)

private theorem move107891 : moveTest 107891 = true := by kernel_check_true
private theorem target107891 : target (flat 107891) = 45459 := of_decide_eq_true (by kernel_check_true)

private theorem move107892 : moveTest 107892 = true := by kernel_check_true
private theorem target107892 : target (flat 107892) = 45492 := of_decide_eq_true (by kernel_check_true)

private theorem move107893 : moveTest 107893 = true := by kernel_check_true
private theorem target107893 : target (flat 107893) = 45450 := of_decide_eq_true (by kernel_check_true)

private theorem move107894 : moveTest 107894 = true := by kernel_check_true
private theorem target107894 : target (flat 107894) = 45457 := of_decide_eq_true (by kernel_check_true)

private theorem move107895 : moveTest 107895 = true := by kernel_check_true
private theorem target107895 : target (flat 107895) = 45460 := of_decide_eq_true (by kernel_check_true)

private theorem move107896 : moveTest 107896 = true := by kernel_check_true
private theorem target107896 : target (flat 107896) = 45485 := of_decide_eq_true (by kernel_check_true)

private theorem move107897 : moveTest 107897 = true := by kernel_check_true
private theorem target107897 : target (flat 107897) = 45480 := of_decide_eq_true (by kernel_check_true)

private theorem move107898 : moveTest 107898 = true := by kernel_check_true
private theorem target107898 : target (flat 107898) = 45479 := of_decide_eq_true (by kernel_check_true)

private theorem move107899 : moveTest 107899 = true := by kernel_check_true
private theorem target107899 : target (flat 107899) = 45458 := of_decide_eq_true (by kernel_check_true)

private theorem move107900 : moveTest 107900 = true := by kernel_check_true
private theorem target107900 : target (flat 107900) = 45484 := of_decide_eq_true (by kernel_check_true)

private theorem move107901 : moveTest 107901 = true := by kernel_check_true
private theorem target107901 : target (flat 107901) = 45503 := of_decide_eq_true (by kernel_check_true)

private theorem move107902 : moveTest 107902 = true := by kernel_check_true
private theorem target107902 : target (flat 107902) = 45483 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 107887 ≤ a) (hi : a < 107903) :
    CheckedAddress a := by
  have choice : a = 107887 ∨ a = 107888 ∨ a = 107889 ∨ a = 107890 ∨ a = 107891 ∨ a = 107892 ∨ a = 107893 ∨ a = 107894 ∨ a = 107895 ∨ a = 107896 ∨ a = 107897 ∨ a = 107898 ∨ a = 107899 ∨ a = 107900 ∨ a = 107901 ∨ a = 107902 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107887]
    exact ⟨move107887, price45493⟩
  · unfold CheckedAddress
    rw [target107888]
    exact ⟨move107888, price45494⟩
  · unfold CheckedAddress
    rw [target107889]
    exact ⟨move107889, price45504⟩
  · unfold CheckedAddress
    rw [target107890]
    exact ⟨move107890, price45449⟩
  · unfold CheckedAddress
    rw [target107891]
    exact ⟨move107891, price45459⟩
  · unfold CheckedAddress
    rw [target107892]
    exact ⟨move107892, price45492⟩
  · unfold CheckedAddress
    rw [target107893]
    exact ⟨move107893, price45450⟩
  · unfold CheckedAddress
    rw [target107894]
    exact ⟨move107894, price45457⟩
  · unfold CheckedAddress
    rw [target107895]
    exact ⟨move107895, price45460⟩
  · unfold CheckedAddress
    rw [target107896]
    exact ⟨move107896, price45485⟩
  · unfold CheckedAddress
    rw [target107897]
    exact ⟨move107897, price45480⟩
  · unfold CheckedAddress
    rw [target107898]
    exact ⟨move107898, price45479⟩
  · unfold CheckedAddress
    rw [target107899]
    exact ⟨move107899, price45458⟩
  · unfold CheckedAddress
    rw [target107900]
    exact ⟨move107900, price45484⟩
  · unfold CheckedAddress
    rw [target107901]
    exact ⟨move107901, price45503⟩
  · unfold CheckedAddress
    rw [target107902]
    exact ⟨move107902, price45483⟩

private theorem move107903 : moveTest 107903 = true := by kernel_check_true
private theorem target107903 : target (flat 107903) = 45495 := of_decide_eq_true (by kernel_check_true)

private theorem move107904 : moveTest 107904 = true := by kernel_check_true
private theorem target107904 : target (flat 107904) = 45497 := of_decide_eq_true (by kernel_check_true)

private theorem move107905 : moveTest 107905 = true := by kernel_check_true
private theorem target107905 : target (flat 107905) = 45496 := of_decide_eq_true (by kernel_check_true)

private theorem move107906 : moveTest 107906 = true := by kernel_check_true
private theorem target107906 : target (flat 107906) = 45498 := of_decide_eq_true (by kernel_check_true)

private theorem move107907 : moveTest 107907 = true := by kernel_check_true
private theorem target107907 : target (flat 107907) = 45479 := of_decide_eq_true (by kernel_check_true)

private theorem move107908 : moveTest 107908 = true := by kernel_check_true
private theorem target107908 : target (flat 107908) = 45495 := of_decide_eq_true (by kernel_check_true)

private theorem move107909 : moveTest 107909 = true := by kernel_check_true
private theorem target107909 : target (flat 107909) = 45460 := of_decide_eq_true (by kernel_check_true)

private theorem move107910 : moveTest 107910 = true := by kernel_check_true
private theorem target107910 : target (flat 107910) = 45506 := of_decide_eq_true (by kernel_check_true)

private theorem move107911 : moveTest 107911 = true := by kernel_check_true
private theorem target107911 : target (flat 107911) = 45485 := of_decide_eq_true (by kernel_check_true)

private theorem move107912 : moveTest 107912 = true := by kernel_check_true
private theorem target107912 : target (flat 107912) = 45503 := of_decide_eq_true (by kernel_check_true)

private theorem move107913 : moveTest 107913 = true := by kernel_check_true
private theorem target107913 : target (flat 107913) = 45458 := of_decide_eq_true (by kernel_check_true)

private theorem move107914 : moveTest 107914 = true := by kernel_check_true
private theorem target107914 : target (flat 107914) = 45505 := of_decide_eq_true (by kernel_check_true)

private theorem move107915 : moveTest 107915 = true := by kernel_check_true
private theorem target107915 : target (flat 107915) = 45504 := of_decide_eq_true (by kernel_check_true)

private theorem move107916 : moveTest 107916 = true := by kernel_check_true
private theorem target107916 : target (flat 107916) = 45483 := of_decide_eq_true (by kernel_check_true)

private theorem move107917 : moveTest 107917 = true := by kernel_check_true
private theorem target107917 : target (flat 107917) = 45497 := of_decide_eq_true (by kernel_check_true)

private theorem move107918 : moveTest 107918 = true := by kernel_check_true
private theorem target107918 : target (flat 107918) = 45484 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 107903 ≤ a) (hi : a < 107919) :
    CheckedAddress a := by
  have choice : a = 107903 ∨ a = 107904 ∨ a = 107905 ∨ a = 107906 ∨ a = 107907 ∨ a = 107908 ∨ a = 107909 ∨ a = 107910 ∨ a = 107911 ∨ a = 107912 ∨ a = 107913 ∨ a = 107914 ∨ a = 107915 ∨ a = 107916 ∨ a = 107917 ∨ a = 107918 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107903]
    exact ⟨move107903, price45495⟩
  · unfold CheckedAddress
    rw [target107904]
    exact ⟨move107904, price45497⟩
  · unfold CheckedAddress
    rw [target107905]
    exact ⟨move107905, price45496⟩
  · unfold CheckedAddress
    rw [target107906]
    exact ⟨move107906, price45498⟩
  · unfold CheckedAddress
    rw [target107907]
    exact ⟨move107907, price45479⟩
  · unfold CheckedAddress
    rw [target107908]
    exact ⟨move107908, price45495⟩
  · unfold CheckedAddress
    rw [target107909]
    exact ⟨move107909, price45460⟩
  · unfold CheckedAddress
    rw [target107910]
    exact ⟨move107910, price45506⟩
  · unfold CheckedAddress
    rw [target107911]
    exact ⟨move107911, price45485⟩
  · unfold CheckedAddress
    rw [target107912]
    exact ⟨move107912, price45503⟩
  · unfold CheckedAddress
    rw [target107913]
    exact ⟨move107913, price45458⟩
  · unfold CheckedAddress
    rw [target107914]
    exact ⟨move107914, price45505⟩
  · unfold CheckedAddress
    rw [target107915]
    exact ⟨move107915, price45504⟩
  · unfold CheckedAddress
    rw [target107916]
    exact ⟨move107916, price45483⟩
  · unfold CheckedAddress
    rw [target107917]
    exact ⟨move107917, price45497⟩
  · unfold CheckedAddress
    rw [target107918]
    exact ⟨move107918, price45484⟩

private theorem move107919 : moveTest 107919 = true := by kernel_check_true
private theorem target107919 : target (flat 107919) = 45498 := of_decide_eq_true (by kernel_check_true)

private theorem move107920 : moveTest 107920 = true := by kernel_check_true
private theorem target107920 : target (flat 107920) = 45480 := of_decide_eq_true (by kernel_check_true)

private theorem move107921 : moveTest 107921 = true := by kernel_check_true
private theorem target107921 : target (flat 107921) = 45496 := of_decide_eq_true (by kernel_check_true)

private theorem move107922 : moveTest 107922 = true := by kernel_check_true
private theorem target107922 : target (flat 107922) = 45505 := of_decide_eq_true (by kernel_check_true)

private theorem move107923 : moveTest 107923 = true := by kernel_check_true
private theorem target107923 : target (flat 107923) = 45460 := of_decide_eq_true (by kernel_check_true)

private theorem move107924 : moveTest 107924 = true := by kernel_check_true
private theorem target107924 : target (flat 107924) = 45485 := of_decide_eq_true (by kernel_check_true)

private theorem move107925 : moveTest 107925 = true := by kernel_check_true
private theorem target107925 : target (flat 107925) = 45480 := of_decide_eq_true (by kernel_check_true)

private theorem move107926 : moveTest 107926 = true := by kernel_check_true
private theorem target107926 : target (flat 107926) = 45496 := of_decide_eq_true (by kernel_check_true)

private theorem move107927 : moveTest 107927 = true := by kernel_check_true
private theorem target107927 : target (flat 107927) = 45503 := of_decide_eq_true (by kernel_check_true)

private theorem move107928 : moveTest 107928 = true := by kernel_check_true
private theorem target107928 : target (flat 107928) = 45458 := of_decide_eq_true (by kernel_check_true)

private theorem move107929 : moveTest 107929 = true := by kernel_check_true
private theorem target107929 : target (flat 107929) = 45504 := of_decide_eq_true (by kernel_check_true)

private theorem move107930 : moveTest 107930 = true := by kernel_check_true
private theorem target107930 : target (flat 107930) = 45483 := of_decide_eq_true (by kernel_check_true)

private theorem move107931 : moveTest 107931 = true := by kernel_check_true
private theorem target107931 : target (flat 107931) = 45497 := of_decide_eq_true (by kernel_check_true)

private theorem move107932 : moveTest 107932 = true := by kernel_check_true
private theorem target107932 : target (flat 107932) = 45484 := of_decide_eq_true (by kernel_check_true)

private theorem move107933 : moveTest 107933 = true := by kernel_check_true
private theorem target107933 : target (flat 107933) = 45498 := of_decide_eq_true (by kernel_check_true)

private theorem move107934 : moveTest 107934 = true := by kernel_check_true
private theorem target107934 : target (flat 107934) = 45479 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 107919 ≤ a) (hi : a < 107935) :
    CheckedAddress a := by
  have choice : a = 107919 ∨ a = 107920 ∨ a = 107921 ∨ a = 107922 ∨ a = 107923 ∨ a = 107924 ∨ a = 107925 ∨ a = 107926 ∨ a = 107927 ∨ a = 107928 ∨ a = 107929 ∨ a = 107930 ∨ a = 107931 ∨ a = 107932 ∨ a = 107933 ∨ a = 107934 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107919]
    exact ⟨move107919, price45498⟩
  · unfold CheckedAddress
    rw [target107920]
    exact ⟨move107920, price45480⟩
  · unfold CheckedAddress
    rw [target107921]
    exact ⟨move107921, price45496⟩
  · unfold CheckedAddress
    rw [target107922]
    exact ⟨move107922, price45505⟩
  · unfold CheckedAddress
    rw [target107923]
    exact ⟨move107923, price45460⟩
  · unfold CheckedAddress
    rw [target107924]
    exact ⟨move107924, price45485⟩
  · unfold CheckedAddress
    rw [target107925]
    exact ⟨move107925, price45480⟩
  · unfold CheckedAddress
    rw [target107926]
    exact ⟨move107926, price45496⟩
  · unfold CheckedAddress
    rw [target107927]
    exact ⟨move107927, price45503⟩
  · unfold CheckedAddress
    rw [target107928]
    exact ⟨move107928, price45458⟩
  · unfold CheckedAddress
    rw [target107929]
    exact ⟨move107929, price45504⟩
  · unfold CheckedAddress
    rw [target107930]
    exact ⟨move107930, price45483⟩
  · unfold CheckedAddress
    rw [target107931]
    exact ⟨move107931, price45497⟩
  · unfold CheckedAddress
    rw [target107932]
    exact ⟨move107932, price45484⟩
  · unfold CheckedAddress
    rw [target107933]
    exact ⟨move107933, price45498⟩
  · unfold CheckedAddress
    rw [target107934]
    exact ⟨move107934, price45479⟩

end Levine.RankThreeLowCharts.Chart1051
