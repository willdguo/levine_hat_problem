import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom2560 : Covers moveAt 2560 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2592 : Covers moveAt 2592 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2624 : Covers moveAt 2624 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2656 : Covers moveAt 2656 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2688 : Covers moveAt 2688 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2720 : Covers moveAt 2720 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2752 : Covers moveAt 2752 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2784 : Covers moveAt 2784 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2816 : Covers moveAt 2816 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2848 : Covers moveAt 2848 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2880 : Covers moveAt 2880 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2912 : Covers moveAt 2912 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2944 : Covers moveAt 2944 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2976 : Covers moveAt 2976 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3008 : Covers moveAt 3008 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3040 : Covers moveAt 3040 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart005 : Covers moveAt 2560 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom2560 moveAtFrom2592) (covers_join moveAtFrom2624 moveAtFrom2656)) (covers_join (covers_join moveAtFrom2688 moveAtFrom2720) (covers_join moveAtFrom2752 moveAtFrom2784))) (covers_join (covers_join (covers_join moveAtFrom2816 moveAtFrom2848) (covers_join moveAtFrom2880 moveAtFrom2912)) (covers_join (covers_join moveAtFrom2944 moveAtFrom2976) (covers_join moveAtFrom3008 moveAtFrom3040))))

end Levine.LowUnsigned
