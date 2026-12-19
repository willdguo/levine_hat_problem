import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p0 : Holds accept 0 298 := @tile accept 0 298 (by kernel_check_true)
private theorem p298 : Holds accept 298 489 := @tile accept 298 191 (by kernel_check_true)
private theorem p489 : Holds accept 489 502 := @tile accept 489 13 (by kernel_check_true)
private theorem p502 : Holds accept 502 805 := @tile accept 502 303 (by kernel_check_true)
private theorem p805 : Holds accept 805 882 := @tile accept 805 77 (by kernel_check_true)
private theorem p882 : Holds accept 882 919 := @tile accept 882 37 (by kernel_check_true)
private theorem p919 : Holds accept 919 920 := @tile accept 919 1 (by kernel_check_true)
private theorem p920 : Holds accept 920 921 := @tile accept 920 1 (by kernel_check_true)
private theorem p921 : Holds accept 921 968 := @tile accept 921 47 (by kernel_check_true)
private theorem p968 : Holds accept 968 983 := @tile accept 968 15 (by kernel_check_true)
private theorem p983 : Holds accept 983 1024 := @tile accept 983 41 (by kernel_check_true)
private theorem p1024 : Holds accept 1024 1355 := @tile accept 1024 331 (by kernel_check_true)
private theorem p1355 : Holds accept 1355 1419 := @tile accept 1355 64 (by kernel_check_true)
private theorem p1419 : Holds accept 1419 1466 := @tile accept 1419 47 (by kernel_check_true)
private theorem p1466 : Holds accept 1466 1469 := @tile accept 1466 3 (by kernel_check_true)

theorem rows0 : Holds accept 0 1469 :=
  (join (join (join p0 (join p298 p489)) (join (join p502 p805) (join p882 p919))) (join (join (join p920 p921) (join p968 p983)) (join (join p1024 p1355) (join p1419 p1466))))

end Levine.RankFourDoubleMarked
