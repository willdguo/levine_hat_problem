import Levine.BookPairNumbers.Part028
import Levine.BookPairPriceData.Part028

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0212_0000 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 0=true := by decide +kernel

private theorem w0212_0001 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 1=true := by decide +kernel

private theorem w0212_0002 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 2=true := by decide +kernel

private theorem w0212_0003 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 3=true := by decide +kernel

private theorem w0212_0004 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 4=true := by decide +kernel

private theorem w0212_0005 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 5=true := by decide +kernel

private theorem w0212_0006 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 6=true := by decide +kernel

private theorem w0212_0007 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 7=true := by decide +kernel

private theorem w0212_0008 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 8=true := by decide +kernel

private theorem w0212_0009 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 9=true := by decide +kernel

private theorem w0212_0010 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 10=true := by decide +kernel

private theorem w0212_0011 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 11=true := by decide +kernel

private theorem w0212_0012 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 12=true := by decide +kernel

private theorem w0212_0013 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 13=true := by decide +kernel

private theorem w0212_0014 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 14=true := by decide +kernel

private theorem w0212_0015 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 15=true := by decide +kernel

private theorem w0212_0016 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 16=true := by decide +kernel

private theorem w0212_0017 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 17=true := by decide +kernel

private theorem w0212_0018 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 18=true := by decide +kernel

private theorem w0212_0019 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 19=true := by decide +kernel

private theorem w0212_0020 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 20=true := by decide +kernel

private theorem w0212_0021 : Machine.window 10 0 Numbers.base0212 PriceData.ledger0212 96 21=true := by decide +kernel

theorem batch0212_0000 : Machine.batch 10 0 Numbers.base0212 PriceData.ledger0212 96 0 22=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0212_0000) w0212_0001) w0212_0002) w0212_0003) w0212_0004) w0212_0005) w0212_0006) w0212_0007) w0212_0008) w0212_0009) w0212_0010) w0212_0011) w0212_0012) w0212_0013) w0212_0014) w0212_0015) w0212_0016) w0212_0017) w0212_0018) w0212_0019) w0212_0020) w0212_0021)

end Levine.BookPair.IntegerChecks
