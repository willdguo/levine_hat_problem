import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom3072 : Covers moveAt 3072 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3104 : Covers moveAt 3104 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3136 : Covers moveAt 3136 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3168 : Covers moveAt 3168 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3200 : Covers moveAt 3200 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3232 : Covers moveAt 3232 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3264 : Covers moveAt 3264 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3296 : Covers moveAt 3296 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3328 : Covers moveAt 3328 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3360 : Covers moveAt 3360 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3392 : Covers moveAt 3392 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3424 : Covers moveAt 3424 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3456 : Covers moveAt 3456 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3488 : Covers moveAt 3488 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3520 : Covers moveAt 3520 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom3552 : Covers moveAt 3552 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart006 : Covers moveAt 3072 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom3072 moveAtFrom3104) (covers_join moveAtFrom3136 moveAtFrom3168)) (covers_join (covers_join moveAtFrom3200 moveAtFrom3232) (covers_join moveAtFrom3264 moveAtFrom3296))) (covers_join (covers_join (covers_join moveAtFrom3328 moveAtFrom3360) (covers_join moveAtFrom3392 moveAtFrom3424)) (covers_join (covers_join moveAtFrom3456 moveAtFrom3488) (covers_join moveAtFrom3520 moveAtFrom3552))))

end Levine.LowUnsigned
