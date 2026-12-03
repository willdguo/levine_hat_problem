import Levine.BookPairNumbers.Part036
import Levine.BookPairPriceData.Part036

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0380_0000 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 0=true := by decide +kernel

private theorem w0380_0001 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 1=true := by decide +kernel

private theorem w0380_0002 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 2=true := by decide +kernel

private theorem w0380_0003 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 3=true := by decide +kernel

private theorem w0380_0004 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 4=true := by decide +kernel

private theorem w0380_0005 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 5=true := by decide +kernel

private theorem w0380_0006 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 6=true := by decide +kernel

private theorem w0380_0007 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 7=true := by decide +kernel

private theorem w0380_0008 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 8=true := by decide +kernel

private theorem w0380_0009 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 9=true := by decide +kernel

private theorem w0380_0010 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 10=true := by decide +kernel

private theorem w0380_0011 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 11=true := by decide +kernel

private theorem w0380_0012 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 12=true := by decide +kernel

private theorem w0380_0013 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 13=true := by decide +kernel

private theorem w0380_0014 : Machine.window 9 0 Numbers.base0380 PriceData.ledger0380 96 14=true := by decide +kernel

theorem batch0380_0000 : Machine.batch 9 0 Numbers.base0380 PriceData.ledger0380 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0380_0000) w0380_0001) w0380_0002) w0380_0003) w0380_0004) w0380_0005) w0380_0006) w0380_0007) w0380_0008) w0380_0009) w0380_0010) w0380_0011) w0380_0012) w0380_0013) w0380_0014)

private theorem w0413_0000 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 0=true := by decide +kernel

private theorem w0413_0001 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 1=true := by decide +kernel

private theorem w0413_0002 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 2=true := by decide +kernel

private theorem w0413_0003 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 3=true := by decide +kernel

private theorem w0413_0004 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 4=true := by decide +kernel

private theorem w0413_0005 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 5=true := by decide +kernel

private theorem w0413_0006 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 6=true := by decide +kernel

private theorem w0413_0007 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 7=true := by decide +kernel

private theorem w0413_0008 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 8=true := by decide +kernel

private theorem w0413_0009 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 9=true := by decide +kernel

private theorem w0413_0010 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 10=true := by decide +kernel

private theorem w0413_0011 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 11=true := by decide +kernel

private theorem w0413_0012 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 12=true := by decide +kernel

private theorem w0413_0013 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 13=true := by decide +kernel

private theorem w0413_0014 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 14=true := by decide +kernel

private theorem w0413_0015 : Machine.window 10 0 Numbers.base0413 PriceData.ledger0413 96 15=true := by decide +kernel

theorem batch0413_0000 : Machine.batch 10 0 Numbers.base0413 PriceData.ledger0413 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0413_0000) w0413_0001) w0413_0002) w0413_0003) w0413_0004) w0413_0005) w0413_0006) w0413_0007) w0413_0008) w0413_0009) w0413_0010) w0413_0011) w0413_0012) w0413_0013) w0413_0014) w0413_0015)

end Levine.BookPair.IntegerChecks
