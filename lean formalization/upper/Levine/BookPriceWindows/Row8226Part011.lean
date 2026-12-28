import Levine.BookPairClassNumbers.Part073
import Levine.BookPairPriceData.Part073
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false


private theorem join_windows {n : Nat} {a : Fin 3} {b : Int} {L : PriceSearch.PriceLedger}
    {step j : Nat}
    (x : Projected.window n a b L step (2*j) = true)
    (y : Projected.window n a b L step (2*j+1) = true) :
    Projected.window n a b L (2*step) j = true := by
  simp only [Projected.window, List.all_eq_true, List.mem_range] at x y ⊢
  intro i hi
  by_cases h : i < step
  · rw [show 2*step*j = step*(2*j) by rw [Nat.mul_comm 2 step, Nat.mul_assoc]]
    exact x i h
  · rw [show 2*step*j+i = step*(2*j+1)+(i-step) by
          rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm step 2]
          omega]
    exact y (i-step) (by omega)


private theorem batch8226Part011_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 0 = true := rfl
private theorem batch8226Part011_window0_piece1848 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1848=true := by kernel_check_true
private theorem batch8226Part011_window0_piece1849 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1849=true := by kernel_check_true
private theorem batch8226Part011_window0_piece1850 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1850=true := by kernel_check_true
private theorem batch8226Part011_window0_piece1851 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1851=true := by kernel_check_true
private theorem batch8226Part011_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 = true :=
  (join_windows (step := 48) (j := 462) (join_windows (step := 24) (j := 924) batch8226Part011_window0_piece1848 batch8226Part011_window0_piece1849) (join_windows (step := 24) (j := 925) batch8226Part011_window0_piece1850 batch8226Part011_window0_piece1851))
private theorem batch8226Part011_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 1 = true := Projected.grow batch8226Part011_initial batch8226Part011_window0
private theorem batch8226Part011_window1_piece1852 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1852=true := by kernel_check_true
private theorem batch8226Part011_window1_piece1853 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1853=true := by kernel_check_true
private theorem batch8226Part011_window1_piece1854 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1854=true := by kernel_check_true
private theorem batch8226Part011_window1_piece1855 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1855=true := by kernel_check_true
private theorem batch8226Part011_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 463 = true :=
  (join_windows (step := 48) (j := 463) (join_windows (step := 24) (j := 926) batch8226Part011_window1_piece1852 batch8226Part011_window1_piece1853) (join_windows (step := 24) (j := 927) batch8226Part011_window1_piece1854 batch8226Part011_window1_piece1855))
private theorem batch8226Part011_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 2 = true := Projected.grow batch8226Part011_through0 batch8226Part011_window1
private theorem batch8226Part011_window2_piece1856 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1856=true := by kernel_check_true
private theorem batch8226Part011_window2_piece1857 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1857=true := by kernel_check_true
private theorem batch8226Part011_window2_piece1858 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1858=true := by kernel_check_true
private theorem batch8226Part011_window2_piece1859 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1859=true := by kernel_check_true
private theorem batch8226Part011_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 464 = true :=
  (join_windows (step := 48) (j := 464) (join_windows (step := 24) (j := 928) batch8226Part011_window2_piece1856 batch8226Part011_window2_piece1857) (join_windows (step := 24) (j := 929) batch8226Part011_window2_piece1858 batch8226Part011_window2_piece1859))
private theorem batch8226Part011_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 3 = true := Projected.grow batch8226Part011_through1 batch8226Part011_window2
private theorem batch8226Part011_window3_piece1860 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1860=true := by kernel_check_true
private theorem batch8226Part011_window3_piece1861 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1861=true := by kernel_check_true
private theorem batch8226Part011_window3_piece1862 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1862=true := by kernel_check_true
private theorem batch8226Part011_window3_piece1863 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1863=true := by kernel_check_true
private theorem batch8226Part011_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 465 = true :=
  (join_windows (step := 48) (j := 465) (join_windows (step := 24) (j := 930) batch8226Part011_window3_piece1860 batch8226Part011_window3_piece1861) (join_windows (step := 24) (j := 931) batch8226Part011_window3_piece1862 batch8226Part011_window3_piece1863))
private theorem batch8226Part011_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 4 = true := Projected.grow batch8226Part011_through2 batch8226Part011_window3
private theorem batch8226Part011_window4_piece1864 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1864=true := by kernel_check_true
private theorem batch8226Part011_window4_piece1865 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1865=true := by kernel_check_true
private theorem batch8226Part011_window4_piece1866 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1866=true := by kernel_check_true
private theorem batch8226Part011_window4_piece1867 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1867=true := by kernel_check_true
private theorem batch8226Part011_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 466 = true :=
  (join_windows (step := 48) (j := 466) (join_windows (step := 24) (j := 932) batch8226Part011_window4_piece1864 batch8226Part011_window4_piece1865) (join_windows (step := 24) (j := 933) batch8226Part011_window4_piece1866 batch8226Part011_window4_piece1867))
private theorem batch8226Part011_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 5 = true := Projected.grow batch8226Part011_through3 batch8226Part011_window4
private theorem batch8226Part011_window5_piece1868 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1868=true := by kernel_check_true
private theorem batch8226Part011_window5_piece1869 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1869=true := by kernel_check_true
private theorem batch8226Part011_window5_piece1870 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1870=true := by kernel_check_true
private theorem batch8226Part011_window5_piece1871 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1871=true := by kernel_check_true
private theorem batch8226Part011_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 467 = true :=
  (join_windows (step := 48) (j := 467) (join_windows (step := 24) (j := 934) batch8226Part011_window5_piece1868 batch8226Part011_window5_piece1869) (join_windows (step := 24) (j := 935) batch8226Part011_window5_piece1870 batch8226Part011_window5_piece1871))
private theorem batch8226Part011_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 6 = true := Projected.grow batch8226Part011_through4 batch8226Part011_window5
private theorem batch8226Part011_window6_piece1872 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1872=true := by kernel_check_true
private theorem batch8226Part011_window6_piece1873 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1873=true := by kernel_check_true
private theorem batch8226Part011_window6_piece1874 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1874=true := by kernel_check_true
private theorem batch8226Part011_window6_piece1875 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1875=true := by kernel_check_true
private theorem batch8226Part011_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 468 = true :=
  (join_windows (step := 48) (j := 468) (join_windows (step := 24) (j := 936) batch8226Part011_window6_piece1872 batch8226Part011_window6_piece1873) (join_windows (step := 24) (j := 937) batch8226Part011_window6_piece1874 batch8226Part011_window6_piece1875))
private theorem batch8226Part011_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 7 = true := Projected.grow batch8226Part011_through5 batch8226Part011_window6
private theorem batch8226Part011_window7_piece1876 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1876=true := by kernel_check_true
private theorem batch8226Part011_window7_piece1877 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1877=true := by kernel_check_true
private theorem batch8226Part011_window7_piece1878 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1878=true := by kernel_check_true
private theorem batch8226Part011_window7_piece1879 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1879=true := by kernel_check_true
private theorem batch8226Part011_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 469 = true :=
  (join_windows (step := 48) (j := 469) (join_windows (step := 24) (j := 938) batch8226Part011_window7_piece1876 batch8226Part011_window7_piece1877) (join_windows (step := 24) (j := 939) batch8226Part011_window7_piece1878 batch8226Part011_window7_piece1879))
private theorem batch8226Part011_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 8 = true := Projected.grow batch8226Part011_through6 batch8226Part011_window7
private theorem batch8226Part011_window8_piece1880 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1880=true := by kernel_check_true
private theorem batch8226Part011_window8_piece1881 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1881=true := by kernel_check_true
private theorem batch8226Part011_window8_piece1882 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1882=true := by kernel_check_true
private theorem batch8226Part011_window8_piece1883 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1883=true := by kernel_check_true
private theorem batch8226Part011_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 470 = true :=
  (join_windows (step := 48) (j := 470) (join_windows (step := 24) (j := 940) batch8226Part011_window8_piece1880 batch8226Part011_window8_piece1881) (join_windows (step := 24) (j := 941) batch8226Part011_window8_piece1882 batch8226Part011_window8_piece1883))
private theorem batch8226Part011_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 9 = true := Projected.grow batch8226Part011_through7 batch8226Part011_window8
private theorem batch8226Part011_window9_piece1884 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1884=true := by kernel_check_true
private theorem batch8226Part011_window9_piece1885 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1885=true := by kernel_check_true
private theorem batch8226Part011_window9_piece1886 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1886=true := by kernel_check_true
private theorem batch8226Part011_window9_piece1887 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1887=true := by kernel_check_true
private theorem batch8226Part011_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 471 = true :=
  (join_windows (step := 48) (j := 471) (join_windows (step := 24) (j := 942) batch8226Part011_window9_piece1884 batch8226Part011_window9_piece1885) (join_windows (step := 24) (j := 943) batch8226Part011_window9_piece1886 batch8226Part011_window9_piece1887))
private theorem batch8226Part011_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 10 = true := Projected.grow batch8226Part011_through8 batch8226Part011_window9
private theorem batch8226Part011_window10_piece1888 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1888=true := by kernel_check_true
private theorem batch8226Part011_window10_piece1889 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1889=true := by kernel_check_true
private theorem batch8226Part011_window10_piece1890 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1890=true := by kernel_check_true
private theorem batch8226Part011_window10_piece1891 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1891=true := by kernel_check_true
private theorem batch8226Part011_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 472 = true :=
  (join_windows (step := 48) (j := 472) (join_windows (step := 24) (j := 944) batch8226Part011_window10_piece1888 batch8226Part011_window10_piece1889) (join_windows (step := 24) (j := 945) batch8226Part011_window10_piece1890 batch8226Part011_window10_piece1891))
private theorem batch8226Part011_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 11 = true := Projected.grow batch8226Part011_through9 batch8226Part011_window10
private theorem batch8226Part011_window11_piece1892 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1892=true := by kernel_check_true
private theorem batch8226Part011_window11_piece1893 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1893=true := by kernel_check_true
private theorem batch8226Part011_window11_piece1894 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1894=true := by kernel_check_true
private theorem batch8226Part011_window11_piece1895 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1895=true := by kernel_check_true
private theorem batch8226Part011_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 473 = true :=
  (join_windows (step := 48) (j := 473) (join_windows (step := 24) (j := 946) batch8226Part011_window11_piece1892 batch8226Part011_window11_piece1893) (join_windows (step := 24) (j := 947) batch8226Part011_window11_piece1894 batch8226Part011_window11_piece1895))
private theorem batch8226Part011_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 12 = true := Projected.grow batch8226Part011_through10 batch8226Part011_window11
private theorem batch8226Part011_window12_piece1896 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1896=true := by kernel_check_true
private theorem batch8226Part011_window12_piece1897 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1897=true := by kernel_check_true
private theorem batch8226Part011_window12_piece1898 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1898=true := by kernel_check_true
private theorem batch8226Part011_window12_piece1899 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1899=true := by kernel_check_true
private theorem batch8226Part011_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 474 = true :=
  (join_windows (step := 48) (j := 474) (join_windows (step := 24) (j := 948) batch8226Part011_window12_piece1896 batch8226Part011_window12_piece1897) (join_windows (step := 24) (j := 949) batch8226Part011_window12_piece1898 batch8226Part011_window12_piece1899))
private theorem batch8226Part011_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 13 = true := Projected.grow batch8226Part011_through11 batch8226Part011_window12
private theorem batch8226Part011_window13_piece1900 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1900=true := by kernel_check_true
private theorem batch8226Part011_window13_piece1901 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1901=true := by kernel_check_true
private theorem batch8226Part011_window13_piece1902 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1902=true := by kernel_check_true
private theorem batch8226Part011_window13_piece1903 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1903=true := by kernel_check_true
private theorem batch8226Part011_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 475 = true :=
  (join_windows (step := 48) (j := 475) (join_windows (step := 24) (j := 950) batch8226Part011_window13_piece1900 batch8226Part011_window13_piece1901) (join_windows (step := 24) (j := 951) batch8226Part011_window13_piece1902 batch8226Part011_window13_piece1903))
private theorem batch8226Part011_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 14 = true := Projected.grow batch8226Part011_through12 batch8226Part011_window13
private theorem batch8226Part011_window14_piece1904 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1904=true := by kernel_check_true
private theorem batch8226Part011_window14_piece1905 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1905=true := by kernel_check_true
private theorem batch8226Part011_window14_piece1906 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1906=true := by kernel_check_true
private theorem batch8226Part011_window14_piece1907 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1907=true := by kernel_check_true
private theorem batch8226Part011_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 476 = true :=
  (join_windows (step := 48) (j := 476) (join_windows (step := 24) (j := 952) batch8226Part011_window14_piece1904 batch8226Part011_window14_piece1905) (join_windows (step := 24) (j := 953) batch8226Part011_window14_piece1906 batch8226Part011_window14_piece1907))
private theorem batch8226Part011_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 15 = true := Projected.grow batch8226Part011_through13 batch8226Part011_window14
private theorem batch8226Part011_window15_piece1908 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1908=true := by kernel_check_true
private theorem batch8226Part011_window15_piece1909 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1909=true := by kernel_check_true
private theorem batch8226Part011_window15_piece1910 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1910=true := by kernel_check_true
private theorem batch8226Part011_window15_piece1911 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1911=true := by kernel_check_true
private theorem batch8226Part011_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 477 = true :=
  (join_windows (step := 48) (j := 477) (join_windows (step := 24) (j := 954) batch8226Part011_window15_piece1908 batch8226Part011_window15_piece1909) (join_windows (step := 24) (j := 955) batch8226Part011_window15_piece1910 batch8226Part011_window15_piece1911))
private theorem batch8226Part011_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 16 = true := Projected.grow batch8226Part011_through14 batch8226Part011_window15
private theorem batch8226Part011_window16_piece1912 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1912=true := by kernel_check_true
private theorem batch8226Part011_window16_piece1913 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1913=true := by kernel_check_true
private theorem batch8226Part011_window16_piece1914 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1914=true := by kernel_check_true
private theorem batch8226Part011_window16_piece1915 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1915=true := by kernel_check_true
private theorem batch8226Part011_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 478 = true :=
  (join_windows (step := 48) (j := 478) (join_windows (step := 24) (j := 956) batch8226Part011_window16_piece1912 batch8226Part011_window16_piece1913) (join_windows (step := 24) (j := 957) batch8226Part011_window16_piece1914 batch8226Part011_window16_piece1915))
private theorem batch8226Part011_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 17 = true := Projected.grow batch8226Part011_through15 batch8226Part011_window16
private theorem batch8226Part011_window17_piece1916 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1916=true := by kernel_check_true
private theorem batch8226Part011_window17_piece1917 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1917=true := by kernel_check_true
private theorem batch8226Part011_window17_piece1918 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1918=true := by kernel_check_true
private theorem batch8226Part011_window17_piece1919 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1919=true := by kernel_check_true
private theorem batch8226Part011_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 479 = true :=
  (join_windows (step := 48) (j := 479) (join_windows (step := 24) (j := 958) batch8226Part011_window17_piece1916 batch8226Part011_window17_piece1917) (join_windows (step := 24) (j := 959) batch8226Part011_window17_piece1918 batch8226Part011_window17_piece1919))
private theorem batch8226Part011_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 18 = true := Projected.grow batch8226Part011_through16 batch8226Part011_window17
private theorem batch8226Part011_window18_piece1920 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1920=true := by kernel_check_true
private theorem batch8226Part011_window18_piece1921 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1921=true := by kernel_check_true
private theorem batch8226Part011_window18_piece1922 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1922=true := by kernel_check_true
private theorem batch8226Part011_window18_piece1923 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1923=true := by kernel_check_true
private theorem batch8226Part011_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 480 = true :=
  (join_windows (step := 48) (j := 480) (join_windows (step := 24) (j := 960) batch8226Part011_window18_piece1920 batch8226Part011_window18_piece1921) (join_windows (step := 24) (j := 961) batch8226Part011_window18_piece1922 batch8226Part011_window18_piece1923))
private theorem batch8226Part011_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 19 = true := Projected.grow batch8226Part011_through17 batch8226Part011_window18
private theorem batch8226Part011_window19_piece1924 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1924=true := by kernel_check_true
private theorem batch8226Part011_window19_piece1925 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1925=true := by kernel_check_true
private theorem batch8226Part011_window19_piece1926 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1926=true := by kernel_check_true
private theorem batch8226Part011_window19_piece1927 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1927=true := by kernel_check_true
private theorem batch8226Part011_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 481 = true :=
  (join_windows (step := 48) (j := 481) (join_windows (step := 24) (j := 962) batch8226Part011_window19_piece1924 batch8226Part011_window19_piece1925) (join_windows (step := 24) (j := 963) batch8226Part011_window19_piece1926 batch8226Part011_window19_piece1927))
private theorem batch8226Part011_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 20 = true := Projected.grow batch8226Part011_through18 batch8226Part011_window19
private theorem batch8226Part011_window20_piece1928 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1928=true := by kernel_check_true
private theorem batch8226Part011_window20_piece1929 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1929=true := by kernel_check_true
private theorem batch8226Part011_window20_piece1930 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1930=true := by kernel_check_true
private theorem batch8226Part011_window20_piece1931 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1931=true := by kernel_check_true
private theorem batch8226Part011_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 482 = true :=
  (join_windows (step := 48) (j := 482) (join_windows (step := 24) (j := 964) batch8226Part011_window20_piece1928 batch8226Part011_window20_piece1929) (join_windows (step := 24) (j := 965) batch8226Part011_window20_piece1930 batch8226Part011_window20_piece1931))
private theorem batch8226Part011_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 21 = true := Projected.grow batch8226Part011_through19 batch8226Part011_window20
private theorem batch8226Part011_window21_piece1932 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1932=true := by kernel_check_true
private theorem batch8226Part011_window21_piece1933 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1933=true := by kernel_check_true
private theorem batch8226Part011_window21_piece1934 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1934=true := by kernel_check_true
private theorem batch8226Part011_window21_piece1935 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1935=true := by kernel_check_true
private theorem batch8226Part011_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 483 = true :=
  (join_windows (step := 48) (j := 483) (join_windows (step := 24) (j := 966) batch8226Part011_window21_piece1932 batch8226Part011_window21_piece1933) (join_windows (step := 24) (j := 967) batch8226Part011_window21_piece1934 batch8226Part011_window21_piece1935))
private theorem batch8226Part011_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 22 = true := Projected.grow batch8226Part011_through20 batch8226Part011_window21
private theorem batch8226Part011_window22_piece1936 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1936=true := by kernel_check_true
private theorem batch8226Part011_window22_piece1937 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1937=true := by kernel_check_true
private theorem batch8226Part011_window22_piece1938 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1938=true := by kernel_check_true
private theorem batch8226Part011_window22_piece1939 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1939=true := by kernel_check_true
private theorem batch8226Part011_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 484 = true :=
  (join_windows (step := 48) (j := 484) (join_windows (step := 24) (j := 968) batch8226Part011_window22_piece1936 batch8226Part011_window22_piece1937) (join_windows (step := 24) (j := 969) batch8226Part011_window22_piece1938 batch8226Part011_window22_piece1939))
private theorem batch8226Part011_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 23 = true := Projected.grow batch8226Part011_through21 batch8226Part011_window22
private theorem batch8226Part011_window23_piece1940 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1940=true := by kernel_check_true
private theorem batch8226Part011_window23_piece1941 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1941=true := by kernel_check_true
private theorem batch8226Part011_window23_piece1942 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1942=true := by kernel_check_true
private theorem batch8226Part011_window23_piece1943 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1943=true := by kernel_check_true
private theorem batch8226Part011_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 485 = true :=
  (join_windows (step := 48) (j := 485) (join_windows (step := 24) (j := 970) batch8226Part011_window23_piece1940 batch8226Part011_window23_piece1941) (join_windows (step := 24) (j := 971) batch8226Part011_window23_piece1942 batch8226Part011_window23_piece1943))
private theorem batch8226Part011_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 24 = true := Projected.grow batch8226Part011_through22 batch8226Part011_window23
private theorem batch8226Part011_window24_piece1944 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1944=true := by kernel_check_true
private theorem batch8226Part011_window24_piece1945 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1945=true := by kernel_check_true
private theorem batch8226Part011_window24_piece1946 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1946=true := by kernel_check_true
private theorem batch8226Part011_window24_piece1947 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1947=true := by kernel_check_true
private theorem batch8226Part011_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 486 = true :=
  (join_windows (step := 48) (j := 486) (join_windows (step := 24) (j := 972) batch8226Part011_window24_piece1944 batch8226Part011_window24_piece1945) (join_windows (step := 24) (j := 973) batch8226Part011_window24_piece1946 batch8226Part011_window24_piece1947))
private theorem batch8226Part011_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 25 = true := Projected.grow batch8226Part011_through23 batch8226Part011_window24
private theorem batch8226Part011_window25_piece1948 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1948=true := by kernel_check_true
private theorem batch8226Part011_window25_piece1949 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1949=true := by kernel_check_true
private theorem batch8226Part011_window25_piece1950 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1950=true := by kernel_check_true
private theorem batch8226Part011_window25_piece1951 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1951=true := by kernel_check_true
private theorem batch8226Part011_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 487 = true :=
  (join_windows (step := 48) (j := 487) (join_windows (step := 24) (j := 974) batch8226Part011_window25_piece1948 batch8226Part011_window25_piece1949) (join_windows (step := 24) (j := 975) batch8226Part011_window25_piece1950 batch8226Part011_window25_piece1951))
private theorem batch8226Part011_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 26 = true := Projected.grow batch8226Part011_through24 batch8226Part011_window25
private theorem batch8226Part011_window26_piece1952 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1952=true := by kernel_check_true
private theorem batch8226Part011_window26_piece1953 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1953=true := by kernel_check_true
private theorem batch8226Part011_window26_piece1954 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1954=true := by kernel_check_true
private theorem batch8226Part011_window26_piece1955 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1955=true := by kernel_check_true
private theorem batch8226Part011_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 488 = true :=
  (join_windows (step := 48) (j := 488) (join_windows (step := 24) (j := 976) batch8226Part011_window26_piece1952 batch8226Part011_window26_piece1953) (join_windows (step := 24) (j := 977) batch8226Part011_window26_piece1954 batch8226Part011_window26_piece1955))
private theorem batch8226Part011_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 27 = true := Projected.grow batch8226Part011_through25 batch8226Part011_window26
private theorem batch8226Part011_window27_piece1956 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1956=true := by kernel_check_true
private theorem batch8226Part011_window27_piece1957 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1957=true := by kernel_check_true
private theorem batch8226Part011_window27_piece1958 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1958=true := by kernel_check_true
private theorem batch8226Part011_window27_piece1959 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1959=true := by kernel_check_true
private theorem batch8226Part011_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 489 = true :=
  (join_windows (step := 48) (j := 489) (join_windows (step := 24) (j := 978) batch8226Part011_window27_piece1956 batch8226Part011_window27_piece1957) (join_windows (step := 24) (j := 979) batch8226Part011_window27_piece1958 batch8226Part011_window27_piece1959))
private theorem batch8226Part011_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 28 = true := Projected.grow batch8226Part011_through26 batch8226Part011_window27
private theorem batch8226Part011_window28_piece1960 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1960=true := by kernel_check_true
private theorem batch8226Part011_window28_piece1961 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1961=true := by kernel_check_true
private theorem batch8226Part011_window28_piece1962 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1962=true := by kernel_check_true
private theorem batch8226Part011_window28_piece1963 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1963=true := by kernel_check_true
private theorem batch8226Part011_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 490 = true :=
  (join_windows (step := 48) (j := 490) (join_windows (step := 24) (j := 980) batch8226Part011_window28_piece1960 batch8226Part011_window28_piece1961) (join_windows (step := 24) (j := 981) batch8226Part011_window28_piece1962 batch8226Part011_window28_piece1963))
private theorem batch8226Part011_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 29 = true := Projected.grow batch8226Part011_through27 batch8226Part011_window28
private theorem batch8226Part011_window29_piece1964 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1964=true := by kernel_check_true
private theorem batch8226Part011_window29_piece1965 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1965=true := by kernel_check_true
private theorem batch8226Part011_window29_piece1966 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1966=true := by kernel_check_true
private theorem batch8226Part011_window29_piece1967 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1967=true := by kernel_check_true
private theorem batch8226Part011_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 491 = true :=
  (join_windows (step := 48) (j := 491) (join_windows (step := 24) (j := 982) batch8226Part011_window29_piece1964 batch8226Part011_window29_piece1965) (join_windows (step := 24) (j := 983) batch8226Part011_window29_piece1966 batch8226Part011_window29_piece1967))
private theorem batch8226Part011_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 30 = true := Projected.grow batch8226Part011_through28 batch8226Part011_window29
private theorem batch8226Part011_window30_piece1968 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1968=true := by kernel_check_true
private theorem batch8226Part011_window30_piece1969 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1969=true := by kernel_check_true
private theorem batch8226Part011_window30_piece1970 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1970=true := by kernel_check_true
private theorem batch8226Part011_window30_piece1971 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1971=true := by kernel_check_true
private theorem batch8226Part011_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 492 = true :=
  (join_windows (step := 48) (j := 492) (join_windows (step := 24) (j := 984) batch8226Part011_window30_piece1968 batch8226Part011_window30_piece1969) (join_windows (step := 24) (j := 985) batch8226Part011_window30_piece1970 batch8226Part011_window30_piece1971))
private theorem batch8226Part011_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 31 = true := Projected.grow batch8226Part011_through29 batch8226Part011_window30
private theorem batch8226Part011_window31_piece1972 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1972=true := by kernel_check_true
private theorem batch8226Part011_window31_piece1973 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1973=true := by kernel_check_true
private theorem batch8226Part011_window31_piece1974 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1974=true := by kernel_check_true
private theorem batch8226Part011_window31_piece1975 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1975=true := by kernel_check_true
private theorem batch8226Part011_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 493 = true :=
  (join_windows (step := 48) (j := 493) (join_windows (step := 24) (j := 986) batch8226Part011_window31_piece1972 batch8226Part011_window31_piece1973) (join_windows (step := 24) (j := 987) batch8226Part011_window31_piece1974 batch8226Part011_window31_piece1975))
private theorem batch8226Part011_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 32 = true := Projected.grow batch8226Part011_through30 batch8226Part011_window31
private theorem batch8226Part011_window32_piece1976 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1976=true := by kernel_check_true
private theorem batch8226Part011_window32_piece1977 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1977=true := by kernel_check_true
private theorem batch8226Part011_window32_piece1978 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1978=true := by kernel_check_true
private theorem batch8226Part011_window32_piece1979 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1979=true := by kernel_check_true
private theorem batch8226Part011_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 494 = true :=
  (join_windows (step := 48) (j := 494) (join_windows (step := 24) (j := 988) batch8226Part011_window32_piece1976 batch8226Part011_window32_piece1977) (join_windows (step := 24) (j := 989) batch8226Part011_window32_piece1978 batch8226Part011_window32_piece1979))
private theorem batch8226Part011_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 33 = true := Projected.grow batch8226Part011_through31 batch8226Part011_window32
private theorem batch8226Part011_window33_piece1980 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1980=true := by kernel_check_true
private theorem batch8226Part011_window33_piece1981 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1981=true := by kernel_check_true
private theorem batch8226Part011_window33_piece1982 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1982=true := by kernel_check_true
private theorem batch8226Part011_window33_piece1983 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1983=true := by kernel_check_true
private theorem batch8226Part011_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 495 = true :=
  (join_windows (step := 48) (j := 495) (join_windows (step := 24) (j := 990) batch8226Part011_window33_piece1980 batch8226Part011_window33_piece1981) (join_windows (step := 24) (j := 991) batch8226Part011_window33_piece1982 batch8226Part011_window33_piece1983))
private theorem batch8226Part011_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 34 = true := Projected.grow batch8226Part011_through32 batch8226Part011_window33
private theorem batch8226Part011_window34_piece1984 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1984=true := by kernel_check_true
private theorem batch8226Part011_window34_piece1985 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1985=true := by kernel_check_true
private theorem batch8226Part011_window34_piece1986 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1986=true := by kernel_check_true
private theorem batch8226Part011_window34_piece1987 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1987=true := by kernel_check_true
private theorem batch8226Part011_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 496 = true :=
  (join_windows (step := 48) (j := 496) (join_windows (step := 24) (j := 992) batch8226Part011_window34_piece1984 batch8226Part011_window34_piece1985) (join_windows (step := 24) (j := 993) batch8226Part011_window34_piece1986 batch8226Part011_window34_piece1987))
private theorem batch8226Part011_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 35 = true := Projected.grow batch8226Part011_through33 batch8226Part011_window34
private theorem batch8226Part011_window35_piece1988 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1988=true := by kernel_check_true
private theorem batch8226Part011_window35_piece1989 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1989=true := by kernel_check_true
private theorem batch8226Part011_window35_piece1990 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1990=true := by kernel_check_true
private theorem batch8226Part011_window35_piece1991 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1991=true := by kernel_check_true
private theorem batch8226Part011_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 497 = true :=
  (join_windows (step := 48) (j := 497) (join_windows (step := 24) (j := 994) batch8226Part011_window35_piece1988 batch8226Part011_window35_piece1989) (join_windows (step := 24) (j := 995) batch8226Part011_window35_piece1990 batch8226Part011_window35_piece1991))
private theorem batch8226Part011_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 36 = true := Projected.grow batch8226Part011_through34 batch8226Part011_window35
private theorem batch8226Part011_window36_piece1992 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1992=true := by kernel_check_true
private theorem batch8226Part011_window36_piece1993 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1993=true := by kernel_check_true
private theorem batch8226Part011_window36_piece1994 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1994=true := by kernel_check_true
private theorem batch8226Part011_window36_piece1995 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1995=true := by kernel_check_true
private theorem batch8226Part011_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 498 = true :=
  (join_windows (step := 48) (j := 498) (join_windows (step := 24) (j := 996) batch8226Part011_window36_piece1992 batch8226Part011_window36_piece1993) (join_windows (step := 24) (j := 997) batch8226Part011_window36_piece1994 batch8226Part011_window36_piece1995))
private theorem batch8226Part011_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 37 = true := Projected.grow batch8226Part011_through35 batch8226Part011_window36
private theorem batch8226Part011_window37_piece1996 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1996=true := by kernel_check_true
private theorem batch8226Part011_window37_piece1997 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1997=true := by kernel_check_true
private theorem batch8226Part011_window37_piece1998 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1998=true := by kernel_check_true
private theorem batch8226Part011_window37_piece1999 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1999=true := by kernel_check_true
private theorem batch8226Part011_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 499 = true :=
  (join_windows (step := 48) (j := 499) (join_windows (step := 24) (j := 998) batch8226Part011_window37_piece1996 batch8226Part011_window37_piece1997) (join_windows (step := 24) (j := 999) batch8226Part011_window37_piece1998 batch8226Part011_window37_piece1999))
private theorem batch8226Part011_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 38 = true := Projected.grow batch8226Part011_through36 batch8226Part011_window37
private theorem batch8226Part011_window38_piece2000 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2000=true := by kernel_check_true
private theorem batch8226Part011_window38_piece2001 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2001=true := by kernel_check_true
private theorem batch8226Part011_window38_piece2002 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2002=true := by kernel_check_true
private theorem batch8226Part011_window38_piece2003 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2003=true := by kernel_check_true
private theorem batch8226Part011_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 500 = true :=
  (join_windows (step := 48) (j := 500) (join_windows (step := 24) (j := 1000) batch8226Part011_window38_piece2000 batch8226Part011_window38_piece2001) (join_windows (step := 24) (j := 1001) batch8226Part011_window38_piece2002 batch8226Part011_window38_piece2003))
private theorem batch8226Part011_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 39 = true := Projected.grow batch8226Part011_through37 batch8226Part011_window38
private theorem batch8226Part011_window39_piece2004 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2004=true := by kernel_check_true
private theorem batch8226Part011_window39_piece2005 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2005=true := by kernel_check_true
private theorem batch8226Part011_window39_piece2006 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2006=true := by kernel_check_true
private theorem batch8226Part011_window39_piece2007 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2007=true := by kernel_check_true
private theorem batch8226Part011_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 501 = true :=
  (join_windows (step := 48) (j := 501) (join_windows (step := 24) (j := 1002) batch8226Part011_window39_piece2004 batch8226Part011_window39_piece2005) (join_windows (step := 24) (j := 1003) batch8226Part011_window39_piece2006 batch8226Part011_window39_piece2007))
private theorem batch8226Part011_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 40 = true := Projected.grow batch8226Part011_through38 batch8226Part011_window39
private theorem batch8226Part011_window40_piece2008 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2008=true := by kernel_check_true
private theorem batch8226Part011_window40_piece2009 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2009=true := by kernel_check_true
private theorem batch8226Part011_window40_piece2010 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2010=true := by kernel_check_true
private theorem batch8226Part011_window40_piece2011 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2011=true := by kernel_check_true
private theorem batch8226Part011_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 502 = true :=
  (join_windows (step := 48) (j := 502) (join_windows (step := 24) (j := 1004) batch8226Part011_window40_piece2008 batch8226Part011_window40_piece2009) (join_windows (step := 24) (j := 1005) batch8226Part011_window40_piece2010 batch8226Part011_window40_piece2011))
private theorem batch8226Part011_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 41 = true := Projected.grow batch8226Part011_through39 batch8226Part011_window40
private theorem batch8226Part011_window41_piece2012 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2012=true := by kernel_check_true
private theorem batch8226Part011_window41_piece2013 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2013=true := by kernel_check_true
private theorem batch8226Part011_window41_piece2014 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2014=true := by kernel_check_true
private theorem batch8226Part011_window41_piece2015 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2015=true := by kernel_check_true
private theorem batch8226Part011_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 503 = true :=
  (join_windows (step := 48) (j := 503) (join_windows (step := 24) (j := 1006) batch8226Part011_window41_piece2012 batch8226Part011_window41_piece2013) (join_windows (step := 24) (j := 1007) batch8226Part011_window41_piece2014 batch8226Part011_window41_piece2015))
private theorem batch8226Part011_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 42 = true := Projected.grow batch8226Part011_through40 batch8226Part011_window41
theorem batch8226Part011 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 462 42 = true := batch8226Part011_through41

end Levine.BookPair.IntegerChecks
