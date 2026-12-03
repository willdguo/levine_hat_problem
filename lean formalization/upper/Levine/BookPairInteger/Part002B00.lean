import Levine.BookPairNumbers.Part002
import Levine.BookPairPriceData.Part002

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0002_0000 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 0=true := by decide +kernel

private theorem w0002_0001 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 1=true := by decide +kernel

private theorem w0002_0002 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 2=true := by decide +kernel

private theorem w0002_0003 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 3=true := by decide +kernel

private theorem w0002_0004 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 4=true := by decide +kernel

private theorem w0002_0005 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 5=true := by decide +kernel

private theorem w0002_0006 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 6=true := by decide +kernel

private theorem w0002_0007 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 7=true := by decide +kernel

private theorem w0002_0008 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 8=true := by decide +kernel

private theorem w0002_0009 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 9=true := by decide +kernel

private theorem w0002_0010 : Machine.window 9 0 Numbers.base0002 PriceData.ledger0002 96 10=true := by decide +kernel

theorem batch0002_0000 : Machine.batch 9 0 Numbers.base0002 PriceData.ledger0002 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0002_0000) w0002_0001) w0002_0002) w0002_0003) w0002_0004) w0002_0005) w0002_0006) w0002_0007) w0002_0008) w0002_0009) w0002_0010)

end Levine.BookPair.IntegerChecks
