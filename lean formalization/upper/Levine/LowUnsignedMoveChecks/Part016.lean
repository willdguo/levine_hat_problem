import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom8192 : Covers moveAt 8192 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8224 : Covers moveAt 8224 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8256 : Covers moveAt 8256 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8288 : Covers moveAt 8288 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8320 : Covers moveAt 8320 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8352 : Covers moveAt 8352 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8384 : Covers moveAt 8384 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8416 : Covers moveAt 8416 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8448 : Covers moveAt 8448 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8480 : Covers moveAt 8480 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8512 : Covers moveAt 8512 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8544 : Covers moveAt 8544 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8576 : Covers moveAt 8576 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8608 : Covers moveAt 8608 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8640 : Covers moveAt 8640 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8672 : Covers moveAt 8672 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart016 : Covers moveAt 8192 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom8192 moveAtFrom8224) (covers_join moveAtFrom8256 moveAtFrom8288)) (covers_join (covers_join moveAtFrom8320 moveAtFrom8352) (covers_join moveAtFrom8384 moveAtFrom8416))) (covers_join (covers_join (covers_join moveAtFrom8448 moveAtFrom8480) (covers_join moveAtFrom8512 moveAtFrom8544)) (covers_join (covers_join moveAtFrom8576 moveAtFrom8608) (covers_join moveAtFrom8640 moveAtFrom8672))))

end Levine.LowUnsigned
