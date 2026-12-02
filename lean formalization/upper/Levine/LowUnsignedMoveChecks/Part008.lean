import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom4096 : Covers moveAt 4096 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4128 : Covers moveAt 4128 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4160 : Covers moveAt 4160 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4192 : Covers moveAt 4192 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4224 : Covers moveAt 4224 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4256 : Covers moveAt 4256 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4288 : Covers moveAt 4288 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4320 : Covers moveAt 4320 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4352 : Covers moveAt 4352 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4384 : Covers moveAt 4384 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4416 : Covers moveAt 4416 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4448 : Covers moveAt 4448 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4480 : Covers moveAt 4480 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4512 : Covers moveAt 4512 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4544 : Covers moveAt 4544 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom4576 : Covers moveAt 4576 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart008 : Covers moveAt 4096 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom4096 moveAtFrom4128) (covers_join moveAtFrom4160 moveAtFrom4192)) (covers_join (covers_join moveAtFrom4224 moveAtFrom4256) (covers_join moveAtFrom4288 moveAtFrom4320))) (covers_join (covers_join (covers_join moveAtFrom4352 moveAtFrom4384) (covers_join moveAtFrom4416 moveAtFrom4448)) (covers_join (covers_join moveAtFrom4480 moveAtFrom4512) (covers_join moveAtFrom4544 moveAtFrom4576))))

end Levine.LowUnsigned
