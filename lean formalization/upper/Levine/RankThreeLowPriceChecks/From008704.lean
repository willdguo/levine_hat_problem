import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile8704 : Holds test 8704 8708 :=
  @tile test 8704 4 (by kernel_check_true)

private theorem tile8708 : Holds test 8708 8712 :=
  @tile test 8708 4 (by kernel_check_true)

private theorem tile8712 : Holds test 8712 8716 :=
  @tile test 8712 4 (by kernel_check_true)

private theorem tile8716 : Holds test 8716 8720 :=
  @tile test 8716 4 (by kernel_check_true)

private theorem tile8720 : Holds test 8720 8724 :=
  @tile test 8720 4 (by kernel_check_true)

private theorem tile8724 : Holds test 8724 8728 :=
  @tile test 8724 4 (by kernel_check_true)

private theorem tile8728 : Holds test 8728 8732 :=
  @tile test 8728 4 (by kernel_check_true)

private theorem tile8732 : Holds test 8732 8736 :=
  @tile test 8732 4 (by kernel_check_true)

private theorem tile8736 : Holds test 8736 8740 :=
  @tile test 8736 4 (by kernel_check_true)

private theorem tile8740 : Holds test 8740 8744 :=
  @tile test 8740 4 (by kernel_check_true)

private theorem tile8744 : Holds test 8744 8748 :=
  @tile test 8744 4 (by kernel_check_true)

private theorem tile8748 : Holds test 8748 8752 :=
  @tile test 8748 4 (by kernel_check_true)

private theorem tile8752 : Holds test 8752 8756 :=
  @tile test 8752 4 (by kernel_check_true)

private theorem tile8756 : Holds test 8756 8760 :=
  @tile test 8756 4 (by kernel_check_true)

private theorem tile8760 : Holds test 8760 8764 :=
  @tile test 8760 4 (by kernel_check_true)

private theorem tile8764 : Holds test 8764 8768 :=
  @tile test 8764 4 (by kernel_check_true)

private theorem tile8768 : Holds test 8768 8772 :=
  @tile test 8768 4 (by kernel_check_true)

private theorem tile8772 : Holds test 8772 8776 :=
  @tile test 8772 4 (by kernel_check_true)

private theorem tile8776 : Holds test 8776 8780 :=
  @tile test 8776 4 (by kernel_check_true)

private theorem tile8780 : Holds test 8780 8784 :=
  @tile test 8780 4 (by kernel_check_true)

private theorem tile8784 : Holds test 8784 8788 :=
  @tile test 8784 4 (by kernel_check_true)

private theorem tile8788 : Holds test 8788 8792 :=
  @tile test 8788 4 (by kernel_check_true)

private theorem tile8792 : Holds test 8792 8796 :=
  @tile test 8792 4 (by kernel_check_true)

private theorem tile8796 : Holds test 8796 8800 :=
  @tile test 8796 4 (by kernel_check_true)

private theorem tile8800 : Holds test 8800 8804 :=
  @tile test 8800 4 (by kernel_check_true)

private theorem tile8804 : Holds test 8804 8808 :=
  @tile test 8804 4 (by kernel_check_true)

private theorem tile8808 : Holds test 8808 8812 :=
  @tile test 8808 4 (by kernel_check_true)

private theorem tile8812 : Holds test 8812 8816 :=
  @tile test 8812 4 (by kernel_check_true)

private theorem tile8816 : Holds test 8816 8820 :=
  @tile test 8816 4 (by kernel_check_true)

private theorem tile8820 : Holds test 8820 8824 :=
  @tile test 8820 4 (by kernel_check_true)

private theorem tile8824 : Holds test 8824 8828 :=
  @tile test 8824 4 (by kernel_check_true)

private theorem tile8828 : Holds test 8828 8832 :=
  @tile test 8828 4 (by kernel_check_true)

private theorem tile8832 : Holds test 8832 8836 :=
  @tile test 8832 4 (by kernel_check_true)

private theorem tile8836 : Holds test 8836 8840 :=
  @tile test 8836 4 (by kernel_check_true)

private theorem tile8840 : Holds test 8840 8844 :=
  @tile test 8840 4 (by kernel_check_true)

private theorem tile8844 : Holds test 8844 8848 :=
  @tile test 8844 4 (by kernel_check_true)

private theorem tile8848 : Holds test 8848 8852 :=
  @tile test 8848 4 (by kernel_check_true)

private theorem tile8852 : Holds test 8852 8856 :=
  @tile test 8852 4 (by kernel_check_true)

private theorem tile8856 : Holds test 8856 8860 :=
  @tile test 8856 4 (by kernel_check_true)

private theorem tile8860 : Holds test 8860 8864 :=
  @tile test 8860 4 (by kernel_check_true)

private theorem tile8864 : Holds test 8864 8868 :=
  @tile test 8864 4 (by kernel_check_true)

private theorem tile8868 : Holds test 8868 8872 :=
  @tile test 8868 4 (by kernel_check_true)

private theorem tile8872 : Holds test 8872 8876 :=
  @tile test 8872 4 (by kernel_check_true)

private theorem tile8876 : Holds test 8876 8880 :=
  @tile test 8876 4 (by kernel_check_true)

private theorem tile8880 : Holds test 8880 8884 :=
  @tile test 8880 4 (by kernel_check_true)

private theorem tile8884 : Holds test 8884 8888 :=
  @tile test 8884 4 (by kernel_check_true)

private theorem tile8888 : Holds test 8888 8892 :=
  @tile test 8888 4 (by kernel_check_true)

private theorem tile8892 : Holds test 8892 8896 :=
  @tile test 8892 4 (by kernel_check_true)

private theorem tile8896 : Holds test 8896 8900 :=
  @tile test 8896 4 (by kernel_check_true)

private theorem tile8900 : Holds test 8900 8904 :=
  @tile test 8900 4 (by kernel_check_true)

private theorem tile8904 : Holds test 8904 8908 :=
  @tile test 8904 4 (by kernel_check_true)

private theorem tile8908 : Holds test 8908 8912 :=
  @tile test 8908 4 (by kernel_check_true)

private theorem tile8912 : Holds test 8912 8916 :=
  @tile test 8912 4 (by kernel_check_true)

private theorem tile8916 : Holds test 8916 8920 :=
  @tile test 8916 4 (by kernel_check_true)

private theorem tile8920 : Holds test 8920 8924 :=
  @tile test 8920 4 (by kernel_check_true)

private theorem tile8924 : Holds test 8924 8928 :=
  @tile test 8924 4 (by kernel_check_true)

private theorem tile8928 : Holds test 8928 8932 :=
  @tile test 8928 4 (by kernel_check_true)

private theorem tile8932 : Holds test 8932 8936 :=
  @tile test 8932 4 (by kernel_check_true)

private theorem tile8936 : Holds test 8936 8940 :=
  @tile test 8936 4 (by kernel_check_true)

private theorem tile8940 : Holds test 8940 8944 :=
  @tile test 8940 4 (by kernel_check_true)

private theorem tile8944 : Holds test 8944 8948 :=
  @tile test 8944 4 (by kernel_check_true)

private theorem tile8948 : Holds test 8948 8952 :=
  @tile test 8948 4 (by kernel_check_true)

private theorem tile8952 : Holds test 8952 8956 :=
  @tile test 8952 4 (by kernel_check_true)

private theorem tile8956 : Holds test 8956 8957 :=
  @tile test 8956 1 (by kernel_check_true)

private theorem tile8957 : Holds test 8957 8958 :=
  @tile test 8957 1 (by kernel_check_true)

private theorem tile8958 : Holds test 8958 8959 :=
  @tile test 8958 1 (by kernel_check_true)

private theorem tile8959 : Holds test 8959 8960 :=
  @tile test 8959 1 (by kernel_check_true)

theorem rows8704 : Holds test 8704 8960 :=
  (join (join (join (join (join (join tile8704 tile8708) (join tile8712 tile8716)) (join (join tile8720 tile8724) (join tile8728 tile8732))) (join (join (join tile8736 tile8740) (join tile8744 tile8748)) (join (join tile8752 tile8756) (join tile8760 tile8764)))) (join (join (join (join tile8768 tile8772) (join tile8776 tile8780)) (join (join tile8784 tile8788) (join tile8792 tile8796))) (join (join (join tile8800 tile8804) (join tile8808 tile8812)) (join (join tile8816 tile8820) (join tile8824 (join tile8828 tile8832)))))) (join (join (join (join (join tile8836 tile8840) (join tile8844 tile8848)) (join (join tile8852 tile8856) (join tile8860 tile8864))) (join (join (join tile8868 tile8872) (join tile8876 tile8880)) (join (join tile8884 tile8888) (join tile8892 (join tile8896 tile8900))))) (join (join (join (join tile8904 tile8908) (join tile8912 tile8916)) (join (join tile8920 tile8924) (join tile8928 tile8932))) (join (join (join tile8936 tile8940) (join tile8944 tile8948)) (join (join tile8952 tile8956) (join tile8957 (join tile8958 tile8959)))))))

end Levine.RankThreeLowModel
