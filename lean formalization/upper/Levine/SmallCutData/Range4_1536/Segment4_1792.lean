import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_1792 : Holds (test 4) 1792 1804 := @tile (test 4) 1792 12 (by kernel_check_true)
private theorem p4_1804 : Holds (test 4) 1804 1816 := @tile (test 4) 1804 12 (by kernel_check_true)
private theorem p4_1816 : Holds (test 4) 1816 1828 := @tile (test 4) 1816 12 (by kernel_check_true)
private theorem p4_1828 : Holds (test 4) 1828 1840 := @tile (test 4) 1828 12 (by kernel_check_true)
private theorem p4_1840 : Holds (test 4) 1840 1852 := @tile (test 4) 1840 12 (by kernel_check_true)
private theorem p4_1852 : Holds (test 4) 1852 1864 := @tile (test 4) 1852 12 (by kernel_check_true)
private theorem p4_1864 : Holds (test 4) 1864 1876 := @tile (test 4) 1864 12 (by kernel_check_true)
private theorem p4_1876 : Holds (test 4) 1876 1888 := @tile (test 4) 1876 12 (by kernel_check_true)
private theorem p4_1888 : Holds (test 4) 1888 1900 := @tile (test 4) 1888 12 (by kernel_check_true)
private theorem p4_1900 : Holds (test 4) 1900 1912 := @tile (test 4) 1900 12 (by kernel_check_true)
private theorem p4_1912 : Holds (test 4) 1912 1924 := @tile (test 4) 1912 12 (by kernel_check_true)
private theorem p4_1924 : Holds (test 4) 1924 1936 := @tile (test 4) 1924 12 (by kernel_check_true)
private theorem p4_1936 : Holds (test 4) 1936 1948 := @tile (test 4) 1936 12 (by kernel_check_true)
private theorem p4_1948 : Holds (test 4) 1948 1960 := @tile (test 4) 1948 12 (by kernel_check_true)
private theorem p4_1960 : Holds (test 4) 1960 1972 := @tile (test 4) 1960 12 (by kernel_check_true)
private theorem p4_1972 : Holds (test 4) 1972 1984 := @tile (test 4) 1972 12 (by kernel_check_true)
private theorem p4_1984 : Holds (test 4) 1984 1996 := @tile (test 4) 1984 12 (by kernel_check_true)
private theorem p4_1996 : Holds (test 4) 1996 2008 := @tile (test 4) 1996 12 (by kernel_check_true)
private theorem p4_2008 : Holds (test 4) 2008 2020 := @tile (test 4) 2008 12 (by kernel_check_true)
private theorem p4_2020 : Holds (test 4) 2020 2032 := @tile (test 4) 2020 12 (by kernel_check_true)
private theorem p4_2032 : Holds (test 4) 2032 2044 := @tile (test 4) 2032 12 (by kernel_check_true)
private theorem p4_2044 : Holds (test 4) 2044 2048 := @tile (test 4) 2044 4 (by kernel_check_true)

theorem segment4_1792 : Holds (test 4) 1792 2048 := (join (join (join (join p4_1792 p4_1804) (join p4_1816 (join p4_1828 p4_1840))) (join (join p4_1852 (join p4_1864 p4_1876)) (join p4_1888 (join p4_1900 p4_1912)))) (join (join (join p4_1924 p4_1936) (join p4_1948 (join p4_1960 p4_1972))) (join (join p4_1984 (join p4_1996 p4_2008)) (join p4_2020 (join p4_2032 p4_2044)))))

end Levine.SmallCutTests
