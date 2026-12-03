import Levine.LowUnsignedPriceMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem cutAtFrom0 : Covers cutAt 0 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom32 : Covers cutAt 32 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom64 : Covers cutAt 64 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom96 : Covers cutAt 96 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom128 : Covers cutAt 128 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom160 : Covers cutAt 160 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom192 : Covers cutAt 192 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom224 : Covers cutAt 224 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom256 : Covers cutAt 256 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom288 : Covers cutAt 288 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom320 : Covers cutAt 320 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom352 : Covers cutAt 352 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom384 : Covers cutAt 384 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom416 : Covers cutAt 416 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom448 : Covers cutAt 448 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom480 : Covers cutAt 480 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom512 : Covers cutAt 512 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom544 : Covers cutAt 544 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom576 : Covers cutAt 576 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom608 : Covers cutAt 608 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom640 : Covers cutAt 640 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom672 : Covers cutAt 672 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom704 : Covers cutAt 704 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom736 : Covers cutAt 736 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom768 : Covers cutAt 768 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom800 : Covers cutAt 800 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom832 : Covers cutAt 832 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom864 : Covers cutAt 864 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom896 : Covers cutAt 896 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom928 : Covers cutAt 928 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom960 : Covers cutAt 960 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom992 : Covers cutAt 992 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1024 : Covers cutAt 1024 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1056 : Covers cutAt 1056 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1088 : Covers cutAt 1088 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1120 : Covers cutAt 1120 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1152 : Covers cutAt 1152 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1184 : Covers cutAt 1184 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1216 : Covers cutAt 1216 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1248 : Covers cutAt 1248 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1280 : Covers cutAt 1280 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1312 : Covers cutAt 1312 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1344 : Covers cutAt 1344 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1376 : Covers cutAt 1376 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1408 : Covers cutAt 1408 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1440 : Covers cutAt 1440 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1472 : Covers cutAt 1472 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1504 : Covers cutAt 1504 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1536 : Covers cutAt 1536 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1568 : Covers cutAt 1568 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1600 : Covers cutAt 1600 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1632 : Covers cutAt 1632 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1664 : Covers cutAt 1664 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1696 : Covers cutAt 1696 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1728 : Covers cutAt 1728 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1760 : Covers cutAt 1760 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1792 : Covers cutAt 1792 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1824 : Covers cutAt 1824 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1856 : Covers cutAt 1856 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1888 : Covers cutAt 1888 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1920 : Covers cutAt 1920 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1952 : Covers cutAt 1952 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom1984 : Covers cutAt 1984 32 :=
  covers_checked (by decide +kernel)

private theorem cutAtFrom2016 : Covers cutAt 2016 32 :=
  covers_checked (by decide +kernel)

theorem cutAtPart000 : Covers cutAt 0 2048 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join cutAtFrom0 cutAtFrom32) (covers_join cutAtFrom64 cutAtFrom96)) (covers_join (covers_join cutAtFrom128 cutAtFrom160) (covers_join cutAtFrom192 cutAtFrom224))) (covers_join (covers_join (covers_join cutAtFrom256 cutAtFrom288) (covers_join cutAtFrom320 cutAtFrom352)) (covers_join (covers_join cutAtFrom384 cutAtFrom416) (covers_join cutAtFrom448 cutAtFrom480)))) (covers_join (covers_join (covers_join (covers_join cutAtFrom512 cutAtFrom544) (covers_join cutAtFrom576 cutAtFrom608)) (covers_join (covers_join cutAtFrom640 cutAtFrom672) (covers_join cutAtFrom704 cutAtFrom736))) (covers_join (covers_join (covers_join cutAtFrom768 cutAtFrom800) (covers_join cutAtFrom832 cutAtFrom864)) (covers_join (covers_join cutAtFrom896 cutAtFrom928) (covers_join cutAtFrom960 cutAtFrom992))))) (covers_join (covers_join (covers_join (covers_join (covers_join cutAtFrom1024 cutAtFrom1056) (covers_join cutAtFrom1088 cutAtFrom1120)) (covers_join (covers_join cutAtFrom1152 cutAtFrom1184) (covers_join cutAtFrom1216 cutAtFrom1248))) (covers_join (covers_join (covers_join cutAtFrom1280 cutAtFrom1312) (covers_join cutAtFrom1344 cutAtFrom1376)) (covers_join (covers_join cutAtFrom1408 cutAtFrom1440) (covers_join cutAtFrom1472 cutAtFrom1504)))) (covers_join (covers_join (covers_join (covers_join cutAtFrom1536 cutAtFrom1568) (covers_join cutAtFrom1600 cutAtFrom1632)) (covers_join (covers_join cutAtFrom1664 cutAtFrom1696) (covers_join cutAtFrom1728 cutAtFrom1760))) (covers_join (covers_join (covers_join cutAtFrom1792 cutAtFrom1824) (covers_join cutAtFrom1856 cutAtFrom1888)) (covers_join (covers_join cutAtFrom1920 cutAtFrom1952) (covers_join cutAtFrom1984 cutAtFrom2016))))))

end Levine.LowUnsigned
