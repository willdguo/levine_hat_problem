import Levine.BookPairNumbers.Part061
import Levine.BookPairPriceData.Part061

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w6061_0000 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 0=true := by decide +kernel

private theorem w6061_0001 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 1=true := by decide +kernel

private theorem w6061_0002 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 2=true := by decide +kernel

private theorem w6061_0003 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 3=true := by decide +kernel

private theorem w6061_0004 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 4=true := by decide +kernel

private theorem w6061_0005 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 5=true := by decide +kernel

private theorem w6061_0006 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 6=true := by decide +kernel

private theorem w6061_0007 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 7=true := by decide +kernel

private theorem w6061_0008 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 8=true := by decide +kernel

private theorem w6061_0009 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 9=true := by decide +kernel

private theorem w6061_0010 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 10=true := by decide +kernel

private theorem w6061_0011 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 11=true := by decide +kernel

private theorem w6061_0012 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 12=true := by decide +kernel

private theorem w6061_0013 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 13=true := by decide +kernel

private theorem w6061_0014 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 14=true := by decide +kernel

private theorem w6061_0015 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 15=true := by decide +kernel

private theorem w6061_0016 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 16=true := by decide +kernel

private theorem w6061_0017 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 17=true := by decide +kernel

private theorem w6061_0018 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 18=true := by decide +kernel

private theorem w6061_0019 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 19=true := by decide +kernel

private theorem w6061_0020 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 20=true := by decide +kernel

private theorem w6061_0021 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 21=true := by decide +kernel

private theorem w6061_0022 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 22=true := by decide +kernel

theorem batch6061_0000 : Machine.batch 9 0 Numbers.base6061 PriceData.ledger6061 96 0 23=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6061_0000) w6061_0001) w6061_0002) w6061_0003) w6061_0004) w6061_0005) w6061_0006) w6061_0007) w6061_0008) w6061_0009) w6061_0010) w6061_0011) w6061_0012) w6061_0013) w6061_0014) w6061_0015) w6061_0016) w6061_0017) w6061_0018) w6061_0019) w6061_0020) w6061_0021) w6061_0022)

end Levine.BookPair.IntegerChecks
