import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_1536 : Holds (test 4) 1536 1548 := @tile (test 4) 1536 12 (by kernel_check_true)
private theorem p4_1548 : Holds (test 4) 1548 1560 := @tile (test 4) 1548 12 (by kernel_check_true)
private theorem p4_1560 : Holds (test 4) 1560 1572 := @tile (test 4) 1560 12 (by kernel_check_true)
private theorem p4_1572 : Holds (test 4) 1572 1584 := @tile (test 4) 1572 12 (by kernel_check_true)
private theorem p4_1584 : Holds (test 4) 1584 1596 := @tile (test 4) 1584 12 (by kernel_check_true)
private theorem p4_1596 : Holds (test 4) 1596 1608 := @tile (test 4) 1596 12 (by kernel_check_true)
private theorem p4_1608 : Holds (test 4) 1608 1620 := @tile (test 4) 1608 12 (by kernel_check_true)
private theorem p4_1620 : Holds (test 4) 1620 1632 := @tile (test 4) 1620 12 (by kernel_check_true)
private theorem p4_1632 : Holds (test 4) 1632 1644 := @tile (test 4) 1632 12 (by kernel_check_true)
private theorem p4_1644 : Holds (test 4) 1644 1656 := @tile (test 4) 1644 12 (by kernel_check_true)
private theorem p4_1656 : Holds (test 4) 1656 1668 := @tile (test 4) 1656 12 (by kernel_check_true)
private theorem p4_1668 : Holds (test 4) 1668 1680 := @tile (test 4) 1668 12 (by kernel_check_true)
private theorem p4_1680 : Holds (test 4) 1680 1692 := @tile (test 4) 1680 12 (by kernel_check_true)
private theorem p4_1692 : Holds (test 4) 1692 1704 := @tile (test 4) 1692 12 (by kernel_check_true)
private theorem p4_1704 : Holds (test 4) 1704 1716 := @tile (test 4) 1704 12 (by kernel_check_true)
private theorem p4_1716 : Holds (test 4) 1716 1728 := @tile (test 4) 1716 12 (by kernel_check_true)
private theorem p4_1728 : Holds (test 4) 1728 1740 := @tile (test 4) 1728 12 (by kernel_check_true)
private theorem p4_1740 : Holds (test 4) 1740 1752 := @tile (test 4) 1740 12 (by kernel_check_true)
private theorem p4_1752 : Holds (test 4) 1752 1764 := @tile (test 4) 1752 12 (by kernel_check_true)
private theorem p4_1764 : Holds (test 4) 1764 1776 := @tile (test 4) 1764 12 (by kernel_check_true)
private theorem p4_1776 : Holds (test 4) 1776 1788 := @tile (test 4) 1776 12 (by kernel_check_true)
private theorem p4_1788 : Holds (test 4) 1788 1792 := @tile (test 4) 1788 4 (by kernel_check_true)

theorem segment4_1536 : Holds (test 4) 1536 1792 := (join (join (join (join p4_1536 p4_1548) (join p4_1560 (join p4_1572 p4_1584))) (join (join p4_1596 (join p4_1608 p4_1620)) (join p4_1632 (join p4_1644 p4_1656)))) (join (join (join p4_1668 p4_1680) (join p4_1692 (join p4_1704 p4_1716))) (join (join p4_1728 (join p4_1740 p4_1752)) (join p4_1764 (join p4_1776 p4_1788)))))

end Levine.SmallCutTests
