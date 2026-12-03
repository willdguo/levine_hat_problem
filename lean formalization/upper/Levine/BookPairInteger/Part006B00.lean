import Levine.BookPairNumbers.Part006
import Levine.BookPairPriceData.Part006

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0014_0000 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 0=true := by decide +kernel

private theorem w0014_0001 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 1=true := by decide +kernel

private theorem w0014_0002 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 2=true := by decide +kernel

private theorem w0014_0003 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 3=true := by decide +kernel

private theorem w0014_0004 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 4=true := by decide +kernel

private theorem w0014_0005 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 5=true := by decide +kernel

private theorem w0014_0006 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 6=true := by decide +kernel

private theorem w0014_0007 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 7=true := by decide +kernel

private theorem w0014_0008 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 8=true := by decide +kernel

private theorem w0014_0009 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 9=true := by decide +kernel

private theorem w0014_0010 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 10=true := by decide +kernel

private theorem w0014_0011 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 11=true := by decide +kernel

private theorem w0014_0012 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 12=true := by decide +kernel

private theorem w0014_0013 : Machine.window 10 0 Numbers.base0014 PriceData.ledger0014 96 13=true := by decide +kernel

theorem batch0014_0000 : Machine.batch 10 0 Numbers.base0014 PriceData.ledger0014 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0014_0000) w0014_0001) w0014_0002) w0014_0003) w0014_0004) w0014_0005) w0014_0006) w0014_0007) w0014_0008) w0014_0009) w0014_0010) w0014_0011) w0014_0012) w0014_0013)

end Levine.BookPair.IntegerChecks
