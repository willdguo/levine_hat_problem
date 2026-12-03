import Levine.BookPairNumbers.Part062
import Levine.BookPairPriceData.Part062

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w6225_0000 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 0=true := by decide +kernel

private theorem w6225_0001 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 1=true := by decide +kernel

private theorem w6225_0002 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 2=true := by decide +kernel

private theorem w6225_0003 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 3=true := by decide +kernel

private theorem w6225_0004 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 4=true := by decide +kernel

private theorem w6225_0005 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 5=true := by decide +kernel

private theorem w6225_0006 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 6=true := by decide +kernel

private theorem w6225_0007 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 7=true := by decide +kernel

theorem batch6225_0000 : Machine.batch 9 0 Numbers.base6225 PriceData.ledger6225 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6225_0000) w6225_0001) w6225_0002) w6225_0003) w6225_0004) w6225_0005) w6225_0006) w6225_0007)

private theorem w7063_0000 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 0=true := by decide +kernel

private theorem w7063_0001 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 1=true := by decide +kernel

private theorem w7063_0002 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 2=true := by decide +kernel

private theorem w7063_0003 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 3=true := by decide +kernel

private theorem w7063_0004 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 4=true := by decide +kernel

private theorem w7063_0005 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 5=true := by decide +kernel

private theorem w7063_0006 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 6=true := by decide +kernel

private theorem w7063_0007 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 7=true := by decide +kernel

theorem batch7063_0000 : Machine.batch 9 0 Numbers.base7063 PriceData.ledger7063 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7063_0000) w7063_0001) w7063_0002) w7063_0003) w7063_0004) w7063_0005) w7063_0006) w7063_0007)

private theorem w6185_0000 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 0=true := by decide +kernel

private theorem w6185_0001 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 1=true := by decide +kernel

private theorem w6185_0002 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 2=true := by decide +kernel

private theorem w6185_0003 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 3=true := by decide +kernel

private theorem w6185_0004 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 4=true := by decide +kernel

private theorem w6185_0005 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 5=true := by decide +kernel

private theorem w6185_0006 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 6=true := by decide +kernel

private theorem w6185_0007 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 7=true := by decide +kernel

theorem batch6185_0000 : Machine.batch 9 0 Numbers.base6185 PriceData.ledger6185 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6185_0000) w6185_0001) w6185_0002) w6185_0003) w6185_0004) w6185_0005) w6185_0006) w6185_0007)

private theorem w6988_0000 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 0=true := by decide +kernel

private theorem w6988_0001 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 1=true := by decide +kernel

private theorem w6988_0002 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 2=true := by decide +kernel

private theorem w6988_0003 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 3=true := by decide +kernel

private theorem w6988_0004 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 4=true := by decide +kernel

private theorem w6988_0005 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 5=true := by decide +kernel

private theorem w6988_0006 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 6=true := by decide +kernel

private theorem w6988_0007 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 7=true := by decide +kernel

theorem batch6988_0000 : Machine.batch 9 0 Numbers.base6988 PriceData.ledger6988 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6988_0000) w6988_0001) w6988_0002) w6988_0003) w6988_0004) w6988_0005) w6988_0006) w6988_0007)

private theorem w6189_0000 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 0=true := by decide +kernel

private theorem w6189_0001 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 1=true := by decide +kernel

private theorem w6189_0002 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 2=true := by decide +kernel

private theorem w6189_0003 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 3=true := by decide +kernel

private theorem w6189_0004 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 4=true := by decide +kernel

private theorem w6189_0005 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 5=true := by decide +kernel

private theorem w6189_0006 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 6=true := by decide +kernel

private theorem w6189_0007 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 7=true := by decide +kernel

theorem batch6189_0000 : Machine.batch 9 0 Numbers.base6189 PriceData.ledger6189 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6189_0000) w6189_0001) w6189_0002) w6189_0003) w6189_0004) w6189_0005) w6189_0006) w6189_0007)

private theorem w7065_0000 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 0=true := by decide +kernel

private theorem w7065_0001 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 1=true := by decide +kernel

private theorem w7065_0002 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 2=true := by decide +kernel

private theorem w7065_0003 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 3=true := by decide +kernel

private theorem w7065_0004 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 4=true := by decide +kernel

private theorem w7065_0005 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 5=true := by decide +kernel

private theorem w7065_0006 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 6=true := by decide +kernel

private theorem w7065_0007 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 7=true := by decide +kernel

theorem batch7065_0000 : Machine.batch 9 0 Numbers.base7065 PriceData.ledger7065 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7065_0000) w7065_0001) w7065_0002) w7065_0003) w7065_0004) w7065_0005) w7065_0006) w7065_0007)

private theorem w7008_0000 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 0=true := by decide +kernel

private theorem w7008_0001 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 1=true := by decide +kernel

private theorem w7008_0002 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 2=true := by decide +kernel

private theorem w7008_0003 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 3=true := by decide +kernel

private theorem w7008_0004 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 4=true := by decide +kernel

private theorem w7008_0005 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 5=true := by decide +kernel

private theorem w7008_0006 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 6=true := by decide +kernel

private theorem w7008_0007 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 7=true := by decide +kernel

theorem batch7008_0000 : Machine.batch 9 0 Numbers.base7008 PriceData.ledger7008 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7008_0000) w7008_0001) w7008_0002) w7008_0003) w7008_0004) w7008_0005) w7008_0006) w7008_0007)

private theorem w6191_0000 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 0=true := by decide +kernel

private theorem w6191_0001 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 1=true := by decide +kernel

private theorem w6191_0002 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 2=true := by decide +kernel

private theorem w6191_0003 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 3=true := by decide +kernel

private theorem w6191_0004 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 4=true := by decide +kernel

private theorem w6191_0005 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 5=true := by decide +kernel

private theorem w6191_0006 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 6=true := by decide +kernel

private theorem w6191_0007 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 7=true := by decide +kernel

theorem batch6191_0000 : Machine.batch 9 0 Numbers.base6191 PriceData.ledger6191 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6191_0000) w6191_0001) w6191_0002) w6191_0003) w6191_0004) w6191_0005) w6191_0006) w6191_0007)

private theorem w7061_0000 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 0=true := by decide +kernel

private theorem w7061_0001 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 1=true := by decide +kernel

private theorem w7061_0002 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 2=true := by decide +kernel

private theorem w7061_0003 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 3=true := by decide +kernel

private theorem w7061_0004 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 4=true := by decide +kernel

private theorem w7061_0005 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 5=true := by decide +kernel

private theorem w7061_0006 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 6=true := by decide +kernel

private theorem w7061_0007 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 7=true := by decide +kernel

theorem batch7061_0000 : Machine.batch 9 0 Numbers.base7061 PriceData.ledger7061 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7061_0000) w7061_0001) w7061_0002) w7061_0003) w7061_0004) w7061_0005) w7061_0006) w7061_0007)

end Levine.BookPair.IntegerChecks
