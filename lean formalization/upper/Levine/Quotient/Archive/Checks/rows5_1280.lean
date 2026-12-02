import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows5_1280 : Holds (rowTest 5) 1280 1288 := @tile (rowTest 5) 1280 8 (by kernel_check_true)

private theorem tile_rows5_1288 : Holds (rowTest 5) 1288 1296 := @tile (rowTest 5) 1288 8 (by kernel_check_true)

private theorem tile_rows5_1296 : Holds (rowTest 5) 1296 1304 := @tile (rowTest 5) 1296 8 (by kernel_check_true)

private theorem tile_rows5_1304 : Holds (rowTest 5) 1304 1312 := @tile (rowTest 5) 1304 8 (by kernel_check_true)

private theorem tile_rows5_1312 : Holds (rowTest 5) 1312 1320 := @tile (rowTest 5) 1312 8 (by kernel_check_true)

private theorem tile_rows5_1320 : Holds (rowTest 5) 1320 1328 := @tile (rowTest 5) 1320 8 (by kernel_check_true)

private theorem tile_rows5_1328 : Holds (rowTest 5) 1328 1336 := @tile (rowTest 5) 1328 8 (by kernel_check_true)

private theorem tile_rows5_1336 : Holds (rowTest 5) 1336 1344 := @tile (rowTest 5) 1336 8 (by kernel_check_true)

private theorem tile_rows5_1344 : Holds (rowTest 5) 1344 1352 := @tile (rowTest 5) 1344 8 (by kernel_check_true)

private theorem tile_rows5_1352 : Holds (rowTest 5) 1352 1360 := @tile (rowTest 5) 1352 8 (by kernel_check_true)

private theorem tile_rows5_1360 : Holds (rowTest 5) 1360 1368 := @tile (rowTest 5) 1360 8 (by kernel_check_true)

private theorem tile_rows5_1368 : Holds (rowTest 5) 1368 1376 := @tile (rowTest 5) 1368 8 (by kernel_check_true)

private theorem tile_rows5_1376 : Holds (rowTest 5) 1376 1384 := @tile (rowTest 5) 1376 8 (by kernel_check_true)

private theorem tile_rows5_1384 : Holds (rowTest 5) 1384 1392 := @tile (rowTest 5) 1384 8 (by kernel_check_true)

private theorem tile_rows5_1392 : Holds (rowTest 5) 1392 1400 := @tile (rowTest 5) 1392 8 (by kernel_check_true)

private theorem tile_rows5_1400 : Holds (rowTest 5) 1400 1408 := @tile (rowTest 5) 1400 8 (by kernel_check_true)

private theorem tile_rows5_1408 : Holds (rowTest 5) 1408 1416 := @tile (rowTest 5) 1408 8 (by kernel_check_true)

private theorem tile_rows5_1416 : Holds (rowTest 5) 1416 1424 := @tile (rowTest 5) 1416 8 (by kernel_check_true)

private theorem tile_rows5_1424 : Holds (rowTest 5) 1424 1432 := @tile (rowTest 5) 1424 8 (by kernel_check_true)

private theorem tile_rows5_1432 : Holds (rowTest 5) 1432 1440 := @tile (rowTest 5) 1432 8 (by kernel_check_true)

private theorem tile_rows5_1440 : Holds (rowTest 5) 1440 1448 := @tile (rowTest 5) 1440 8 (by kernel_check_true)

private theorem tile_rows5_1448 : Holds (rowTest 5) 1448 1456 := @tile (rowTest 5) 1448 8 (by kernel_check_true)

private theorem tile_rows5_1456 : Holds (rowTest 5) 1456 1464 := @tile (rowTest 5) 1456 8 (by kernel_check_true)

private theorem tile_rows5_1464 : Holds (rowTest 5) 1464 1472 := @tile (rowTest 5) 1464 8 (by kernel_check_true)

private theorem tile_rows5_1472 : Holds (rowTest 5) 1472 1480 := @tile (rowTest 5) 1472 8 (by kernel_check_true)

private theorem tile_rows5_1480 : Holds (rowTest 5) 1480 1488 := @tile (rowTest 5) 1480 8 (by kernel_check_true)

private theorem tile_rows5_1488 : Holds (rowTest 5) 1488 1496 := @tile (rowTest 5) 1488 8 (by kernel_check_true)

private theorem tile_rows5_1496 : Holds (rowTest 5) 1496 1504 := @tile (rowTest 5) 1496 8 (by kernel_check_true)

private theorem tile_rows5_1504 : Holds (rowTest 5) 1504 1512 := @tile (rowTest 5) 1504 8 (by kernel_check_true)

private theorem tile_rows5_1512 : Holds (rowTest 5) 1512 1520 := @tile (rowTest 5) 1512 8 (by kernel_check_true)

private theorem tile_rows5_1520 : Holds (rowTest 5) 1520 1528 := @tile (rowTest 5) 1520 8 (by kernel_check_true)

private theorem tile_rows5_1528 : Holds (rowTest 5) 1528 1536 := @tile (rowTest 5) 1528 8 (by kernel_check_true)

private theorem tile_rows5_1536 : Holds (rowTest 5) 1536 1544 := @tile (rowTest 5) 1536 8 (by kernel_check_true)

private theorem tile_rows5_1544 : Holds (rowTest 5) 1544 1552 := @tile (rowTest 5) 1544 8 (by kernel_check_true)

private theorem tile_rows5_1552 : Holds (rowTest 5) 1552 1560 := @tile (rowTest 5) 1552 8 (by kernel_check_true)

private theorem tile_rows5_1560 : Holds (rowTest 5) 1560 1568 := @tile (rowTest 5) 1560 8 (by kernel_check_true)

private theorem tile_rows5_1568 : Holds (rowTest 5) 1568 1576 := @tile (rowTest 5) 1568 8 (by kernel_check_true)

private theorem tile_rows5_1576 : Holds (rowTest 5) 1576 1584 := @tile (rowTest 5) 1576 8 (by kernel_check_true)

private theorem tile_rows5_1584 : Holds (rowTest 5) 1584 1592 := @tile (rowTest 5) 1584 8 (by kernel_check_true)

private theorem tile_rows5_1592 : Holds (rowTest 5) 1592 1600 := @tile (rowTest 5) 1592 8 (by kernel_check_true)

theorem rows5_1280 : Holds (rowTest 5) 1280 1600 :=
  (join (join (join (join (join tile_rows5_1280 tile_rows5_1288) (join tile_rows5_1296 (join tile_rows5_1304 tile_rows5_1312))) (join (join tile_rows5_1320 tile_rows5_1328) (join tile_rows5_1336 (join tile_rows5_1344 tile_rows5_1352)))) (join (join (join tile_rows5_1360 tile_rows5_1368) (join tile_rows5_1376 (join tile_rows5_1384 tile_rows5_1392))) (join (join tile_rows5_1400 tile_rows5_1408) (join tile_rows5_1416 (join tile_rows5_1424 tile_rows5_1432))))) (join (join (join (join tile_rows5_1440 tile_rows5_1448) (join tile_rows5_1456 (join tile_rows5_1464 tile_rows5_1472))) (join (join tile_rows5_1480 tile_rows5_1488) (join tile_rows5_1496 (join tile_rows5_1504 tile_rows5_1512)))) (join (join (join tile_rows5_1520 tile_rows5_1528) (join tile_rows5_1536 (join tile_rows5_1544 tile_rows5_1552))) (join (join tile_rows5_1560 tile_rows5_1568) (join tile_rows5_1576 (join tile_rows5_1584 tile_rows5_1592))))))

private theorem tile_rows5_1600 : Holds (rowTest 5) 1600 1608 := @tile (rowTest 5) 1600 8 (by kernel_check_true)

private theorem tile_rows5_1608 : Holds (rowTest 5) 1608 1616 := @tile (rowTest 5) 1608 8 (by kernel_check_true)

private theorem tile_rows5_1616 : Holds (rowTest 5) 1616 1624 := @tile (rowTest 5) 1616 8 (by kernel_check_true)

private theorem tile_rows5_1624 : Holds (rowTest 5) 1624 1632 := @tile (rowTest 5) 1624 8 (by kernel_check_true)

private theorem tile_rows5_1632 : Holds (rowTest 5) 1632 1640 := @tile (rowTest 5) 1632 8 (by kernel_check_true)

private theorem tile_rows5_1640 : Holds (rowTest 5) 1640 1648 := @tile (rowTest 5) 1640 8 (by kernel_check_true)

private theorem tile_rows5_1648 : Holds (rowTest 5) 1648 1656 := @tile (rowTest 5) 1648 8 (by kernel_check_true)

private theorem tile_rows5_1656 : Holds (rowTest 5) 1656 1664 := @tile (rowTest 5) 1656 8 (by kernel_check_true)

private theorem tile_rows5_1664 : Holds (rowTest 5) 1664 1672 := @tile (rowTest 5) 1664 8 (by kernel_check_true)

private theorem tile_rows5_1672 : Holds (rowTest 5) 1672 1680 := @tile (rowTest 5) 1672 8 (by kernel_check_true)

private theorem tile_rows5_1680 : Holds (rowTest 5) 1680 1688 := @tile (rowTest 5) 1680 8 (by kernel_check_true)

private theorem tile_rows5_1688 : Holds (rowTest 5) 1688 1696 := @tile (rowTest 5) 1688 8 (by kernel_check_true)

private theorem tile_rows5_1696 : Holds (rowTest 5) 1696 1704 := @tile (rowTest 5) 1696 8 (by kernel_check_true)

private theorem tile_rows5_1704 : Holds (rowTest 5) 1704 1712 := @tile (rowTest 5) 1704 8 (by kernel_check_true)

private theorem tile_rows5_1712 : Holds (rowTest 5) 1712 1720 := @tile (rowTest 5) 1712 8 (by kernel_check_true)

private theorem tile_rows5_1720 : Holds (rowTest 5) 1720 1728 := @tile (rowTest 5) 1720 8 (by kernel_check_true)

private theorem tile_rows5_1728 : Holds (rowTest 5) 1728 1736 := @tile (rowTest 5) 1728 8 (by kernel_check_true)

private theorem tile_rows5_1736 : Holds (rowTest 5) 1736 1744 := @tile (rowTest 5) 1736 8 (by kernel_check_true)

private theorem tile_rows5_1744 : Holds (rowTest 5) 1744 1752 := @tile (rowTest 5) 1744 8 (by kernel_check_true)

private theorem tile_rows5_1752 : Holds (rowTest 5) 1752 1760 := @tile (rowTest 5) 1752 8 (by kernel_check_true)

private theorem tile_rows5_1760 : Holds (rowTest 5) 1760 1768 := @tile (rowTest 5) 1760 8 (by kernel_check_true)

private theorem tile_rows5_1768 : Holds (rowTest 5) 1768 1776 := @tile (rowTest 5) 1768 8 (by kernel_check_true)

private theorem tile_rows5_1776 : Holds (rowTest 5) 1776 1784 := @tile (rowTest 5) 1776 8 (by kernel_check_true)

private theorem tile_rows5_1784 : Holds (rowTest 5) 1784 1792 := @tile (rowTest 5) 1784 8 (by kernel_check_true)

private theorem tile_rows5_1792 : Holds (rowTest 5) 1792 1800 := @tile (rowTest 5) 1792 8 (by kernel_check_true)

private theorem tile_rows5_1800 : Holds (rowTest 5) 1800 1808 := @tile (rowTest 5) 1800 8 (by kernel_check_true)

private theorem tile_rows5_1808 : Holds (rowTest 5) 1808 1816 := @tile (rowTest 5) 1808 8 (by kernel_check_true)

private theorem tile_rows5_1816 : Holds (rowTest 5) 1816 1824 := @tile (rowTest 5) 1816 8 (by kernel_check_true)

private theorem tile_rows5_1824 : Holds (rowTest 5) 1824 1832 := @tile (rowTest 5) 1824 8 (by kernel_check_true)

private theorem tile_rows5_1832 : Holds (rowTest 5) 1832 1840 := @tile (rowTest 5) 1832 8 (by kernel_check_true)

private theorem tile_rows5_1840 : Holds (rowTest 5) 1840 1848 := @tile (rowTest 5) 1840 8 (by kernel_check_true)

private theorem tile_rows5_1848 : Holds (rowTest 5) 1848 1856 := @tile (rowTest 5) 1848 8 (by kernel_check_true)

private theorem tile_rows5_1856 : Holds (rowTest 5) 1856 1864 := @tile (rowTest 5) 1856 8 (by kernel_check_true)

private theorem tile_rows5_1864 : Holds (rowTest 5) 1864 1872 := @tile (rowTest 5) 1864 8 (by kernel_check_true)

private theorem tile_rows5_1872 : Holds (rowTest 5) 1872 1880 := @tile (rowTest 5) 1872 8 (by kernel_check_true)

private theorem tile_rows5_1880 : Holds (rowTest 5) 1880 1888 := @tile (rowTest 5) 1880 8 (by kernel_check_true)

private theorem tile_rows5_1888 : Holds (rowTest 5) 1888 1896 := @tile (rowTest 5) 1888 8 (by kernel_check_true)

private theorem tile_rows5_1896 : Holds (rowTest 5) 1896 1904 := @tile (rowTest 5) 1896 8 (by kernel_check_true)

private theorem tile_rows5_1904 : Holds (rowTest 5) 1904 1912 := @tile (rowTest 5) 1904 8 (by kernel_check_true)

private theorem tile_rows5_1912 : Holds (rowTest 5) 1912 1920 := @tile (rowTest 5) 1912 8 (by kernel_check_true)

theorem rows5_1600 : Holds (rowTest 5) 1600 1920 :=
  (join (join (join (join (join tile_rows5_1600 tile_rows5_1608) (join tile_rows5_1616 (join tile_rows5_1624 tile_rows5_1632))) (join (join tile_rows5_1640 tile_rows5_1648) (join tile_rows5_1656 (join tile_rows5_1664 tile_rows5_1672)))) (join (join (join tile_rows5_1680 tile_rows5_1688) (join tile_rows5_1696 (join tile_rows5_1704 tile_rows5_1712))) (join (join tile_rows5_1720 tile_rows5_1728) (join tile_rows5_1736 (join tile_rows5_1744 tile_rows5_1752))))) (join (join (join (join tile_rows5_1760 tile_rows5_1768) (join tile_rows5_1776 (join tile_rows5_1784 tile_rows5_1792))) (join (join tile_rows5_1800 tile_rows5_1808) (join tile_rows5_1816 (join tile_rows5_1824 tile_rows5_1832)))) (join (join (join tile_rows5_1840 tile_rows5_1848) (join tile_rows5_1856 (join tile_rows5_1864 tile_rows5_1872))) (join (join tile_rows5_1880 tile_rows5_1888) (join tile_rows5_1896 (join tile_rows5_1904 tile_rows5_1912))))))

end Levine.SpaceCensus.Archive
