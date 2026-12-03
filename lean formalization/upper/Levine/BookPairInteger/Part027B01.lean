import Levine.BookPairNumbers.Part027
import Levine.BookPairPriceData.Part027

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0200_0000 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 0=true := by decide +kernel

private theorem w0200_0001 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 1=true := by decide +kernel

private theorem w0200_0002 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 2=true := by decide +kernel

private theorem w0200_0003 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 3=true := by decide +kernel

private theorem w0200_0004 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 4=true := by decide +kernel

private theorem w0200_0005 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 5=true := by decide +kernel

private theorem w0200_0006 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 6=true := by decide +kernel

private theorem w0200_0007 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 7=true := by decide +kernel

private theorem w0200_0008 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 8=true := by decide +kernel

private theorem w0200_0009 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 9=true := by decide +kernel

private theorem w0200_0010 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 10=true := by decide +kernel

private theorem w0200_0011 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 11=true := by decide +kernel

private theorem w0200_0012 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 12=true := by decide +kernel

private theorem w0200_0013 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 13=true := by decide +kernel

private theorem w0200_0014 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 14=true := by decide +kernel

private theorem w0200_0015 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 15=true := by decide +kernel

private theorem w0200_0016 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 16=true := by decide +kernel

private theorem w0200_0017 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 17=true := by decide +kernel

private theorem w0200_0018 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 18=true := by decide +kernel

private theorem w0200_0019 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 19=true := by decide +kernel

private theorem w0200_0020 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 20=true := by decide +kernel

private theorem w0200_0021 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 21=true := by decide +kernel

private theorem w0200_0022 : Machine.window 10 0 Numbers.base0200 PriceData.ledger0200 96 22=true := by decide +kernel

theorem batch0200_0000 : Machine.batch 10 0 Numbers.base0200 PriceData.ledger0200 96 0 23=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0200_0000) w0200_0001) w0200_0002) w0200_0003) w0200_0004) w0200_0005) w0200_0006) w0200_0007) w0200_0008) w0200_0009) w0200_0010) w0200_0011) w0200_0012) w0200_0013) w0200_0014) w0200_0015) w0200_0016) w0200_0017) w0200_0018) w0200_0019) w0200_0020) w0200_0021) w0200_0022)

end Levine.BookPair.IntegerChecks
