import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom0 : Covers moveAt 0 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom32 : Covers moveAt 32 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom64 : Covers moveAt 64 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom96 : Covers moveAt 96 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom128 : Covers moveAt 128 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom160 : Covers moveAt 160 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom192 : Covers moveAt 192 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom224 : Covers moveAt 224 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom256 : Covers moveAt 256 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom288 : Covers moveAt 288 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom320 : Covers moveAt 320 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom352 : Covers moveAt 352 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom384 : Covers moveAt 384 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom416 : Covers moveAt 416 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom448 : Covers moveAt 448 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom480 : Covers moveAt 480 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart000 : Covers moveAt 0 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom0 moveAtFrom32) (covers_join moveAtFrom64 moveAtFrom96)) (covers_join (covers_join moveAtFrom128 moveAtFrom160) (covers_join moveAtFrom192 moveAtFrom224))) (covers_join (covers_join (covers_join moveAtFrom256 moveAtFrom288) (covers_join moveAtFrom320 moveAtFrom352)) (covers_join (covers_join moveAtFrom384 moveAtFrom416) (covers_join moveAtFrom448 moveAtFrom480))))

end Levine.LowUnsigned
