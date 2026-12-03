import Levine.BookPairNumbers.Part041
import Levine.BookPairPriceData.Part041

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0975_0000 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 0=true := by decide +kernel

private theorem w0975_0001 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 1=true := by decide +kernel

private theorem w0975_0002 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 2=true := by decide +kernel

private theorem w0975_0003 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 3=true := by decide +kernel

private theorem w0975_0004 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 4=true := by decide +kernel

private theorem w0975_0005 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 5=true := by decide +kernel

private theorem w0975_0006 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 6=true := by decide +kernel

private theorem w0975_0007 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 7=true := by decide +kernel

private theorem w0975_0008 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 8=true := by decide +kernel

theorem batch0975_0000 : Machine.batch 9 0 Numbers.base0975 PriceData.ledger0975 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0975_0000) w0975_0001) w0975_0002) w0975_0003) w0975_0004) w0975_0005) w0975_0006) w0975_0007) w0975_0008)

private theorem w0972_0000 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 0=true := by decide +kernel

private theorem w0972_0001 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 1=true := by decide +kernel

private theorem w0972_0002 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 2=true := by decide +kernel

private theorem w0972_0003 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 3=true := by decide +kernel

private theorem w0972_0004 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 4=true := by decide +kernel

private theorem w0972_0005 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 5=true := by decide +kernel

private theorem w0972_0006 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 6=true := by decide +kernel

private theorem w0972_0007 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 7=true := by decide +kernel

private theorem w0972_0008 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 8=true := by decide +kernel

private theorem w0972_0009 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 9=true := by decide +kernel

private theorem w0972_0010 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 10=true := by decide +kernel

private theorem w0972_0011 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 11=true := by decide +kernel

private theorem w0972_0012 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 12=true := by decide +kernel

theorem batch0972_0000 : Machine.batch 8 0 Numbers.base0972 PriceData.ledger0972 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0972_0000) w0972_0001) w0972_0002) w0972_0003) w0972_0004) w0972_0005) w0972_0006) w0972_0007) w0972_0008) w0972_0009) w0972_0010) w0972_0011) w0972_0012)

private theorem w0974_0000 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 0=true := by decide +kernel

private theorem w0974_0001 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 1=true := by decide +kernel

private theorem w0974_0002 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 2=true := by decide +kernel

private theorem w0974_0003 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 3=true := by decide +kernel

private theorem w0974_0004 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 4=true := by decide +kernel

private theorem w0974_0005 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 5=true := by decide +kernel

private theorem w0974_0006 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 6=true := by decide +kernel

private theorem w0974_0007 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 7=true := by decide +kernel

private theorem w0974_0008 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 8=true := by decide +kernel

private theorem w0974_0009 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 9=true := by decide +kernel

private theorem w0974_0010 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 10=true := by decide +kernel

private theorem w0974_0011 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 11=true := by decide +kernel

private theorem w0974_0012 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 12=true := by decide +kernel

theorem batch0974_0000 : Machine.batch 8 0 Numbers.base0974 PriceData.ledger0974 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0974_0000) w0974_0001) w0974_0002) w0974_0003) w0974_0004) w0974_0005) w0974_0006) w0974_0007) w0974_0008) w0974_0009) w0974_0010) w0974_0011) w0974_0012)

private theorem w0970_0000 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 0=true := by decide +kernel

private theorem w0970_0001 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 1=true := by decide +kernel

private theorem w0970_0002 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 2=true := by decide +kernel

private theorem w0970_0003 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 3=true := by decide +kernel

private theorem w0970_0004 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 4=true := by decide +kernel

private theorem w0970_0005 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 5=true := by decide +kernel

private theorem w0970_0006 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 6=true := by decide +kernel

private theorem w0970_0007 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 7=true := by decide +kernel

private theorem w0970_0008 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 8=true := by decide +kernel

private theorem w0970_0009 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 9=true := by decide +kernel

private theorem w0970_0010 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 10=true := by decide +kernel

private theorem w0970_0011 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 11=true := by decide +kernel

private theorem w0970_0012 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 12=true := by decide +kernel

private theorem w0970_0013 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 13=true := by decide +kernel

private theorem w0970_0014 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 14=true := by decide +kernel

theorem batch0970_0000 : Machine.batch 9 0 Numbers.base0970 PriceData.ledger0970 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0970_0000) w0970_0001) w0970_0002) w0970_0003) w0970_0004) w0970_0005) w0970_0006) w0970_0007) w0970_0008) w0970_0009) w0970_0010) w0970_0011) w0970_0012) w0970_0013) w0970_0014)

private theorem w0969_0000 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 0=true := by decide +kernel

private theorem w0969_0001 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 1=true := by decide +kernel

private theorem w0969_0002 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 2=true := by decide +kernel

private theorem w0969_0003 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 3=true := by decide +kernel

private theorem w0969_0004 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 4=true := by decide +kernel

private theorem w0969_0005 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 5=true := by decide +kernel

private theorem w0969_0006 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 6=true := by decide +kernel

private theorem w0969_0007 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 7=true := by decide +kernel

private theorem w0969_0008 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 8=true := by decide +kernel

private theorem w0969_0009 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 9=true := by decide +kernel

private theorem w0969_0010 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 10=true := by decide +kernel

private theorem w0969_0011 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 11=true := by decide +kernel

private theorem w0969_0012 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 12=true := by decide +kernel

private theorem w0969_0013 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 13=true := by decide +kernel

private theorem w0969_0014 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 14=true := by decide +kernel

theorem batch0969_0000 : Machine.batch 9 0 Numbers.base0969 PriceData.ledger0969 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0969_0000) w0969_0001) w0969_0002) w0969_0003) w0969_0004) w0969_0005) w0969_0006) w0969_0007) w0969_0008) w0969_0009) w0969_0010) w0969_0011) w0969_0012) w0969_0013) w0969_0014)

end Levine.BookPair.IntegerChecks
