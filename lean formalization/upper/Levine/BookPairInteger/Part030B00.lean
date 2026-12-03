import Levine.BookPairNumbers.Part030
import Levine.BookPairPriceData.Part030

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0224_0000 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 0=true := by decide +kernel

private theorem w0224_0001 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 1=true := by decide +kernel

private theorem w0224_0002 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 2=true := by decide +kernel

private theorem w0224_0003 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 3=true := by decide +kernel

private theorem w0224_0004 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 4=true := by decide +kernel

private theorem w0224_0005 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 5=true := by decide +kernel

private theorem w0224_0006 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 6=true := by decide +kernel

private theorem w0224_0007 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 7=true := by decide +kernel

private theorem w0224_0008 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 8=true := by decide +kernel

private theorem w0224_0009 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 9=true := by decide +kernel

private theorem w0224_0010 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 10=true := by decide +kernel

private theorem w0224_0011 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 11=true := by decide +kernel

private theorem w0224_0012 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 12=true := by decide +kernel

theorem batch0224_0000 : Machine.batch 9 0 Numbers.base0224 PriceData.ledger0224 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0224_0000) w0224_0001) w0224_0002) w0224_0003) w0224_0004) w0224_0005) w0224_0006) w0224_0007) w0224_0008) w0224_0009) w0224_0010) w0224_0011) w0224_0012)

private theorem w0221_0000 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 0=true := by decide +kernel

private theorem w0221_0001 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 1=true := by decide +kernel

private theorem w0221_0002 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 2=true := by decide +kernel

private theorem w0221_0003 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 3=true := by decide +kernel

private theorem w0221_0004 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 4=true := by decide +kernel

private theorem w0221_0005 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 5=true := by decide +kernel

private theorem w0221_0006 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 6=true := by decide +kernel

private theorem w0221_0007 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 7=true := by decide +kernel

private theorem w0221_0008 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 8=true := by decide +kernel

private theorem w0221_0009 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 9=true := by decide +kernel

private theorem w0221_0010 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 10=true := by decide +kernel

private theorem w0221_0011 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 11=true := by decide +kernel

private theorem w0221_0012 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 12=true := by decide +kernel

private theorem w0221_0013 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 13=true := by decide +kernel

private theorem w0221_0014 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 14=true := by decide +kernel

private theorem w0221_0015 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 15=true := by decide +kernel

private theorem w0221_0016 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 16=true := by decide +kernel

private theorem w0221_0017 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 17=true := by decide +kernel

private theorem w0221_0018 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 18=true := by decide +kernel

theorem batch0221_0000 : Machine.batch 9 0 Numbers.base0221 PriceData.ledger0221 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0221_0000) w0221_0001) w0221_0002) w0221_0003) w0221_0004) w0221_0005) w0221_0006) w0221_0007) w0221_0008) w0221_0009) w0221_0010) w0221_0011) w0221_0012) w0221_0013) w0221_0014) w0221_0015) w0221_0016) w0221_0017) w0221_0018)

end Levine.BookPair.IntegerChecks
