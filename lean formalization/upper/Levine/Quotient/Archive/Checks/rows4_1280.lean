import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows4_1280 : Holds (rowTest 4) 1280 1288 := @tile (rowTest 4) 1280 8 (by kernel_check_true)

private theorem tile_rows4_1288 : Holds (rowTest 4) 1288 1296 := @tile (rowTest 4) 1288 8 (by kernel_check_true)

private theorem tile_rows4_1296 : Holds (rowTest 4) 1296 1304 := @tile (rowTest 4) 1296 8 (by kernel_check_true)

private theorem tile_rows4_1304 : Holds (rowTest 4) 1304 1312 := @tile (rowTest 4) 1304 8 (by kernel_check_true)

private theorem tile_rows4_1312 : Holds (rowTest 4) 1312 1320 := @tile (rowTest 4) 1312 8 (by kernel_check_true)

private theorem tile_rows4_1320 : Holds (rowTest 4) 1320 1328 := @tile (rowTest 4) 1320 8 (by kernel_check_true)

private theorem tile_rows4_1328 : Holds (rowTest 4) 1328 1336 := @tile (rowTest 4) 1328 8 (by kernel_check_true)

private theorem tile_rows4_1336 : Holds (rowTest 4) 1336 1344 := @tile (rowTest 4) 1336 8 (by kernel_check_true)

private theorem tile_rows4_1344 : Holds (rowTest 4) 1344 1352 := @tile (rowTest 4) 1344 8 (by kernel_check_true)

private theorem tile_rows4_1352 : Holds (rowTest 4) 1352 1360 := @tile (rowTest 4) 1352 8 (by kernel_check_true)

private theorem tile_rows4_1360 : Holds (rowTest 4) 1360 1368 := @tile (rowTest 4) 1360 8 (by kernel_check_true)

private theorem tile_rows4_1368 : Holds (rowTest 4) 1368 1376 := @tile (rowTest 4) 1368 8 (by kernel_check_true)

private theorem tile_rows4_1376 : Holds (rowTest 4) 1376 1384 := @tile (rowTest 4) 1376 8 (by kernel_check_true)

private theorem tile_rows4_1384 : Holds (rowTest 4) 1384 1392 := @tile (rowTest 4) 1384 8 (by kernel_check_true)

private theorem tile_rows4_1392 : Holds (rowTest 4) 1392 1400 := @tile (rowTest 4) 1392 8 (by kernel_check_true)

private theorem tile_rows4_1400 : Holds (rowTest 4) 1400 1408 := @tile (rowTest 4) 1400 8 (by kernel_check_true)

private theorem tile_rows4_1408 : Holds (rowTest 4) 1408 1416 := @tile (rowTest 4) 1408 8 (by kernel_check_true)

private theorem tile_rows4_1416 : Holds (rowTest 4) 1416 1424 := @tile (rowTest 4) 1416 8 (by kernel_check_true)

private theorem tile_rows4_1424 : Holds (rowTest 4) 1424 1432 := @tile (rowTest 4) 1424 8 (by kernel_check_true)

private theorem tile_rows4_1432 : Holds (rowTest 4) 1432 1440 := @tile (rowTest 4) 1432 8 (by kernel_check_true)

private theorem tile_rows4_1440 : Holds (rowTest 4) 1440 1448 := @tile (rowTest 4) 1440 8 (by kernel_check_true)

private theorem tile_rows4_1448 : Holds (rowTest 4) 1448 1456 := @tile (rowTest 4) 1448 8 (by kernel_check_true)

private theorem tile_rows4_1456 : Holds (rowTest 4) 1456 1464 := @tile (rowTest 4) 1456 8 (by kernel_check_true)

private theorem tile_rows4_1464 : Holds (rowTest 4) 1464 1472 := @tile (rowTest 4) 1464 8 (by kernel_check_true)

private theorem tile_rows4_1472 : Holds (rowTest 4) 1472 1480 := @tile (rowTest 4) 1472 8 (by kernel_check_true)

private theorem tile_rows4_1480 : Holds (rowTest 4) 1480 1488 := @tile (rowTest 4) 1480 8 (by kernel_check_true)

private theorem tile_rows4_1488 : Holds (rowTest 4) 1488 1496 := @tile (rowTest 4) 1488 8 (by kernel_check_true)

private theorem tile_rows4_1496 : Holds (rowTest 4) 1496 1504 := @tile (rowTest 4) 1496 8 (by kernel_check_true)

private theorem tile_rows4_1504 : Holds (rowTest 4) 1504 1512 := @tile (rowTest 4) 1504 8 (by kernel_check_true)

private theorem tile_rows4_1512 : Holds (rowTest 4) 1512 1520 := @tile (rowTest 4) 1512 8 (by kernel_check_true)

private theorem tile_rows4_1520 : Holds (rowTest 4) 1520 1528 := @tile (rowTest 4) 1520 8 (by kernel_check_true)

private theorem tile_rows4_1528 : Holds (rowTest 4) 1528 1536 := @tile (rowTest 4) 1528 8 (by kernel_check_true)

private theorem tile_rows4_1536 : Holds (rowTest 4) 1536 1544 := @tile (rowTest 4) 1536 8 (by kernel_check_true)

private theorem tile_rows4_1544 : Holds (rowTest 4) 1544 1552 := @tile (rowTest 4) 1544 8 (by kernel_check_true)

private theorem tile_rows4_1552 : Holds (rowTest 4) 1552 1560 := @tile (rowTest 4) 1552 8 (by kernel_check_true)

private theorem tile_rows4_1560 : Holds (rowTest 4) 1560 1568 := @tile (rowTest 4) 1560 8 (by kernel_check_true)

private theorem tile_rows4_1568 : Holds (rowTest 4) 1568 1576 := @tile (rowTest 4) 1568 8 (by kernel_check_true)

private theorem tile_rows4_1576 : Holds (rowTest 4) 1576 1584 := @tile (rowTest 4) 1576 8 (by kernel_check_true)

private theorem tile_rows4_1584 : Holds (rowTest 4) 1584 1592 := @tile (rowTest 4) 1584 8 (by kernel_check_true)

private theorem tile_rows4_1592 : Holds (rowTest 4) 1592 1600 := @tile (rowTest 4) 1592 8 (by kernel_check_true)

theorem rows4_1280 : Holds (rowTest 4) 1280 1600 :=
  (join (join (join (join (join tile_rows4_1280 tile_rows4_1288) (join tile_rows4_1296 (join tile_rows4_1304 tile_rows4_1312))) (join (join tile_rows4_1320 tile_rows4_1328) (join tile_rows4_1336 (join tile_rows4_1344 tile_rows4_1352)))) (join (join (join tile_rows4_1360 tile_rows4_1368) (join tile_rows4_1376 (join tile_rows4_1384 tile_rows4_1392))) (join (join tile_rows4_1400 tile_rows4_1408) (join tile_rows4_1416 (join tile_rows4_1424 tile_rows4_1432))))) (join (join (join (join tile_rows4_1440 tile_rows4_1448) (join tile_rows4_1456 (join tile_rows4_1464 tile_rows4_1472))) (join (join tile_rows4_1480 tile_rows4_1488) (join tile_rows4_1496 (join tile_rows4_1504 tile_rows4_1512)))) (join (join (join tile_rows4_1520 tile_rows4_1528) (join tile_rows4_1536 (join tile_rows4_1544 tile_rows4_1552))) (join (join tile_rows4_1560 tile_rows4_1568) (join tile_rows4_1576 (join tile_rows4_1584 tile_rows4_1592))))))

private theorem tile_rows4_1600 : Holds (rowTest 4) 1600 1608 := @tile (rowTest 4) 1600 8 (by kernel_check_true)

private theorem tile_rows4_1608 : Holds (rowTest 4) 1608 1616 := @tile (rowTest 4) 1608 8 (by kernel_check_true)

private theorem tile_rows4_1616 : Holds (rowTest 4) 1616 1624 := @tile (rowTest 4) 1616 8 (by kernel_check_true)

private theorem tile_rows4_1624 : Holds (rowTest 4) 1624 1632 := @tile (rowTest 4) 1624 8 (by kernel_check_true)

private theorem tile_rows4_1632 : Holds (rowTest 4) 1632 1640 := @tile (rowTest 4) 1632 8 (by kernel_check_true)

private theorem tile_rows4_1640 : Holds (rowTest 4) 1640 1648 := @tile (rowTest 4) 1640 8 (by kernel_check_true)

private theorem tile_rows4_1648 : Holds (rowTest 4) 1648 1656 := @tile (rowTest 4) 1648 8 (by kernel_check_true)

private theorem tile_rows4_1656 : Holds (rowTest 4) 1656 1664 := @tile (rowTest 4) 1656 8 (by kernel_check_true)

private theorem tile_rows4_1664 : Holds (rowTest 4) 1664 1672 := @tile (rowTest 4) 1664 8 (by kernel_check_true)

private theorem tile_rows4_1672 : Holds (rowTest 4) 1672 1680 := @tile (rowTest 4) 1672 8 (by kernel_check_true)

private theorem tile_rows4_1680 : Holds (rowTest 4) 1680 1688 := @tile (rowTest 4) 1680 8 (by kernel_check_true)

private theorem tile_rows4_1688 : Holds (rowTest 4) 1688 1696 := @tile (rowTest 4) 1688 8 (by kernel_check_true)

private theorem tile_rows4_1696 : Holds (rowTest 4) 1696 1704 := @tile (rowTest 4) 1696 8 (by kernel_check_true)

private theorem tile_rows4_1704 : Holds (rowTest 4) 1704 1712 := @tile (rowTest 4) 1704 8 (by kernel_check_true)

private theorem tile_rows4_1712 : Holds (rowTest 4) 1712 1720 := @tile (rowTest 4) 1712 8 (by kernel_check_true)

private theorem tile_rows4_1720 : Holds (rowTest 4) 1720 1728 := @tile (rowTest 4) 1720 8 (by kernel_check_true)

private theorem tile_rows4_1728 : Holds (rowTest 4) 1728 1736 := @tile (rowTest 4) 1728 8 (by kernel_check_true)

private theorem tile_rows4_1736 : Holds (rowTest 4) 1736 1744 := @tile (rowTest 4) 1736 8 (by kernel_check_true)

private theorem tile_rows4_1744 : Holds (rowTest 4) 1744 1752 := @tile (rowTest 4) 1744 8 (by kernel_check_true)

private theorem tile_rows4_1752 : Holds (rowTest 4) 1752 1760 := @tile (rowTest 4) 1752 8 (by kernel_check_true)

private theorem tile_rows4_1760 : Holds (rowTest 4) 1760 1768 := @tile (rowTest 4) 1760 8 (by kernel_check_true)

private theorem tile_rows4_1768 : Holds (rowTest 4) 1768 1776 := @tile (rowTest 4) 1768 8 (by kernel_check_true)

private theorem tile_rows4_1776 : Holds (rowTest 4) 1776 1784 := @tile (rowTest 4) 1776 8 (by kernel_check_true)

private theorem tile_rows4_1784 : Holds (rowTest 4) 1784 1792 := @tile (rowTest 4) 1784 8 (by kernel_check_true)

private theorem tile_rows4_1792 : Holds (rowTest 4) 1792 1800 := @tile (rowTest 4) 1792 8 (by kernel_check_true)

private theorem tile_rows4_1800 : Holds (rowTest 4) 1800 1808 := @tile (rowTest 4) 1800 8 (by kernel_check_true)

private theorem tile_rows4_1808 : Holds (rowTest 4) 1808 1816 := @tile (rowTest 4) 1808 8 (by kernel_check_true)

private theorem tile_rows4_1816 : Holds (rowTest 4) 1816 1824 := @tile (rowTest 4) 1816 8 (by kernel_check_true)

private theorem tile_rows4_1824 : Holds (rowTest 4) 1824 1832 := @tile (rowTest 4) 1824 8 (by kernel_check_true)

private theorem tile_rows4_1832 : Holds (rowTest 4) 1832 1840 := @tile (rowTest 4) 1832 8 (by kernel_check_true)

private theorem tile_rows4_1840 : Holds (rowTest 4) 1840 1848 := @tile (rowTest 4) 1840 8 (by kernel_check_true)

private theorem tile_rows4_1848 : Holds (rowTest 4) 1848 1856 := @tile (rowTest 4) 1848 8 (by kernel_check_true)

private theorem tile_rows4_1856 : Holds (rowTest 4) 1856 1864 := @tile (rowTest 4) 1856 8 (by kernel_check_true)

private theorem tile_rows4_1864 : Holds (rowTest 4) 1864 1872 := @tile (rowTest 4) 1864 8 (by kernel_check_true)

private theorem tile_rows4_1872 : Holds (rowTest 4) 1872 1880 := @tile (rowTest 4) 1872 8 (by kernel_check_true)

private theorem tile_rows4_1880 : Holds (rowTest 4) 1880 1888 := @tile (rowTest 4) 1880 8 (by kernel_check_true)

private theorem tile_rows4_1888 : Holds (rowTest 4) 1888 1896 := @tile (rowTest 4) 1888 8 (by kernel_check_true)

private theorem tile_rows4_1896 : Holds (rowTest 4) 1896 1904 := @tile (rowTest 4) 1896 8 (by kernel_check_true)

private theorem tile_rows4_1904 : Holds (rowTest 4) 1904 1912 := @tile (rowTest 4) 1904 8 (by kernel_check_true)

private theorem tile_rows4_1912 : Holds (rowTest 4) 1912 1920 := @tile (rowTest 4) 1912 8 (by kernel_check_true)

theorem rows4_1600 : Holds (rowTest 4) 1600 1920 :=
  (join (join (join (join (join tile_rows4_1600 tile_rows4_1608) (join tile_rows4_1616 (join tile_rows4_1624 tile_rows4_1632))) (join (join tile_rows4_1640 tile_rows4_1648) (join tile_rows4_1656 (join tile_rows4_1664 tile_rows4_1672)))) (join (join (join tile_rows4_1680 tile_rows4_1688) (join tile_rows4_1696 (join tile_rows4_1704 tile_rows4_1712))) (join (join tile_rows4_1720 tile_rows4_1728) (join tile_rows4_1736 (join tile_rows4_1744 tile_rows4_1752))))) (join (join (join (join tile_rows4_1760 tile_rows4_1768) (join tile_rows4_1776 (join tile_rows4_1784 tile_rows4_1792))) (join (join tile_rows4_1800 tile_rows4_1808) (join tile_rows4_1816 (join tile_rows4_1824 tile_rows4_1832)))) (join (join (join tile_rows4_1840 tile_rows4_1848) (join tile_rows4_1856 (join tile_rows4_1864 tile_rows4_1872))) (join (join tile_rows4_1880 tile_rows4_1888) (join tile_rows4_1896 (join tile_rows4_1904 tile_rows4_1912))))))

end Levine.SpaceCensus.Archive
