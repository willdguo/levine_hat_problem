import Levine.BookPairNumbers.Part039
import Levine.BookPairPriceData.Part039

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0900_0000 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 0=true := by decide +kernel

private theorem w0900_0001 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 1=true := by decide +kernel

private theorem w0900_0002 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 2=true := by decide +kernel

private theorem w0900_0003 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 3=true := by decide +kernel

private theorem w0900_0004 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 4=true := by decide +kernel

private theorem w0900_0005 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 5=true := by decide +kernel

private theorem w0900_0006 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 6=true := by decide +kernel

private theorem w0900_0007 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 7=true := by decide +kernel

private theorem w0900_0008 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 8=true := by decide +kernel

private theorem w0900_0009 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 9=true := by decide +kernel

private theorem w0900_0010 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 10=true := by decide +kernel

theorem batch0900_0000 : Machine.batch 9 0 Numbers.base0900 PriceData.ledger0900 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0900_0000) w0900_0001) w0900_0002) w0900_0003) w0900_0004) w0900_0005) w0900_0006) w0900_0007) w0900_0008) w0900_0009) w0900_0010)

private theorem w0953_0000 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 0=true := by decide +kernel

private theorem w0953_0001 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 1=true := by decide +kernel

private theorem w0953_0002 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 2=true := by decide +kernel

private theorem w0953_0003 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 3=true := by decide +kernel

private theorem w0953_0004 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 4=true := by decide +kernel

private theorem w0953_0005 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 5=true := by decide +kernel

private theorem w0953_0006 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 6=true := by decide +kernel

private theorem w0953_0007 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 7=true := by decide +kernel

private theorem w0953_0008 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 8=true := by decide +kernel

private theorem w0953_0009 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 9=true := by decide +kernel

private theorem w0953_0010 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 10=true := by decide +kernel

private theorem w0953_0011 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 11=true := by decide +kernel

theorem batch0953_0000 : Machine.batch 10 0 Numbers.base0953 PriceData.ledger0953 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0953_0000) w0953_0001) w0953_0002) w0953_0003) w0953_0004) w0953_0005) w0953_0006) w0953_0007) w0953_0008) w0953_0009) w0953_0010) w0953_0011)

private theorem w0945_0000 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 0=true := by decide +kernel

private theorem w0945_0001 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 1=true := by decide +kernel

private theorem w0945_0002 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 2=true := by decide +kernel

private theorem w0945_0003 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 3=true := by decide +kernel

private theorem w0945_0004 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 4=true := by decide +kernel

private theorem w0945_0005 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 5=true := by decide +kernel

private theorem w0945_0006 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 6=true := by decide +kernel

private theorem w0945_0007 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 7=true := by decide +kernel

private theorem w0945_0008 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 8=true := by decide +kernel

private theorem w0945_0009 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 9=true := by decide +kernel

private theorem w0945_0010 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 10=true := by decide +kernel

private theorem w0945_0011 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 11=true := by decide +kernel

theorem batch0945_0000 : Machine.batch 10 0 Numbers.base0945 PriceData.ledger0945 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0945_0000) w0945_0001) w0945_0002) w0945_0003) w0945_0004) w0945_0005) w0945_0006) w0945_0007) w0945_0008) w0945_0009) w0945_0010) w0945_0011)

private theorem w0888_0000 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 0=true := by decide +kernel

private theorem w0888_0001 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 1=true := by decide +kernel

private theorem w0888_0002 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 2=true := by decide +kernel

private theorem w0888_0003 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 3=true := by decide +kernel

private theorem w0888_0004 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 4=true := by decide +kernel

private theorem w0888_0005 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 5=true := by decide +kernel

private theorem w0888_0006 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 6=true := by decide +kernel

private theorem w0888_0007 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 7=true := by decide +kernel

private theorem w0888_0008 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 8=true := by decide +kernel

private theorem w0888_0009 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 9=true := by decide +kernel

private theorem w0888_0010 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 10=true := by decide +kernel

private theorem w0888_0011 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 11=true := by decide +kernel

private theorem w0888_0012 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 12=true := by decide +kernel

private theorem w0888_0013 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 13=true := by decide +kernel

private theorem w0888_0014 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 14=true := by decide +kernel

private theorem w0888_0015 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 15=true := by decide +kernel

private theorem w0888_0016 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 16=true := by decide +kernel

private theorem w0888_0017 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 17=true := by decide +kernel

private theorem w0888_0018 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 18=true := by decide +kernel

private theorem w0888_0019 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 19=true := by decide +kernel

private theorem w0888_0020 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 20=true := by decide +kernel

private theorem w0888_0021 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 21=true := by decide +kernel

private theorem w0888_0022 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 22=true := by decide +kernel

private theorem w0888_0023 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 23=true := by decide +kernel

theorem batch0888_0000 : Machine.batch 9 0 Numbers.base0888 PriceData.ledger0888 96 0 24=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0888_0000) w0888_0001) w0888_0002) w0888_0003) w0888_0004) w0888_0005) w0888_0006) w0888_0007) w0888_0008) w0888_0009) w0888_0010) w0888_0011) w0888_0012) w0888_0013) w0888_0014) w0888_0015) w0888_0016) w0888_0017) w0888_0018) w0888_0019) w0888_0020) w0888_0021) w0888_0022) w0888_0023)

end Levine.BookPair.IntegerChecks
