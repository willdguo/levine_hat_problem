import Levine.BookPairNumbers.Part039
import Levine.BookPairPriceData.Part039

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0906_0000 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 0=true := by decide +kernel

private theorem w0906_0001 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 1=true := by decide +kernel

private theorem w0906_0002 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 2=true := by decide +kernel

private theorem w0906_0003 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 3=true := by decide +kernel

private theorem w0906_0004 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 4=true := by decide +kernel

private theorem w0906_0005 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 5=true := by decide +kernel

private theorem w0906_0006 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 6=true := by decide +kernel

private theorem w0906_0007 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 7=true := by decide +kernel

theorem batch0906_0000 : Machine.batch 8 0 Numbers.base0906 PriceData.ledger0906 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0906_0000) w0906_0001) w0906_0002) w0906_0003) w0906_0004) w0906_0005) w0906_0006) w0906_0007)

private theorem w0872_0000 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 0=true := by decide +kernel

private theorem w0872_0001 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 1=true := by decide +kernel

private theorem w0872_0002 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 2=true := by decide +kernel

private theorem w0872_0003 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 3=true := by decide +kernel

private theorem w0872_0004 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 4=true := by decide +kernel

private theorem w0872_0005 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 5=true := by decide +kernel

private theorem w0872_0006 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 6=true := by decide +kernel

private theorem w0872_0007 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 7=true := by decide +kernel

theorem batch0872_0000 : Machine.batch 9 0 Numbers.base0872 PriceData.ledger0872 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0872_0000) w0872_0001) w0872_0002) w0872_0003) w0872_0004) w0872_0005) w0872_0006) w0872_0007)

private theorem w0927_0000 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 0=true := by decide +kernel

private theorem w0927_0001 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 1=true := by decide +kernel

private theorem w0927_0002 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 2=true := by decide +kernel

private theorem w0927_0003 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 3=true := by decide +kernel

private theorem w0927_0004 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 4=true := by decide +kernel

private theorem w0927_0005 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 5=true := by decide +kernel

private theorem w0927_0006 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 6=true := by decide +kernel

private theorem w0927_0007 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 7=true := by decide +kernel

theorem batch0927_0000 : Machine.batch 9 0 Numbers.base0927 PriceData.ledger0927 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0927_0000) w0927_0001) w0927_0002) w0927_0003) w0927_0004) w0927_0005) w0927_0006) w0927_0007)

private theorem w0944_0000 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 0=true := by decide +kernel

private theorem w0944_0001 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 1=true := by decide +kernel

private theorem w0944_0002 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 2=true := by decide +kernel

private theorem w0944_0003 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 3=true := by decide +kernel

private theorem w0944_0004 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 4=true := by decide +kernel

private theorem w0944_0005 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 5=true := by decide +kernel

private theorem w0944_0006 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 6=true := by decide +kernel

private theorem w0944_0007 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 7=true := by decide +kernel

private theorem w0944_0008 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 8=true := by decide +kernel

theorem batch0944_0000 : Machine.batch 9 0 Numbers.base0944 PriceData.ledger0944 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0944_0000) w0944_0001) w0944_0002) w0944_0003) w0944_0004) w0944_0005) w0944_0006) w0944_0007) w0944_0008)

private theorem w0891_0000 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 0=true := by decide +kernel

private theorem w0891_0001 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 1=true := by decide +kernel

private theorem w0891_0002 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 2=true := by decide +kernel

private theorem w0891_0003 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 3=true := by decide +kernel

private theorem w0891_0004 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 4=true := by decide +kernel

private theorem w0891_0005 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 5=true := by decide +kernel

private theorem w0891_0006 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 6=true := by decide +kernel

private theorem w0891_0007 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 7=true := by decide +kernel

private theorem w0891_0008 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 8=true := by decide +kernel

private theorem w0891_0009 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 9=true := by decide +kernel

theorem batch0891_0000 : Machine.batch 10 0 Numbers.base0891 PriceData.ledger0891 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0891_0000) w0891_0001) w0891_0002) w0891_0003) w0891_0004) w0891_0005) w0891_0006) w0891_0007) w0891_0008) w0891_0009)

private theorem w0914_0000 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 0=true := by decide +kernel

private theorem w0914_0001 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 1=true := by decide +kernel

private theorem w0914_0002 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 2=true := by decide +kernel

private theorem w0914_0003 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 3=true := by decide +kernel

private theorem w0914_0004 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 4=true := by decide +kernel

private theorem w0914_0005 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 5=true := by decide +kernel

private theorem w0914_0006 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 6=true := by decide +kernel

private theorem w0914_0007 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 7=true := by decide +kernel

private theorem w0914_0008 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 8=true := by decide +kernel

private theorem w0914_0009 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 9=true := by decide +kernel

theorem batch0914_0000 : Machine.batch 9 0 Numbers.base0914 PriceData.ledger0914 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0914_0000) w0914_0001) w0914_0002) w0914_0003) w0914_0004) w0914_0005) w0914_0006) w0914_0007) w0914_0008) w0914_0009)

private theorem w0924_0000 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 0=true := by decide +kernel

private theorem w0924_0001 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 1=true := by decide +kernel

private theorem w0924_0002 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 2=true := by decide +kernel

private theorem w0924_0003 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 3=true := by decide +kernel

private theorem w0924_0004 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 4=true := by decide +kernel

private theorem w0924_0005 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 5=true := by decide +kernel

private theorem w0924_0006 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 6=true := by decide +kernel

private theorem w0924_0007 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 7=true := by decide +kernel

private theorem w0924_0008 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 8=true := by decide +kernel

private theorem w0924_0009 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 9=true := by decide +kernel

theorem batch0924_0000 : Machine.batch 9 0 Numbers.base0924 PriceData.ledger0924 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0924_0000) w0924_0001) w0924_0002) w0924_0003) w0924_0004) w0924_0005) w0924_0006) w0924_0007) w0924_0008) w0924_0009)

private theorem w0929_0000 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 0=true := by decide +kernel

private theorem w0929_0001 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 1=true := by decide +kernel

private theorem w0929_0002 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 2=true := by decide +kernel

private theorem w0929_0003 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 3=true := by decide +kernel

private theorem w0929_0004 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 4=true := by decide +kernel

private theorem w0929_0005 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 5=true := by decide +kernel

private theorem w0929_0006 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 6=true := by decide +kernel

private theorem w0929_0007 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 7=true := by decide +kernel

private theorem w0929_0008 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 8=true := by decide +kernel

private theorem w0929_0009 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 9=true := by decide +kernel

private theorem w0929_0010 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 10=true := by decide +kernel

theorem batch0929_0000 : Machine.batch 9 0 Numbers.base0929 PriceData.ledger0929 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0929_0000) w0929_0001) w0929_0002) w0929_0003) w0929_0004) w0929_0005) w0929_0006) w0929_0007) w0929_0008) w0929_0009) w0929_0010)

end Levine.BookPair.IntegerChecks
