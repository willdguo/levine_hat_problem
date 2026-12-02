import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom7680 : Covers moveAt 7680 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7712 : Covers moveAt 7712 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7744 : Covers moveAt 7744 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7776 : Covers moveAt 7776 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7808 : Covers moveAt 7808 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7840 : Covers moveAt 7840 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7872 : Covers moveAt 7872 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7904 : Covers moveAt 7904 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7936 : Covers moveAt 7936 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7968 : Covers moveAt 7968 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8000 : Covers moveAt 8000 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8032 : Covers moveAt 8032 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8064 : Covers moveAt 8064 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8096 : Covers moveAt 8096 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8128 : Covers moveAt 8128 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8160 : Covers moveAt 8160 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart015 : Covers moveAt 7680 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom7680 moveAtFrom7712) (covers_join moveAtFrom7744 moveAtFrom7776)) (covers_join (covers_join moveAtFrom7808 moveAtFrom7840) (covers_join moveAtFrom7872 moveAtFrom7904))) (covers_join (covers_join (covers_join moveAtFrom7936 moveAtFrom7968) (covers_join moveAtFrom8000 moveAtFrom8032)) (covers_join (covers_join moveAtFrom8064 moveAtFrom8096) (covers_join moveAtFrom8128 moveAtFrom8160))))

end Levine.LowUnsigned
