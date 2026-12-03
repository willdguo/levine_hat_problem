import Levine.BookPairNumbers.Part061
import Levine.BookPairPriceData.Part061

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w6171_0000 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 0=true := by decide +kernel

private theorem w6171_0001 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 1=true := by decide +kernel

private theorem w6171_0002 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 2=true := by decide +kernel

private theorem w6171_0003 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 3=true := by decide +kernel

private theorem w6171_0004 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 4=true := by decide +kernel

private theorem w6171_0005 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 5=true := by decide +kernel

private theorem w6171_0006 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 6=true := by decide +kernel

private theorem w6171_0007 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 7=true := by decide +kernel

theorem batch6171_0000 : Machine.batch 9 0 Numbers.base6171 PriceData.ledger6171 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6171_0000) w6171_0001) w6171_0002) w6171_0003) w6171_0004) w6171_0005) w6171_0006) w6171_0007)

private theorem w6178_0000 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 0=true := by decide +kernel

private theorem w6178_0001 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 1=true := by decide +kernel

private theorem w6178_0002 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 2=true := by decide +kernel

private theorem w6178_0003 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 3=true := by decide +kernel

private theorem w6178_0004 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 4=true := by decide +kernel

private theorem w6178_0005 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 5=true := by decide +kernel

private theorem w6178_0006 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 6=true := by decide +kernel

private theorem w6178_0007 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 7=true := by decide +kernel

theorem batch6178_0000 : Machine.batch 9 0 Numbers.base6178 PriceData.ledger6178 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6178_0000) w6178_0001) w6178_0002) w6178_0003) w6178_0004) w6178_0005) w6178_0006) w6178_0007)

private theorem w5950_0000 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 0=true := by decide +kernel

private theorem w5950_0001 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 1=true := by decide +kernel

private theorem w5950_0002 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 2=true := by decide +kernel

private theorem w5950_0003 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 3=true := by decide +kernel

private theorem w5950_0004 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 4=true := by decide +kernel

private theorem w5950_0005 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 5=true := by decide +kernel

private theorem w5950_0006 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 6=true := by decide +kernel

private theorem w5950_0007 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 7=true := by decide +kernel

theorem batch5950_0000 : Machine.batch 9 0 Numbers.base5950 PriceData.ledger5950 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5950_0000) w5950_0001) w5950_0002) w5950_0003) w5950_0004) w5950_0005) w5950_0006) w5950_0007)

private theorem w5852_0000 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 0=true := by decide +kernel

private theorem w5852_0001 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 1=true := by decide +kernel

private theorem w5852_0002 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 2=true := by decide +kernel

private theorem w5852_0003 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 3=true := by decide +kernel

private theorem w5852_0004 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 4=true := by decide +kernel

private theorem w5852_0005 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 5=true := by decide +kernel

private theorem w5852_0006 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 6=true := by decide +kernel

private theorem w5852_0007 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 7=true := by decide +kernel

theorem batch5852_0000 : Machine.batch 9 0 Numbers.base5852 PriceData.ledger5852 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5852_0000) w5852_0001) w5852_0002) w5852_0003) w5852_0004) w5852_0005) w5852_0006) w5852_0007)

private theorem w5975_0000 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 0=true := by decide +kernel

private theorem w5975_0001 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 1=true := by decide +kernel

private theorem w5975_0002 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 2=true := by decide +kernel

private theorem w5975_0003 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 3=true := by decide +kernel

private theorem w5975_0004 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 4=true := by decide +kernel

private theorem w5975_0005 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 5=true := by decide +kernel

private theorem w5975_0006 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 6=true := by decide +kernel

private theorem w5975_0007 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 7=true := by decide +kernel

theorem batch5975_0000 : Machine.batch 9 0 Numbers.base5975 PriceData.ledger5975 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5975_0000) w5975_0001) w5975_0002) w5975_0003) w5975_0004) w5975_0005) w5975_0006) w5975_0007)

private theorem w6183_0000 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 0=true := by decide +kernel

private theorem w6183_0001 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 1=true := by decide +kernel

private theorem w6183_0002 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 2=true := by decide +kernel

private theorem w6183_0003 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 3=true := by decide +kernel

private theorem w6183_0004 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 4=true := by decide +kernel

private theorem w6183_0005 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 5=true := by decide +kernel

private theorem w6183_0006 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 6=true := by decide +kernel

private theorem w6183_0007 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 7=true := by decide +kernel

theorem batch6183_0000 : Machine.batch 9 0 Numbers.base6183 PriceData.ledger6183 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6183_0000) w6183_0001) w6183_0002) w6183_0003) w6183_0004) w6183_0005) w6183_0006) w6183_0007)

private theorem w5836_0000 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 0=true := by decide +kernel

private theorem w5836_0001 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 1=true := by decide +kernel

private theorem w5836_0002 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 2=true := by decide +kernel

private theorem w5836_0003 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 3=true := by decide +kernel

private theorem w5836_0004 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 4=true := by decide +kernel

private theorem w5836_0005 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 5=true := by decide +kernel

private theorem w5836_0006 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 6=true := by decide +kernel

private theorem w5836_0007 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 7=true := by decide +kernel

theorem batch5836_0000 : Machine.batch 9 0 Numbers.base5836 PriceData.ledger5836 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5836_0000) w5836_0001) w5836_0002) w5836_0003) w5836_0004) w5836_0005) w5836_0006) w5836_0007)

private theorem w5904_0000 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 0=true := by decide +kernel

private theorem w5904_0001 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 1=true := by decide +kernel

private theorem w5904_0002 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 2=true := by decide +kernel

private theorem w5904_0003 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 3=true := by decide +kernel

private theorem w5904_0004 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 4=true := by decide +kernel

private theorem w5904_0005 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 5=true := by decide +kernel

private theorem w5904_0006 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 6=true := by decide +kernel

private theorem w5904_0007 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 7=true := by decide +kernel

theorem batch5904_0000 : Machine.batch 9 0 Numbers.base5904 PriceData.ledger5904 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5904_0000) w5904_0001) w5904_0002) w5904_0003) w5904_0004) w5904_0005) w5904_0006) w5904_0007)

private theorem w6019_0000 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 0=true := by decide +kernel

private theorem w6019_0001 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 1=true := by decide +kernel

private theorem w6019_0002 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 2=true := by decide +kernel

private theorem w6019_0003 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 3=true := by decide +kernel

private theorem w6019_0004 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 4=true := by decide +kernel

private theorem w6019_0005 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 5=true := by decide +kernel

private theorem w6019_0006 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 6=true := by decide +kernel

private theorem w6019_0007 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 7=true := by decide +kernel

theorem batch6019_0000 : Machine.batch 9 0 Numbers.base6019 PriceData.ledger6019 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6019_0000) w6019_0001) w6019_0002) w6019_0003) w6019_0004) w6019_0005) w6019_0006) w6019_0007)

end Levine.BookPair.IntegerChecks
