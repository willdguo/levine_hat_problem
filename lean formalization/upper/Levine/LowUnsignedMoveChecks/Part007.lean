import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom3584 : Covers moveAt 3584 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3616 : Covers moveAt 3616 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3648 : Covers moveAt 3648 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3680 : Covers moveAt 3680 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3712 : Covers moveAt 3712 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3744 : Covers moveAt 3744 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3776 : Covers moveAt 3776 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3808 : Covers moveAt 3808 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3840 : Covers moveAt 3840 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3872 : Covers moveAt 3872 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3904 : Covers moveAt 3904 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3936 : Covers moveAt 3936 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3968 : Covers moveAt 3968 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4000 : Covers moveAt 4000 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4032 : Covers moveAt 4032 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4064 : Covers moveAt 4064 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart007 : Covers moveAt 3584 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom3584 moveAtFrom3616) (covers_join moveAtFrom3648 moveAtFrom3680)) (covers_join (covers_join moveAtFrom3712 moveAtFrom3744) (covers_join moveAtFrom3776 moveAtFrom3808))) (covers_join (covers_join (covers_join moveAtFrom3840 moveAtFrom3872) (covers_join moveAtFrom3904 moveAtFrom3936)) (covers_join (covers_join moveAtFrom3968 moveAtFrom4000) (covers_join moveAtFrom4032 moveAtFrom4064))))

end Levine.LowUnsigned
