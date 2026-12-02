import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom1536 : Covers moveAt 1536 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1568 : Covers moveAt 1568 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1600 : Covers moveAt 1600 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1632 : Covers moveAt 1632 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1664 : Covers moveAt 1664 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1696 : Covers moveAt 1696 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1728 : Covers moveAt 1728 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1760 : Covers moveAt 1760 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1792 : Covers moveAt 1792 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1824 : Covers moveAt 1824 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1856 : Covers moveAt 1856 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1888 : Covers moveAt 1888 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1920 : Covers moveAt 1920 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1952 : Covers moveAt 1952 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom1984 : Covers moveAt 1984 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom2016 : Covers moveAt 2016 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart003 : Covers moveAt 1536 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom1536 moveAtFrom1568) (covers_join moveAtFrom1600 moveAtFrom1632)) (covers_join (covers_join moveAtFrom1664 moveAtFrom1696) (covers_join moveAtFrom1728 moveAtFrom1760))) (covers_join (covers_join (covers_join moveAtFrom1792 moveAtFrom1824) (covers_join moveAtFrom1856 moveAtFrom1888)) (covers_join (covers_join moveAtFrom1920 moveAtFrom1952) (covers_join moveAtFrom1984 moveAtFrom2016))))

end Levine.LowUnsigned
