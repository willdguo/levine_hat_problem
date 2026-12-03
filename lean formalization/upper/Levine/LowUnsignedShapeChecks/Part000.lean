import Levine.LowUnsignedShapeMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem shapeAtFrom0 : Covers shapeAt 0 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom32 : Covers shapeAt 32 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom64 : Covers shapeAt 64 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom96 : Covers shapeAt 96 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom128 : Covers shapeAt 128 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom160 : Covers shapeAt 160 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom192 : Covers shapeAt 192 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom224 : Covers shapeAt 224 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom256 : Covers shapeAt 256 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom288 : Covers shapeAt 288 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom320 : Covers shapeAt 320 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom352 : Covers shapeAt 352 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom384 : Covers shapeAt 384 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom416 : Covers shapeAt 416 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom448 : Covers shapeAt 448 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom480 : Covers shapeAt 480 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom512 : Covers shapeAt 512 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom544 : Covers shapeAt 544 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom576 : Covers shapeAt 576 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom608 : Covers shapeAt 608 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom640 : Covers shapeAt 640 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom672 : Covers shapeAt 672 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom704 : Covers shapeAt 704 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom736 : Covers shapeAt 736 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom768 : Covers shapeAt 768 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom800 : Covers shapeAt 800 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom832 : Covers shapeAt 832 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom864 : Covers shapeAt 864 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom896 : Covers shapeAt 896 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom928 : Covers shapeAt 928 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom960 : Covers shapeAt 960 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom992 : Covers shapeAt 992 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1024 : Covers shapeAt 1024 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1056 : Covers shapeAt 1056 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1088 : Covers shapeAt 1088 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1120 : Covers shapeAt 1120 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1152 : Covers shapeAt 1152 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1184 : Covers shapeAt 1184 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1216 : Covers shapeAt 1216 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1248 : Covers shapeAt 1248 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1280 : Covers shapeAt 1280 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1312 : Covers shapeAt 1312 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1344 : Covers shapeAt 1344 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1376 : Covers shapeAt 1376 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1408 : Covers shapeAt 1408 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1440 : Covers shapeAt 1440 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1472 : Covers shapeAt 1472 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1504 : Covers shapeAt 1504 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1536 : Covers shapeAt 1536 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1568 : Covers shapeAt 1568 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1600 : Covers shapeAt 1600 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1632 : Covers shapeAt 1632 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1664 : Covers shapeAt 1664 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1696 : Covers shapeAt 1696 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1728 : Covers shapeAt 1728 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1760 : Covers shapeAt 1760 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1792 : Covers shapeAt 1792 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1824 : Covers shapeAt 1824 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1856 : Covers shapeAt 1856 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1888 : Covers shapeAt 1888 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1920 : Covers shapeAt 1920 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1952 : Covers shapeAt 1952 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom1984 : Covers shapeAt 1984 32 :=
  covers_checked (by decide +kernel)

private theorem shapeAtFrom2016 : Covers shapeAt 2016 32 :=
  covers_checked (by decide +kernel)

theorem shapeAtPart000 : Covers shapeAt 0 2048 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join shapeAtFrom0 shapeAtFrom32) (covers_join shapeAtFrom64 shapeAtFrom96)) (covers_join (covers_join shapeAtFrom128 shapeAtFrom160) (covers_join shapeAtFrom192 shapeAtFrom224))) (covers_join (covers_join (covers_join shapeAtFrom256 shapeAtFrom288) (covers_join shapeAtFrom320 shapeAtFrom352)) (covers_join (covers_join shapeAtFrom384 shapeAtFrom416) (covers_join shapeAtFrom448 shapeAtFrom480)))) (covers_join (covers_join (covers_join (covers_join shapeAtFrom512 shapeAtFrom544) (covers_join shapeAtFrom576 shapeAtFrom608)) (covers_join (covers_join shapeAtFrom640 shapeAtFrom672) (covers_join shapeAtFrom704 shapeAtFrom736))) (covers_join (covers_join (covers_join shapeAtFrom768 shapeAtFrom800) (covers_join shapeAtFrom832 shapeAtFrom864)) (covers_join (covers_join shapeAtFrom896 shapeAtFrom928) (covers_join shapeAtFrom960 shapeAtFrom992))))) (covers_join (covers_join (covers_join (covers_join (covers_join shapeAtFrom1024 shapeAtFrom1056) (covers_join shapeAtFrom1088 shapeAtFrom1120)) (covers_join (covers_join shapeAtFrom1152 shapeAtFrom1184) (covers_join shapeAtFrom1216 shapeAtFrom1248))) (covers_join (covers_join (covers_join shapeAtFrom1280 shapeAtFrom1312) (covers_join shapeAtFrom1344 shapeAtFrom1376)) (covers_join (covers_join shapeAtFrom1408 shapeAtFrom1440) (covers_join shapeAtFrom1472 shapeAtFrom1504)))) (covers_join (covers_join (covers_join (covers_join shapeAtFrom1536 shapeAtFrom1568) (covers_join shapeAtFrom1600 shapeAtFrom1632)) (covers_join (covers_join shapeAtFrom1664 shapeAtFrom1696) (covers_join shapeAtFrom1728 shapeAtFrom1760))) (covers_join (covers_join (covers_join shapeAtFrom1792 shapeAtFrom1824) (covers_join shapeAtFrom1856 shapeAtFrom1888)) (covers_join (covers_join shapeAtFrom1920 shapeAtFrom1952) (covers_join shapeAtFrom1984 shapeAtFrom2016))))))

end Levine.LowUnsigned
