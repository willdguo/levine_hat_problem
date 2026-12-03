import Levine.BookPairNumbers.Part037
import Levine.BookPairPriceData.Part037

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0683_0000 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 0=true := by decide +kernel

private theorem w0683_0001 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 1=true := by decide +kernel

private theorem w0683_0002 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 2=true := by decide +kernel

private theorem w0683_0003 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 3=true := by decide +kernel

private theorem w0683_0004 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 4=true := by decide +kernel

private theorem w0683_0005 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 5=true := by decide +kernel

private theorem w0683_0006 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 6=true := by decide +kernel

private theorem w0683_0007 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 7=true := by decide +kernel

private theorem w0683_0008 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 8=true := by decide +kernel

private theorem w0683_0009 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 9=true := by decide +kernel

private theorem w0683_0010 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 10=true := by decide +kernel

private theorem w0683_0011 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 11=true := by decide +kernel

private theorem w0683_0012 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 12=true := by decide +kernel

private theorem w0683_0013 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 13=true := by decide +kernel

theorem batch0683_0000 : Machine.batch 10 0 Numbers.base0683 PriceData.ledger0683 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0683_0000) w0683_0001) w0683_0002) w0683_0003) w0683_0004) w0683_0005) w0683_0006) w0683_0007) w0683_0008) w0683_0009) w0683_0010) w0683_0011) w0683_0012) w0683_0013)

private theorem w0608_0000 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 0=true := by decide +kernel

private theorem w0608_0001 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 1=true := by decide +kernel

private theorem w0608_0002 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 2=true := by decide +kernel

private theorem w0608_0003 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 3=true := by decide +kernel

private theorem w0608_0004 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 4=true := by decide +kernel

private theorem w0608_0005 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 5=true := by decide +kernel

private theorem w0608_0006 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 6=true := by decide +kernel

private theorem w0608_0007 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 7=true := by decide +kernel

private theorem w0608_0008 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 8=true := by decide +kernel

private theorem w0608_0009 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 9=true := by decide +kernel

private theorem w0608_0010 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 10=true := by decide +kernel

private theorem w0608_0011 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 11=true := by decide +kernel

private theorem w0608_0012 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 12=true := by decide +kernel

private theorem w0608_0013 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 13=true := by decide +kernel

private theorem w0608_0014 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 14=true := by decide +kernel

private theorem w0608_0015 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 15=true := by decide +kernel

private theorem w0608_0016 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 16=true := by decide +kernel

theorem batch0608_0000 : Machine.batch 9 0 Numbers.base0608 PriceData.ledger0608 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0608_0000) w0608_0001) w0608_0002) w0608_0003) w0608_0004) w0608_0005) w0608_0006) w0608_0007) w0608_0008) w0608_0009) w0608_0010) w0608_0011) w0608_0012) w0608_0013) w0608_0014) w0608_0015) w0608_0016)

end Levine.BookPair.IntegerChecks
