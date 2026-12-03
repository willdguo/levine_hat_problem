import Levine.BookPairNumbers.Part062
import Levine.BookPairPriceData.Part062

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w6193_0000 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 0=true := by decide +kernel

private theorem w6193_0001 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 1=true := by decide +kernel

private theorem w6193_0002 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 2=true := by decide +kernel

private theorem w6193_0003 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 3=true := by decide +kernel

private theorem w6193_0004 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 4=true := by decide +kernel

private theorem w6193_0005 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 5=true := by decide +kernel

private theorem w6193_0006 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 6=true := by decide +kernel

private theorem w6193_0007 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 7=true := by decide +kernel

theorem batch6193_0000 : Machine.batch 9 0 Numbers.base6193 PriceData.ledger6193 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6193_0000) w6193_0001) w6193_0002) w6193_0003) w6193_0004) w6193_0005) w6193_0006) w6193_0007)

private theorem w7059_0000 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 0=true := by decide +kernel

private theorem w7059_0001 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 1=true := by decide +kernel

private theorem w7059_0002 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 2=true := by decide +kernel

private theorem w7059_0003 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 3=true := by decide +kernel

private theorem w7059_0004 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 4=true := by decide +kernel

private theorem w7059_0005 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 5=true := by decide +kernel

private theorem w7059_0006 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 6=true := by decide +kernel

private theorem w7059_0007 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 7=true := by decide +kernel

theorem batch7059_0000 : Machine.batch 9 0 Numbers.base7059 PriceData.ledger7059 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7059_0000) w7059_0001) w7059_0002) w7059_0003) w7059_0004) w7059_0005) w7059_0006) w7059_0007)

private theorem w6771_0000 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 0=true := by decide +kernel

private theorem w6771_0001 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 1=true := by decide +kernel

private theorem w6771_0002 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 2=true := by decide +kernel

private theorem w6771_0003 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 3=true := by decide +kernel

private theorem w6771_0004 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 4=true := by decide +kernel

private theorem w6771_0005 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 5=true := by decide +kernel

private theorem w6771_0006 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 6=true := by decide +kernel

private theorem w6771_0007 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 7=true := by decide +kernel

private theorem w6771_0008 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 8=true := by decide +kernel

theorem batch6771_0000 : Machine.batch 9 0 Numbers.base6771 PriceData.ledger6771 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6771_0000) w6771_0001) w6771_0002) w6771_0003) w6771_0004) w6771_0005) w6771_0006) w6771_0007) w6771_0008)

private theorem w6934_0000 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 0=true := by decide +kernel

private theorem w6934_0001 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 1=true := by decide +kernel

private theorem w6934_0002 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 2=true := by decide +kernel

private theorem w6934_0003 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 3=true := by decide +kernel

private theorem w6934_0004 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 4=true := by decide +kernel

private theorem w6934_0005 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 5=true := by decide +kernel

private theorem w6934_0006 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 6=true := by decide +kernel

private theorem w6934_0007 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 7=true := by decide +kernel

private theorem w6934_0008 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 8=true := by decide +kernel

theorem batch6934_0000 : Machine.batch 9 0 Numbers.base6934 PriceData.ledger6934 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6934_0000) w6934_0001) w6934_0002) w6934_0003) w6934_0004) w6934_0005) w6934_0006) w6934_0007) w6934_0008)

private theorem w7057_0000 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 0=true := by decide +kernel

private theorem w7057_0001 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 1=true := by decide +kernel

private theorem w7057_0002 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 2=true := by decide +kernel

private theorem w7057_0003 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 3=true := by decide +kernel

private theorem w7057_0004 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 4=true := by decide +kernel

private theorem w7057_0005 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 5=true := by decide +kernel

private theorem w7057_0006 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 6=true := by decide +kernel

private theorem w7057_0007 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 7=true := by decide +kernel

private theorem w7057_0008 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 8=true := by decide +kernel

private theorem w7057_0009 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 9=true := by decide +kernel

theorem batch7057_0000 : Machine.batch 10 0 Numbers.base7057 PriceData.ledger7057 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7057_0000) w7057_0001) w7057_0002) w7057_0003) w7057_0004) w7057_0005) w7057_0006) w7057_0007) w7057_0008) w7057_0009)

private theorem w7055_0000 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 0=true := by decide +kernel

private theorem w7055_0001 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 1=true := by decide +kernel

private theorem w7055_0002 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 2=true := by decide +kernel

private theorem w7055_0003 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 3=true := by decide +kernel

private theorem w7055_0004 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 4=true := by decide +kernel

private theorem w7055_0005 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 5=true := by decide +kernel

private theorem w7055_0006 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 6=true := by decide +kernel

private theorem w7055_0007 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 7=true := by decide +kernel

private theorem w7055_0008 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 8=true := by decide +kernel

private theorem w7055_0009 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 9=true := by decide +kernel

private theorem w7055_0010 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 10=true := by decide +kernel

private theorem w7055_0011 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 11=true := by decide +kernel

theorem batch7055_0000 : Machine.batch 10 0 Numbers.base7055 PriceData.ledger7055 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7055_0000) w7055_0001) w7055_0002) w7055_0003) w7055_0004) w7055_0005) w7055_0006) w7055_0007) w7055_0008) w7055_0009) w7055_0010) w7055_0011)

private theorem w7054_0000 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 0=true := by decide +kernel

private theorem w7054_0001 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 1=true := by decide +kernel

private theorem w7054_0002 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 2=true := by decide +kernel

private theorem w7054_0003 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 3=true := by decide +kernel

private theorem w7054_0004 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 4=true := by decide +kernel

private theorem w7054_0005 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 5=true := by decide +kernel

private theorem w7054_0006 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 6=true := by decide +kernel

private theorem w7054_0007 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 7=true := by decide +kernel

private theorem w7054_0008 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 8=true := by decide +kernel

private theorem w7054_0009 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 9=true := by decide +kernel

private theorem w7054_0010 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 10=true := by decide +kernel

private theorem w7054_0011 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 11=true := by decide +kernel

private theorem w7054_0012 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 12=true := by decide +kernel

private theorem w7054_0013 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 13=true := by decide +kernel

private theorem w7054_0014 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 14=true := by decide +kernel

theorem batch7054_0000 : Machine.batch 9 0 Numbers.base7054 PriceData.ledger7054 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7054_0000) w7054_0001) w7054_0002) w7054_0003) w7054_0004) w7054_0005) w7054_0006) w7054_0007) w7054_0008) w7054_0009) w7054_0010) w7054_0011) w7054_0012) w7054_0013) w7054_0014)

end Levine.BookPair.IntegerChecks
