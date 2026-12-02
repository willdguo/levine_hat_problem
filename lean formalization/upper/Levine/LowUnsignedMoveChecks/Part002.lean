import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom1024 : Covers moveAt 1024 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1056 : Covers moveAt 1056 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1088 : Covers moveAt 1088 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1120 : Covers moveAt 1120 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1152 : Covers moveAt 1152 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1184 : Covers moveAt 1184 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1216 : Covers moveAt 1216 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1248 : Covers moveAt 1248 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1280 : Covers moveAt 1280 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1312 : Covers moveAt 1312 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1344 : Covers moveAt 1344 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1376 : Covers moveAt 1376 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1408 : Covers moveAt 1408 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1440 : Covers moveAt 1440 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1472 : Covers moveAt 1472 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1504 : Covers moveAt 1504 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart002 : Covers moveAt 1024 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom1024 moveAtFrom1056) (covers_join moveAtFrom1088 moveAtFrom1120)) (covers_join (covers_join moveAtFrom1152 moveAtFrom1184) (covers_join moveAtFrom1216 moveAtFrom1248))) (covers_join (covers_join (covers_join moveAtFrom1280 moveAtFrom1312) (covers_join moveAtFrom1344 moveAtFrom1376)) (covers_join (covers_join moveAtFrom1408 moveAtFrom1440) (covers_join moveAtFrom1472 moveAtFrom1504))))

end Levine.LowUnsigned
