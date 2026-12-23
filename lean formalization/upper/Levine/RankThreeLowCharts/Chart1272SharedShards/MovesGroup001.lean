import Levine.RankThreeLowCharts.Chart1272SharedShards.Input
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart1272SharedShards.PricesGroup001

namespace Levine.RankThreeLowCharts.Chart1272
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move111825 : moveTest 111825 = true := by kernel_check_true
private theorem target111825 : target (flat 111825) = 47962 := of_decide_eq_true (by kernel_check_true)

private theorem move111826 : moveTest 111826 = true := by kernel_check_true
private theorem target111826 : target (flat 111826) = 47968 := of_decide_eq_true (by kernel_check_true)

private theorem move111827 : moveTest 111827 = true := by kernel_check_true
private theorem target111827 : target (flat 111827) = 47928 := of_decide_eq_true (by kernel_check_true)

private theorem move111828 : moveTest 111828 = true := by kernel_check_true
private theorem target111828 : target (flat 111828) = 47970 := of_decide_eq_true (by kernel_check_true)

private theorem move111829 : moveTest 111829 = true := by kernel_check_true
private theorem target111829 : target (flat 111829) = 47971 := of_decide_eq_true (by kernel_check_true)

private theorem move111830 : moveTest 111830 = true := by kernel_check_true
private theorem target111830 : target (flat 111830) = 47974 := of_decide_eq_true (by kernel_check_true)

private theorem move111831 : moveTest 111831 = true := by kernel_check_true
private theorem target111831 : target (flat 111831) = 47972 := of_decide_eq_true (by kernel_check_true)

private theorem move111832 : moveTest 111832 = true := by kernel_check_true
private theorem target111832 : target (flat 111832) = 47952 := of_decide_eq_true (by kernel_check_true)

private theorem move111833 : moveTest 111833 = true := by kernel_check_true
private theorem target111833 : target (flat 111833) = 47855 := of_decide_eq_true (by kernel_check_true)

private theorem move111834 : moveTest 111834 = true := by kernel_check_true
private theorem target111834 : target (flat 111834) = 47884 := of_decide_eq_true (by kernel_check_true)

private theorem move111835 : moveTest 111835 = true := by kernel_check_true
private theorem target111835 : target (flat 111835) = 47897 := of_decide_eq_true (by kernel_check_true)

private theorem move111836 : moveTest 111836 = true := by kernel_check_true
private theorem target111836 : target (flat 111836) = 47898 := of_decide_eq_true (by kernel_check_true)

private theorem move111837 : moveTest 111837 = true := by kernel_check_true
private theorem target111837 : target (flat 111837) = 47963 := of_decide_eq_true (by kernel_check_true)

private theorem move111838 : moveTest 111838 = true := by kernel_check_true
private theorem target111838 : target (flat 111838) = 47929 := of_decide_eq_true (by kernel_check_true)

private theorem move111839 : moveTest 111839 = true := by kernel_check_true
private theorem target111839 : target (flat 111839) = 47975 := of_decide_eq_true (by kernel_check_true)

private theorem move111840 : moveTest 111840 = true := by kernel_check_true
private theorem target111840 : target (flat 111840) = 47973 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 111825 ≤ a) (hi : a < 111841) :
    CheckedAddress a := by
  have choice : a = 111825 ∨ a = 111826 ∨ a = 111827 ∨ a = 111828 ∨ a = 111829 ∨ a = 111830 ∨ a = 111831 ∨ a = 111832 ∨ a = 111833 ∨ a = 111834 ∨ a = 111835 ∨ a = 111836 ∨ a = 111837 ∨ a = 111838 ∨ a = 111839 ∨ a = 111840 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target111825]
    exact ⟨move111825, price47962⟩
  · unfold CheckedAddress
    rw [target111826]
    exact ⟨move111826, price47968⟩
  · unfold CheckedAddress
    rw [target111827]
    exact ⟨move111827, price47928⟩
  · unfold CheckedAddress
    rw [target111828]
    exact ⟨move111828, price47970⟩
  · unfold CheckedAddress
    rw [target111829]
    exact ⟨move111829, price47971⟩
  · unfold CheckedAddress
    rw [target111830]
    exact ⟨move111830, price47974⟩
  · unfold CheckedAddress
    rw [target111831]
    exact ⟨move111831, price47972⟩
  · unfold CheckedAddress
    rw [target111832]
    exact ⟨move111832, price47952⟩
  · unfold CheckedAddress
    rw [target111833]
    exact ⟨move111833, price47855⟩
  · unfold CheckedAddress
    rw [target111834]
    exact ⟨move111834, price47884⟩
  · unfold CheckedAddress
    rw [target111835]
    exact ⟨move111835, price47897⟩
  · unfold CheckedAddress
    rw [target111836]
    exact ⟨move111836, price47898⟩
  · unfold CheckedAddress
    rw [target111837]
    exact ⟨move111837, price47963⟩
  · unfold CheckedAddress
    rw [target111838]
    exact ⟨move111838, price47929⟩
  · unfold CheckedAddress
    rw [target111839]
    exact ⟨move111839, price47975⟩
  · unfold CheckedAddress
    rw [target111840]
    exact ⟨move111840, price47973⟩

private theorem move111841 : moveTest 111841 = true := by kernel_check_true
private theorem target111841 : target (flat 111841) = 47887 := of_decide_eq_true (by kernel_check_true)

private theorem move111842 : moveTest 111842 = true := by kernel_check_true
private theorem target111842 : target (flat 111842) = 47953 := of_decide_eq_true (by kernel_check_true)

private theorem move111843 : moveTest 111843 = true := by kernel_check_true
private theorem target111843 : target (flat 111843) = 47954 := of_decide_eq_true (by kernel_check_true)

private theorem move111844 : moveTest 111844 = true := by kernel_check_true
private theorem target111844 : target (flat 111844) = 47846 := of_decide_eq_true (by kernel_check_true)

private theorem move111845 : moveTest 111845 = true := by kernel_check_true
private theorem target111845 : target (flat 111845) = 47894 := of_decide_eq_true (by kernel_check_true)

private theorem move111846 : moveTest 111846 = true := by kernel_check_true
private theorem target111846 : target (flat 111846) = 47934 := of_decide_eq_true (by kernel_check_true)

private theorem move111847 : moveTest 111847 = true := by kernel_check_true
private theorem target111847 : target (flat 111847) = 47895 := of_decide_eq_true (by kernel_check_true)

private theorem move111848 : moveTest 111848 = true := by kernel_check_true
private theorem target111848 : target (flat 111848) = 47896 := of_decide_eq_true (by kernel_check_true)

private theorem move111849 : moveTest 111849 = true := by kernel_check_true
private theorem target111849 : target (flat 111849) = 47935 := of_decide_eq_true (by kernel_check_true)

private theorem move111850 : moveTest 111850 = true := by kernel_check_true
private theorem target111850 : target (flat 111850) = 47949 := of_decide_eq_true (by kernel_check_true)

private theorem move111851 : moveTest 111851 = true := by kernel_check_true
private theorem target111851 : target (flat 111851) = 47950 := of_decide_eq_true (by kernel_check_true)

private theorem move111852 : moveTest 111852 = true := by kernel_check_true
private theorem target111852 : target (flat 111852) = 47893 := of_decide_eq_true (by kernel_check_true)

private theorem move111853 : moveTest 111853 = true := by kernel_check_true
private theorem target111853 : target (flat 111853) = 47927 := of_decide_eq_true (by kernel_check_true)

private theorem move111854 : moveTest 111854 = true := by kernel_check_true
private theorem target111854 : target (flat 111854) = 47966 := of_decide_eq_true (by kernel_check_true)

private theorem move111855 : moveTest 111855 = true := by kernel_check_true
private theorem target111855 : target (flat 111855) = 47881 := of_decide_eq_true (by kernel_check_true)

private theorem move111856 : moveTest 111856 = true := by kernel_check_true
private theorem target111856 : target (flat 111856) = 47948 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 111841 ≤ a) (hi : a < 111857) :
    CheckedAddress a := by
  have choice : a = 111841 ∨ a = 111842 ∨ a = 111843 ∨ a = 111844 ∨ a = 111845 ∨ a = 111846 ∨ a = 111847 ∨ a = 111848 ∨ a = 111849 ∨ a = 111850 ∨ a = 111851 ∨ a = 111852 ∨ a = 111853 ∨ a = 111854 ∨ a = 111855 ∨ a = 111856 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target111841]
    exact ⟨move111841, price47887⟩
  · unfold CheckedAddress
    rw [target111842]
    exact ⟨move111842, price47953⟩
  · unfold CheckedAddress
    rw [target111843]
    exact ⟨move111843, price47954⟩
  · unfold CheckedAddress
    rw [target111844]
    exact ⟨move111844, price47846⟩
  · unfold CheckedAddress
    rw [target111845]
    exact ⟨move111845, price47894⟩
  · unfold CheckedAddress
    rw [target111846]
    exact ⟨move111846, price47934⟩
  · unfold CheckedAddress
    rw [target111847]
    exact ⟨move111847, price47895⟩
  · unfold CheckedAddress
    rw [target111848]
    exact ⟨move111848, price47896⟩
  · unfold CheckedAddress
    rw [target111849]
    exact ⟨move111849, price47935⟩
  · unfold CheckedAddress
    rw [target111850]
    exact ⟨move111850, price47949⟩
  · unfold CheckedAddress
    rw [target111851]
    exact ⟨move111851, price47950⟩
  · unfold CheckedAddress
    rw [target111852]
    exact ⟨move111852, price47893⟩
  · unfold CheckedAddress
    rw [target111853]
    exact ⟨move111853, price47927⟩
  · unfold CheckedAddress
    rw [target111854]
    exact ⟨move111854, price47966⟩
  · unfold CheckedAddress
    rw [target111855]
    exact ⟨move111855, price47881⟩
  · unfold CheckedAddress
    rw [target111856]
    exact ⟨move111856, price47948⟩

private theorem move111857 : moveTest 111857 = true := by kernel_check_true
private theorem target111857 : target (flat 111857) = 47926 := of_decide_eq_true (by kernel_check_true)

private theorem move111858 : moveTest 111858 = true := by kernel_check_true
private theorem target111858 : target (flat 111858) = 47882 := of_decide_eq_true (by kernel_check_true)

private theorem move111859 : moveTest 111859 = true := by kernel_check_true
private theorem target111859 : target (flat 111859) = 47892 := of_decide_eq_true (by kernel_check_true)

private theorem move111860 : moveTest 111860 = true := by kernel_check_true
private theorem target111860 : target (flat 111860) = 47969 := of_decide_eq_true (by kernel_check_true)

private theorem move111861 : moveTest 111861 = true := by kernel_check_true
private theorem target111861 : target (flat 111861) = 47842 := of_decide_eq_true (by kernel_check_true)

private theorem move111862 : moveTest 111862 = true := by kernel_check_true
private theorem target111862 : target (flat 111862) = 47844 := of_decide_eq_true (by kernel_check_true)

private theorem move111863 : moveTest 111863 = true := by kernel_check_true
private theorem target111863 : target (flat 111863) = 47915 := of_decide_eq_true (by kernel_check_true)

private theorem move111864 : moveTest 111864 = true := by kernel_check_true
private theorem target111864 : target (flat 111864) = 47914 := of_decide_eq_true (by kernel_check_true)

private theorem move111865 : moveTest 111865 = true := by kernel_check_true
private theorem target111865 : target (flat 111865) = 47852 := of_decide_eq_true (by kernel_check_true)

private theorem move111866 : moveTest 111866 = true := by kernel_check_true
private theorem target111866 : target (flat 111866) = 47871 := of_decide_eq_true (by kernel_check_true)

private theorem move111867 : moveTest 111867 = true := by kernel_check_true
private theorem target111867 : target (flat 111867) = 47939 := of_decide_eq_true (by kernel_check_true)

private theorem move111868 : moveTest 111868 = true := by kernel_check_true
private theorem target111868 : target (flat 111868) = 47937 := of_decide_eq_true (by kernel_check_true)

private theorem move111869 : moveTest 111869 = true := by kernel_check_true
private theorem target111869 : target (flat 111869) = 47916 := of_decide_eq_true (by kernel_check_true)

private theorem move111870 : moveTest 111870 = true := by kernel_check_true
private theorem target111870 : target (flat 111870) = 47853 := of_decide_eq_true (by kernel_check_true)

private theorem move111871 : moveTest 111871 = true := by kernel_check_true
private theorem target111871 : target (flat 111871) = 47845 := of_decide_eq_true (by kernel_check_true)

private theorem move111872 : moveTest 111872 = true := by kernel_check_true
private theorem target111872 : target (flat 111872) = 47849 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 111857 ≤ a) (hi : a < 111873) :
    CheckedAddress a := by
  have choice : a = 111857 ∨ a = 111858 ∨ a = 111859 ∨ a = 111860 ∨ a = 111861 ∨ a = 111862 ∨ a = 111863 ∨ a = 111864 ∨ a = 111865 ∨ a = 111866 ∨ a = 111867 ∨ a = 111868 ∨ a = 111869 ∨ a = 111870 ∨ a = 111871 ∨ a = 111872 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target111857]
    exact ⟨move111857, price47926⟩
  · unfold CheckedAddress
    rw [target111858]
    exact ⟨move111858, price47882⟩
  · unfold CheckedAddress
    rw [target111859]
    exact ⟨move111859, price47892⟩
  · unfold CheckedAddress
    rw [target111860]
    exact ⟨move111860, price47969⟩
  · unfold CheckedAddress
    rw [target111861]
    exact ⟨move111861, price47842⟩
  · unfold CheckedAddress
    rw [target111862]
    exact ⟨move111862, price47844⟩
  · unfold CheckedAddress
    rw [target111863]
    exact ⟨move111863, price47915⟩
  · unfold CheckedAddress
    rw [target111864]
    exact ⟨move111864, price47914⟩
  · unfold CheckedAddress
    rw [target111865]
    exact ⟨move111865, price47852⟩
  · unfold CheckedAddress
    rw [target111866]
    exact ⟨move111866, price47871⟩
  · unfold CheckedAddress
    rw [target111867]
    exact ⟨move111867, price47939⟩
  · unfold CheckedAddress
    rw [target111868]
    exact ⟨move111868, price47937⟩
  · unfold CheckedAddress
    rw [target111869]
    exact ⟨move111869, price47916⟩
  · unfold CheckedAddress
    rw [target111870]
    exact ⟨move111870, price47853⟩
  · unfold CheckedAddress
    rw [target111871]
    exact ⟨move111871, price47845⟩
  · unfold CheckedAddress
    rw [target111872]
    exact ⟨move111872, price47849⟩

private theorem move111873 : moveTest 111873 = true := by kernel_check_true
private theorem target111873 : target (flat 111873) = 47938 := of_decide_eq_true (by kernel_check_true)

private theorem move111874 : moveTest 111874 = true := by kernel_check_true
private theorem target111874 : target (flat 111874) = 47848 := of_decide_eq_true (by kernel_check_true)

private theorem move111875 : moveTest 111875 = true := by kernel_check_true
private theorem target111875 : target (flat 111875) = 47870 := of_decide_eq_true (by kernel_check_true)

private theorem move111876 : moveTest 111876 = true := by kernel_check_true
private theorem target111876 : target (flat 111876) = 47843 := of_decide_eq_true (by kernel_check_true)

private theorem move111877 : moveTest 111877 = true := by kernel_check_true
private theorem target111877 : target (flat 111877) = 47909 := of_decide_eq_true (by kernel_check_true)

private theorem move111878 : moveTest 111878 = true := by kernel_check_true
private theorem target111878 : target (flat 111878) = 47908 := of_decide_eq_true (by kernel_check_true)

private theorem move111879 : moveTest 111879 = true := by kernel_check_true
private theorem target111879 : target (flat 111879) = 47861 := of_decide_eq_true (by kernel_check_true)

private theorem move111880 : moveTest 111880 = true := by kernel_check_true
private theorem target111880 : target (flat 111880) = 47960 := of_decide_eq_true (by kernel_check_true)

private theorem move111881 : moveTest 111881 = true := by kernel_check_true
private theorem target111881 : target (flat 111881) = 47961 := of_decide_eq_true (by kernel_check_true)

private theorem move111882 : moveTest 111882 = true := by kernel_check_true
private theorem target111882 : target (flat 111882) = 47982 := of_decide_eq_true (by kernel_check_true)

private theorem move111883 : moveTest 111883 = true := by kernel_check_true
private theorem target111883 : target (flat 111883) = 47983 := of_decide_eq_true (by kernel_check_true)

private theorem move111884 : moveTest 111884 = true := by kernel_check_true
private theorem target111884 : target (flat 111884) = 47917 := of_decide_eq_true (by kernel_check_true)

private theorem move111885 : moveTest 111885 = true := by kernel_check_true
private theorem target111885 : target (flat 111885) = 47913 := of_decide_eq_true (by kernel_check_true)

private theorem move111886 : moveTest 111886 = true := by kernel_check_true
private theorem target111886 : target (flat 111886) = 47911 := of_decide_eq_true (by kernel_check_true)

private theorem move111887 : moveTest 111887 = true := by kernel_check_true
private theorem target111887 : target (flat 111887) = 47847 := of_decide_eq_true (by kernel_check_true)

private theorem move111888 : moveTest 111888 = true := by kernel_check_true
private theorem target111888 : target (flat 111888) = 47912 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 111873 ≤ a) (hi : a < 111889) :
    CheckedAddress a := by
  have choice : a = 111873 ∨ a = 111874 ∨ a = 111875 ∨ a = 111876 ∨ a = 111877 ∨ a = 111878 ∨ a = 111879 ∨ a = 111880 ∨ a = 111881 ∨ a = 111882 ∨ a = 111883 ∨ a = 111884 ∨ a = 111885 ∨ a = 111886 ∨ a = 111887 ∨ a = 111888 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target111873]
    exact ⟨move111873, price47938⟩
  · unfold CheckedAddress
    rw [target111874]
    exact ⟨move111874, price47848⟩
  · unfold CheckedAddress
    rw [target111875]
    exact ⟨move111875, price47870⟩
  · unfold CheckedAddress
    rw [target111876]
    exact ⟨move111876, price47843⟩
  · unfold CheckedAddress
    rw [target111877]
    exact ⟨move111877, price47909⟩
  · unfold CheckedAddress
    rw [target111878]
    exact ⟨move111878, price47908⟩
  · unfold CheckedAddress
    rw [target111879]
    exact ⟨move111879, price47861⟩
  · unfold CheckedAddress
    rw [target111880]
    exact ⟨move111880, price47960⟩
  · unfold CheckedAddress
    rw [target111881]
    exact ⟨move111881, price47961⟩
  · unfold CheckedAddress
    rw [target111882]
    exact ⟨move111882, price47982⟩
  · unfold CheckedAddress
    rw [target111883]
    exact ⟨move111883, price47983⟩
  · unfold CheckedAddress
    rw [target111884]
    exact ⟨move111884, price47917⟩
  · unfold CheckedAddress
    rw [target111885]
    exact ⟨move111885, price47913⟩
  · unfold CheckedAddress
    rw [target111886]
    exact ⟨move111886, price47911⟩
  · unfold CheckedAddress
    rw [target111887]
    exact ⟨move111887, price47847⟩
  · unfold CheckedAddress
    rw [target111888]
    exact ⟨move111888, price47912⟩

end Levine.RankThreeLowCharts.Chart1272
