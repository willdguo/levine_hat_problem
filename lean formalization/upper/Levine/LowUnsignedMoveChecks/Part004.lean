import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom2048 : Covers moveAt 2048 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2080 : Covers moveAt 2080 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2112 : Covers moveAt 2112 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2144 : Covers moveAt 2144 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2176 : Covers moveAt 2176 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2208 : Covers moveAt 2208 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2240 : Covers moveAt 2240 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2272 : Covers moveAt 2272 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2304 : Covers moveAt 2304 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2336 : Covers moveAt 2336 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2368 : Covers moveAt 2368 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2400 : Covers moveAt 2400 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2432 : Covers moveAt 2432 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2464 : Covers moveAt 2464 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2496 : Covers moveAt 2496 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2528 : Covers moveAt 2528 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart004 : Covers moveAt 2048 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom2048 moveAtFrom2080) (covers_join moveAtFrom2112 moveAtFrom2144)) (covers_join (covers_join moveAtFrom2176 moveAtFrom2208) (covers_join moveAtFrom2240 moveAtFrom2272))) (covers_join (covers_join (covers_join moveAtFrom2304 moveAtFrom2336) (covers_join moveAtFrom2368 moveAtFrom2400)) (covers_join (covers_join moveAtFrom2432 moveAtFrom2464) (covers_join moveAtFrom2496 moveAtFrom2528))))

end Levine.LowUnsigned
