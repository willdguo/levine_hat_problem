import Levine.LowUnsignedShapeMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem shapeAtFrom4096 : Covers shapeAt 4096 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4128 : Covers shapeAt 4128 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4160 : Covers shapeAt 4160 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4192 : Covers shapeAt 4192 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4224 : Covers shapeAt 4224 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4256 : Covers shapeAt 4256 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4288 : Covers shapeAt 4288 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4320 : Covers shapeAt 4320 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4352 : Covers shapeAt 4352 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4384 : Covers shapeAt 4384 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4416 : Covers shapeAt 4416 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4448 : Covers shapeAt 4448 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4480 : Covers shapeAt 4480 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4512 : Covers shapeAt 4512 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4544 : Covers shapeAt 4544 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4576 : Covers shapeAt 4576 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4608 : Covers shapeAt 4608 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4640 : Covers shapeAt 4640 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4672 : Covers shapeAt 4672 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4704 : Covers shapeAt 4704 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4736 : Covers shapeAt 4736 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4768 : Covers shapeAt 4768 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4800 : Covers shapeAt 4800 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4832 : Covers shapeAt 4832 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4864 : Covers shapeAt 4864 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4896 : Covers shapeAt 4896 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4928 : Covers shapeAt 4928 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4960 : Covers shapeAt 4960 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom4992 : Covers shapeAt 4992 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5024 : Covers shapeAt 5024 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5056 : Covers shapeAt 5056 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5088 : Covers shapeAt 5088 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5120 : Covers shapeAt 5120 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5152 : Covers shapeAt 5152 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5184 : Covers shapeAt 5184 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5216 : Covers shapeAt 5216 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5248 : Covers shapeAt 5248 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5280 : Covers shapeAt 5280 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5312 : Covers shapeAt 5312 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5344 : Covers shapeAt 5344 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5376 : Covers shapeAt 5376 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5408 : Covers shapeAt 5408 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5440 : Covers shapeAt 5440 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5472 : Covers shapeAt 5472 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5504 : Covers shapeAt 5504 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5536 : Covers shapeAt 5536 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5568 : Covers shapeAt 5568 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5600 : Covers shapeAt 5600 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5632 : Covers shapeAt 5632 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5664 : Covers shapeAt 5664 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5696 : Covers shapeAt 5696 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom5728 : Covers shapeAt 5728 4 :=
  covers_checked (by decide +kernel)

theorem shapeAtPart002 : Covers shapeAt 4096 1636 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join shapeAtFrom4096 (covers_join shapeAtFrom4128 shapeAtFrom4160)) (covers_join shapeAtFrom4192 (covers_join shapeAtFrom4224 shapeAtFrom4256))) (covers_join (covers_join shapeAtFrom4288 (covers_join shapeAtFrom4320 shapeAtFrom4352)) (covers_join (covers_join shapeAtFrom4384 shapeAtFrom4416) (covers_join shapeAtFrom4448 shapeAtFrom4480)))) (covers_join (covers_join (covers_join shapeAtFrom4512 (covers_join shapeAtFrom4544 shapeAtFrom4576)) (covers_join shapeAtFrom4608 (covers_join shapeAtFrom4640 shapeAtFrom4672))) (covers_join (covers_join shapeAtFrom4704 (covers_join shapeAtFrom4736 shapeAtFrom4768)) (covers_join (covers_join shapeAtFrom4800 shapeAtFrom4832) (covers_join shapeAtFrom4864 shapeAtFrom4896))))) (covers_join (covers_join (covers_join (covers_join shapeAtFrom4928 (covers_join shapeAtFrom4960 shapeAtFrom4992)) (covers_join shapeAtFrom5024 (covers_join shapeAtFrom5056 shapeAtFrom5088))) (covers_join (covers_join shapeAtFrom5120 (covers_join shapeAtFrom5152 shapeAtFrom5184)) (covers_join (covers_join shapeAtFrom5216 shapeAtFrom5248) (covers_join shapeAtFrom5280 shapeAtFrom5312)))) (covers_join (covers_join (covers_join shapeAtFrom5344 (covers_join shapeAtFrom5376 shapeAtFrom5408)) (covers_join shapeAtFrom5440 (covers_join shapeAtFrom5472 shapeAtFrom5504))) (covers_join (covers_join shapeAtFrom5536 (covers_join shapeAtFrom5568 shapeAtFrom5600)) (covers_join (covers_join shapeAtFrom5632 shapeAtFrom5664) (covers_join shapeAtFrom5696 shapeAtFrom5728))))))

end Levine.LowUnsigned
