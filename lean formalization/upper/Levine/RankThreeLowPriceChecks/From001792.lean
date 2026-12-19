import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile1792 : Holds test 1792 1796 :=
  @tile test 1792 4 (by kernel_check_true)

private theorem tile1796 : Holds test 1796 1800 :=
  @tile test 1796 4 (by kernel_check_true)

private theorem tile1800 : Holds test 1800 1804 :=
  @tile test 1800 4 (by kernel_check_true)

private theorem tile1804 : Holds test 1804 1808 :=
  @tile test 1804 4 (by kernel_check_true)

private theorem tile1808 : Holds test 1808 1812 :=
  @tile test 1808 4 (by kernel_check_true)

private theorem tile1812 : Holds test 1812 1816 :=
  @tile test 1812 4 (by kernel_check_true)

private theorem tile1816 : Holds test 1816 1820 :=
  @tile test 1816 4 (by kernel_check_true)

private theorem tile1820 : Holds test 1820 1824 :=
  @tile test 1820 4 (by kernel_check_true)

private theorem tile1824 : Holds test 1824 1828 :=
  @tile test 1824 4 (by kernel_check_true)

private theorem tile1828 : Holds test 1828 1832 :=
  @tile test 1828 4 (by kernel_check_true)

private theorem tile1832 : Holds test 1832 1836 :=
  @tile test 1832 4 (by kernel_check_true)

private theorem tile1836 : Holds test 1836 1840 :=
  @tile test 1836 4 (by kernel_check_true)

private theorem tile1840 : Holds test 1840 1844 :=
  @tile test 1840 4 (by kernel_check_true)

private theorem tile1844 : Holds test 1844 1848 :=
  @tile test 1844 4 (by kernel_check_true)

private theorem tile1848 : Holds test 1848 1852 :=
  @tile test 1848 4 (by kernel_check_true)

private theorem tile1852 : Holds test 1852 1856 :=
  @tile test 1852 4 (by kernel_check_true)

private theorem tile1856 : Holds test 1856 1860 :=
  @tile test 1856 4 (by kernel_check_true)

private theorem tile1860 : Holds test 1860 1861 :=
  @tile test 1860 1 (by kernel_check_true)

private theorem tile1861 : Holds test 1861 1862 :=
  @tile test 1861 1 (by kernel_check_true)

private theorem tile1862 : Holds test 1862 1863 :=
  @tile test 1862 1 (by kernel_check_true)

private theorem tile1863 : Holds test 1863 1864 :=
  @tile test 1863 1 (by kernel_check_true)

private theorem tile1864 : Holds test 1864 1868 :=
  @tile test 1864 4 (by kernel_check_true)

private theorem tile1868 : Holds test 1868 1872 :=
  @tile test 1868 4 (by kernel_check_true)

private theorem tile1872 : Holds test 1872 1876 :=
  @tile test 1872 4 (by kernel_check_true)

private theorem tile1876 : Holds test 1876 1880 :=
  @tile test 1876 4 (by kernel_check_true)

private theorem tile1880 : Holds test 1880 1884 :=
  @tile test 1880 4 (by kernel_check_true)

private theorem tile1884 : Holds test 1884 1888 :=
  @tile test 1884 4 (by kernel_check_true)

private theorem tile1888 : Holds test 1888 1892 :=
  @tile test 1888 4 (by kernel_check_true)

private theorem tile1892 : Holds test 1892 1896 :=
  @tile test 1892 4 (by kernel_check_true)

private theorem tile1896 : Holds test 1896 1900 :=
  @tile test 1896 4 (by kernel_check_true)

private theorem tile1900 : Holds test 1900 1904 :=
  @tile test 1900 4 (by kernel_check_true)

private theorem tile1904 : Holds test 1904 1908 :=
  @tile test 1904 4 (by kernel_check_true)

private theorem tile1908 : Holds test 1908 1912 :=
  @tile test 1908 4 (by kernel_check_true)

private theorem tile1912 : Holds test 1912 1916 :=
  @tile test 1912 4 (by kernel_check_true)

private theorem tile1916 : Holds test 1916 1920 :=
  @tile test 1916 4 (by kernel_check_true)

private theorem tile1920 : Holds test 1920 1924 :=
  @tile test 1920 4 (by kernel_check_true)

private theorem tile1924 : Holds test 1924 1928 :=
  @tile test 1924 4 (by kernel_check_true)

private theorem tile1928 : Holds test 1928 1932 :=
  @tile test 1928 4 (by kernel_check_true)

private theorem tile1932 : Holds test 1932 1936 :=
  @tile test 1932 4 (by kernel_check_true)

private theorem tile1936 : Holds test 1936 1940 :=
  @tile test 1936 4 (by kernel_check_true)

private theorem tile1940 : Holds test 1940 1944 :=
  @tile test 1940 4 (by kernel_check_true)

private theorem tile1944 : Holds test 1944 1948 :=
  @tile test 1944 4 (by kernel_check_true)

private theorem tile1948 : Holds test 1948 1952 :=
  @tile test 1948 4 (by kernel_check_true)

private theorem tile1952 : Holds test 1952 1956 :=
  @tile test 1952 4 (by kernel_check_true)

private theorem tile1956 : Holds test 1956 1960 :=
  @tile test 1956 4 (by kernel_check_true)

private theorem tile1960 : Holds test 1960 1964 :=
  @tile test 1960 4 (by kernel_check_true)

private theorem tile1964 : Holds test 1964 1968 :=
  @tile test 1964 4 (by kernel_check_true)

private theorem tile1968 : Holds test 1968 1972 :=
  @tile test 1968 4 (by kernel_check_true)

private theorem tile1972 : Holds test 1972 1976 :=
  @tile test 1972 4 (by kernel_check_true)

private theorem tile1976 : Holds test 1976 1980 :=
  @tile test 1976 4 (by kernel_check_true)

private theorem tile1980 : Holds test 1980 1984 :=
  @tile test 1980 4 (by kernel_check_true)

private theorem tile1984 : Holds test 1984 1988 :=
  @tile test 1984 4 (by kernel_check_true)

private theorem tile1988 : Holds test 1988 1992 :=
  @tile test 1988 4 (by kernel_check_true)

private theorem tile1992 : Holds test 1992 1996 :=
  @tile test 1992 4 (by kernel_check_true)

private theorem tile1996 : Holds test 1996 2000 :=
  @tile test 1996 4 (by kernel_check_true)

private theorem tile2000 : Holds test 2000 2004 :=
  @tile test 2000 4 (by kernel_check_true)

private theorem tile2004 : Holds test 2004 2008 :=
  @tile test 2004 4 (by kernel_check_true)

private theorem tile2008 : Holds test 2008 2012 :=
  @tile test 2008 4 (by kernel_check_true)

private theorem tile2012 : Holds test 2012 2016 :=
  @tile test 2012 4 (by kernel_check_true)

private theorem tile2016 : Holds test 2016 2020 :=
  @tile test 2016 4 (by kernel_check_true)

private theorem tile2020 : Holds test 2020 2024 :=
  @tile test 2020 4 (by kernel_check_true)

private theorem tile2024 : Holds test 2024 2028 :=
  @tile test 2024 4 (by kernel_check_true)

private theorem tile2028 : Holds test 2028 2032 :=
  @tile test 2028 4 (by kernel_check_true)

private theorem tile2032 : Holds test 2032 2036 :=
  @tile test 2032 4 (by kernel_check_true)

private theorem tile2036 : Holds test 2036 2040 :=
  @tile test 2036 4 (by kernel_check_true)

private theorem tile2040 : Holds test 2040 2044 :=
  @tile test 2040 4 (by kernel_check_true)

private theorem tile2044 : Holds test 2044 2048 :=
  @tile test 2044 4 (by kernel_check_true)

theorem rows1792 : Holds test 1792 2048 :=
  (join (join (join (join (join (join tile1792 tile1796) (join tile1800 tile1804)) (join (join tile1808 tile1812) (join tile1816 tile1820))) (join (join (join tile1824 tile1828) (join tile1832 tile1836)) (join (join tile1840 tile1844) (join tile1848 tile1852)))) (join (join (join (join tile1856 tile1860) (join tile1861 tile1862)) (join (join tile1863 tile1864) (join tile1868 tile1872))) (join (join (join tile1876 tile1880) (join tile1884 tile1888)) (join (join tile1892 tile1896) (join tile1900 (join tile1904 tile1908)))))) (join (join (join (join (join tile1912 tile1916) (join tile1920 tile1924)) (join (join tile1928 tile1932) (join tile1936 tile1940))) (join (join (join tile1944 tile1948) (join tile1952 tile1956)) (join (join tile1960 tile1964) (join tile1968 (join tile1972 tile1976))))) (join (join (join (join tile1980 tile1984) (join tile1988 tile1992)) (join (join tile1996 tile2000) (join tile2004 tile2008))) (join (join (join tile2012 tile2016) (join tile2020 tile2024)) (join (join tile2028 tile2032) (join tile2036 (join tile2040 tile2044)))))))

end Levine.RankThreeLowModel
