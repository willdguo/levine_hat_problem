import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom512 : Covers moveAt 512 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom544 : Covers moveAt 544 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom576 : Covers moveAt 576 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom608 : Covers moveAt 608 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom640 : Covers moveAt 640 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom672 : Covers moveAt 672 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom704 : Covers moveAt 704 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom736 : Covers moveAt 736 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom768 : Covers moveAt 768 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom800 : Covers moveAt 800 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom832 : Covers moveAt 832 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom864 : Covers moveAt 864 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom896 : Covers moveAt 896 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom928 : Covers moveAt 928 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom960 : Covers moveAt 960 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom992 : Covers moveAt 992 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart001 : Covers moveAt 512 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom512 moveAtFrom544) (covers_join moveAtFrom576 moveAtFrom608)) (covers_join (covers_join moveAtFrom640 moveAtFrom672) (covers_join moveAtFrom704 moveAtFrom736))) (covers_join (covers_join (covers_join moveAtFrom768 moveAtFrom800) (covers_join moveAtFrom832 moveAtFrom864)) (covers_join (covers_join moveAtFrom896 moveAtFrom928) (covers_join moveAtFrom960 moveAtFrom992))))

end Levine.LowUnsigned
