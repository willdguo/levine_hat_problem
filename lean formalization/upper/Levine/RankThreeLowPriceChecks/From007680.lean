import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile7680 : Holds test 7680 7684 :=
  @tile test 7680 4 (by kernel_check_true)

private theorem tile7684 : Holds test 7684 7688 :=
  @tile test 7684 4 (by kernel_check_true)

private theorem tile7688 : Holds test 7688 7692 :=
  @tile test 7688 4 (by kernel_check_true)

private theorem tile7692 : Holds test 7692 7696 :=
  @tile test 7692 4 (by kernel_check_true)

private theorem tile7696 : Holds test 7696 7700 :=
  @tile test 7696 4 (by kernel_check_true)

private theorem tile7700 : Holds test 7700 7704 :=
  @tile test 7700 4 (by kernel_check_true)

private theorem tile7704 : Holds test 7704 7708 :=
  @tile test 7704 4 (by kernel_check_true)

private theorem tile7708 : Holds test 7708 7712 :=
  @tile test 7708 4 (by kernel_check_true)

private theorem tile7712 : Holds test 7712 7716 :=
  @tile test 7712 4 (by kernel_check_true)

private theorem tile7716 : Holds test 7716 7720 :=
  @tile test 7716 4 (by kernel_check_true)

private theorem tile7720 : Holds test 7720 7724 :=
  @tile test 7720 4 (by kernel_check_true)

private theorem tile7724 : Holds test 7724 7728 :=
  @tile test 7724 4 (by kernel_check_true)

private theorem tile7728 : Holds test 7728 7732 :=
  @tile test 7728 4 (by kernel_check_true)

private theorem tile7732 : Holds test 7732 7736 :=
  @tile test 7732 4 (by kernel_check_true)

private theorem tile7736 : Holds test 7736 7740 :=
  @tile test 7736 4 (by kernel_check_true)

private theorem tile7740 : Holds test 7740 7744 :=
  @tile test 7740 4 (by kernel_check_true)

private theorem tile7744 : Holds test 7744 7748 :=
  @tile test 7744 4 (by kernel_check_true)

private theorem tile7748 : Holds test 7748 7752 :=
  @tile test 7748 4 (by kernel_check_true)

private theorem tile7752 : Holds test 7752 7756 :=
  @tile test 7752 4 (by kernel_check_true)

private theorem tile7756 : Holds test 7756 7760 :=
  @tile test 7756 4 (by kernel_check_true)

private theorem tile7760 : Holds test 7760 7764 :=
  @tile test 7760 4 (by kernel_check_true)

private theorem tile7764 : Holds test 7764 7768 :=
  @tile test 7764 4 (by kernel_check_true)

private theorem tile7768 : Holds test 7768 7772 :=
  @tile test 7768 4 (by kernel_check_true)

private theorem tile7772 : Holds test 7772 7776 :=
  @tile test 7772 4 (by kernel_check_true)

private theorem tile7776 : Holds test 7776 7780 :=
  @tile test 7776 4 (by kernel_check_true)

private theorem tile7780 : Holds test 7780 7784 :=
  @tile test 7780 4 (by kernel_check_true)

private theorem tile7784 : Holds test 7784 7788 :=
  @tile test 7784 4 (by kernel_check_true)

private theorem tile7788 : Holds test 7788 7792 :=
  @tile test 7788 4 (by kernel_check_true)

private theorem tile7792 : Holds test 7792 7796 :=
  @tile test 7792 4 (by kernel_check_true)

private theorem tile7796 : Holds test 7796 7800 :=
  @tile test 7796 4 (by kernel_check_true)

private theorem tile7800 : Holds test 7800 7804 :=
  @tile test 7800 4 (by kernel_check_true)

private theorem tile7804 : Holds test 7804 7808 :=
  @tile test 7804 4 (by kernel_check_true)

private theorem tile7808 : Holds test 7808 7812 :=
  @tile test 7808 4 (by kernel_check_true)

private theorem tile7812 : Holds test 7812 7816 :=
  @tile test 7812 4 (by kernel_check_true)

private theorem tile7816 : Holds test 7816 7820 :=
  @tile test 7816 4 (by kernel_check_true)

private theorem tile7820 : Holds test 7820 7824 :=
  @tile test 7820 4 (by kernel_check_true)

private theorem tile7824 : Holds test 7824 7828 :=
  @tile test 7824 4 (by kernel_check_true)

private theorem tile7828 : Holds test 7828 7832 :=
  @tile test 7828 4 (by kernel_check_true)

private theorem tile7832 : Holds test 7832 7836 :=
  @tile test 7832 4 (by kernel_check_true)

private theorem tile7836 : Holds test 7836 7840 :=
  @tile test 7836 4 (by kernel_check_true)

private theorem tile7840 : Holds test 7840 7844 :=
  @tile test 7840 4 (by kernel_check_true)

private theorem tile7844 : Holds test 7844 7848 :=
  @tile test 7844 4 (by kernel_check_true)

private theorem tile7848 : Holds test 7848 7852 :=
  @tile test 7848 4 (by kernel_check_true)

private theorem tile7852 : Holds test 7852 7856 :=
  @tile test 7852 4 (by kernel_check_true)

private theorem tile7856 : Holds test 7856 7860 :=
  @tile test 7856 4 (by kernel_check_true)

private theorem tile7860 : Holds test 7860 7864 :=
  @tile test 7860 4 (by kernel_check_true)

private theorem tile7864 : Holds test 7864 7868 :=
  @tile test 7864 4 (by kernel_check_true)

private theorem tile7868 : Holds test 7868 7872 :=
  @tile test 7868 4 (by kernel_check_true)

private theorem tile7872 : Holds test 7872 7876 :=
  @tile test 7872 4 (by kernel_check_true)

private theorem tile7876 : Holds test 7876 7880 :=
  @tile test 7876 4 (by kernel_check_true)

private theorem tile7880 : Holds test 7880 7884 :=
  @tile test 7880 4 (by kernel_check_true)

private theorem tile7884 : Holds test 7884 7888 :=
  @tile test 7884 4 (by kernel_check_true)

private theorem tile7888 : Holds test 7888 7892 :=
  @tile test 7888 4 (by kernel_check_true)

private theorem tile7892 : Holds test 7892 7896 :=
  @tile test 7892 4 (by kernel_check_true)

private theorem tile7896 : Holds test 7896 7900 :=
  @tile test 7896 4 (by kernel_check_true)

private theorem tile7900 : Holds test 7900 7904 :=
  @tile test 7900 4 (by kernel_check_true)

private theorem tile7904 : Holds test 7904 7908 :=
  @tile test 7904 4 (by kernel_check_true)

private theorem tile7908 : Holds test 7908 7912 :=
  @tile test 7908 4 (by kernel_check_true)

private theorem tile7912 : Holds test 7912 7916 :=
  @tile test 7912 4 (by kernel_check_true)

private theorem tile7916 : Holds test 7916 7920 :=
  @tile test 7916 4 (by kernel_check_true)

private theorem tile7920 : Holds test 7920 7924 :=
  @tile test 7920 4 (by kernel_check_true)

private theorem tile7924 : Holds test 7924 7928 :=
  @tile test 7924 4 (by kernel_check_true)

private theorem tile7928 : Holds test 7928 7932 :=
  @tile test 7928 4 (by kernel_check_true)

private theorem tile7932 : Holds test 7932 7936 :=
  @tile test 7932 4 (by kernel_check_true)

theorem rows7680 : Holds test 7680 7936 :=
  (join (join (join (join (join (join tile7680 tile7684) (join tile7688 tile7692)) (join (join tile7696 tile7700) (join tile7704 tile7708))) (join (join (join tile7712 tile7716) (join tile7720 tile7724)) (join (join tile7728 tile7732) (join tile7736 tile7740)))) (join (join (join (join tile7744 tile7748) (join tile7752 tile7756)) (join (join tile7760 tile7764) (join tile7768 tile7772))) (join (join (join tile7776 tile7780) (join tile7784 tile7788)) (join (join tile7792 tile7796) (join tile7800 tile7804))))) (join (join (join (join (join tile7808 tile7812) (join tile7816 tile7820)) (join (join tile7824 tile7828) (join tile7832 tile7836))) (join (join (join tile7840 tile7844) (join tile7848 tile7852)) (join (join tile7856 tile7860) (join tile7864 tile7868)))) (join (join (join (join tile7872 tile7876) (join tile7880 tile7884)) (join (join tile7888 tile7892) (join tile7896 tile7900))) (join (join (join tile7904 tile7908) (join tile7912 tile7916)) (join (join tile7920 tile7924) (join tile7928 tile7932))))))

end Levine.RankThreeLowModel
