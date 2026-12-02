import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom7168 : Covers moveAt 7168 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7200 : Covers moveAt 7200 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7232 : Covers moveAt 7232 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7264 : Covers moveAt 7264 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7296 : Covers moveAt 7296 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7328 : Covers moveAt 7328 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7360 : Covers moveAt 7360 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7392 : Covers moveAt 7392 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7424 : Covers moveAt 7424 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7456 : Covers moveAt 7456 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7488 : Covers moveAt 7488 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7520 : Covers moveAt 7520 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7552 : Covers moveAt 7552 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7584 : Covers moveAt 7584 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7616 : Covers moveAt 7616 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7648 : Covers moveAt 7648 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart014 : Covers moveAt 7168 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom7168 moveAtFrom7200) (covers_join moveAtFrom7232 moveAtFrom7264)) (covers_join (covers_join moveAtFrom7296 moveAtFrom7328) (covers_join moveAtFrom7360 moveAtFrom7392))) (covers_join (covers_join (covers_join moveAtFrom7424 moveAtFrom7456) (covers_join moveAtFrom7488 moveAtFrom7520)) (covers_join (covers_join moveAtFrom7552 moveAtFrom7584) (covers_join moveAtFrom7616 moveAtFrom7648))))

end Levine.LowUnsigned
