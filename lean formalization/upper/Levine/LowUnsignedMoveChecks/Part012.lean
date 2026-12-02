import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom6144 : Covers moveAt 6144 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6176 : Covers moveAt 6176 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6208 : Covers moveAt 6208 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6240 : Covers moveAt 6240 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6272 : Covers moveAt 6272 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6304 : Covers moveAt 6304 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6336 : Covers moveAt 6336 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6368 : Covers moveAt 6368 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6400 : Covers moveAt 6400 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6432 : Covers moveAt 6432 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6464 : Covers moveAt 6464 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6496 : Covers moveAt 6496 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6528 : Covers moveAt 6528 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6560 : Covers moveAt 6560 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6592 : Covers moveAt 6592 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6624 : Covers moveAt 6624 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart012 : Covers moveAt 6144 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom6144 moveAtFrom6176) (covers_join moveAtFrom6208 moveAtFrom6240)) (covers_join (covers_join moveAtFrom6272 moveAtFrom6304) (covers_join moveAtFrom6336 moveAtFrom6368))) (covers_join (covers_join (covers_join moveAtFrom6400 moveAtFrom6432) (covers_join moveAtFrom6464 moveAtFrom6496)) (covers_join (covers_join moveAtFrom6528 moveAtFrom6560) (covers_join moveAtFrom6592 moveAtFrom6624))))

end Levine.LowUnsigned
