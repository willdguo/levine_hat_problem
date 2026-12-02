import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom4608 : Covers moveAt 4608 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4640 : Covers moveAt 4640 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4672 : Covers moveAt 4672 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4704 : Covers moveAt 4704 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4736 : Covers moveAt 4736 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4768 : Covers moveAt 4768 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4800 : Covers moveAt 4800 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4832 : Covers moveAt 4832 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4864 : Covers moveAt 4864 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4896 : Covers moveAt 4896 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4928 : Covers moveAt 4928 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4960 : Covers moveAt 4960 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4992 : Covers moveAt 4992 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5024 : Covers moveAt 5024 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5056 : Covers moveAt 5056 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5088 : Covers moveAt 5088 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart009 : Covers moveAt 4608 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom4608 moveAtFrom4640) (covers_join moveAtFrom4672 moveAtFrom4704)) (covers_join (covers_join moveAtFrom4736 moveAtFrom4768) (covers_join moveAtFrom4800 moveAtFrom4832))) (covers_join (covers_join (covers_join moveAtFrom4864 moveAtFrom4896) (covers_join moveAtFrom4928 moveAtFrom4960)) (covers_join (covers_join moveAtFrom4992 moveAtFrom5024) (covers_join moveAtFrom5056 moveAtFrom5088))))

end Levine.LowUnsigned
