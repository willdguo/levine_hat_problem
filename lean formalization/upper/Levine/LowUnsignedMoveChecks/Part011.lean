import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom5632 : Covers moveAt 5632 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5664 : Covers moveAt 5664 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5696 : Covers moveAt 5696 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5728 : Covers moveAt 5728 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5760 : Covers moveAt 5760 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5792 : Covers moveAt 5792 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5824 : Covers moveAt 5824 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5856 : Covers moveAt 5856 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5888 : Covers moveAt 5888 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5920 : Covers moveAt 5920 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5952 : Covers moveAt 5952 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5984 : Covers moveAt 5984 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6016 : Covers moveAt 6016 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6048 : Covers moveAt 6048 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6080 : Covers moveAt 6080 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6112 : Covers moveAt 6112 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart011 : Covers moveAt 5632 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom5632 moveAtFrom5664) (covers_join moveAtFrom5696 moveAtFrom5728)) (covers_join (covers_join moveAtFrom5760 moveAtFrom5792) (covers_join moveAtFrom5824 moveAtFrom5856))) (covers_join (covers_join (covers_join moveAtFrom5888 moveAtFrom5920) (covers_join moveAtFrom5952 moveAtFrom5984)) (covers_join (covers_join moveAtFrom6016 moveAtFrom6048) (covers_join moveAtFrom6080 moveAtFrom6112))))

end Levine.LowUnsigned
