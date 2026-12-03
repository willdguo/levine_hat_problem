import Levine.BookPairNumbers.Part040
import Levine.BookPairPriceData.Part040

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0961_0000 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 0=true := by decide +kernel

private theorem w0961_0001 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 1=true := by decide +kernel

private theorem w0961_0002 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 2=true := by decide +kernel

private theorem w0961_0003 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 3=true := by decide +kernel

private theorem w0961_0004 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 4=true := by decide +kernel

private theorem w0961_0005 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 5=true := by decide +kernel

private theorem w0961_0006 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 6=true := by decide +kernel

private theorem w0961_0007 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 7=true := by decide +kernel

private theorem w0961_0008 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 8=true := by decide +kernel

theorem batch0961_0000 : Machine.batch 9 0 Numbers.base0961 PriceData.ledger0961 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0961_0000) w0961_0001) w0961_0002) w0961_0003) w0961_0004) w0961_0005) w0961_0006) w0961_0007) w0961_0008)

private theorem w0958_0000 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 0=true := by decide +kernel

private theorem w0958_0001 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 1=true := by decide +kernel

private theorem w0958_0002 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 2=true := by decide +kernel

private theorem w0958_0003 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 3=true := by decide +kernel

private theorem w0958_0004 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 4=true := by decide +kernel

private theorem w0958_0005 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 5=true := by decide +kernel

private theorem w0958_0006 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 6=true := by decide +kernel

private theorem w0958_0007 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 7=true := by decide +kernel

private theorem w0958_0008 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 8=true := by decide +kernel

private theorem w0958_0009 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 9=true := by decide +kernel

private theorem w0958_0010 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 10=true := by decide +kernel

theorem batch0958_0000 : Machine.batch 10 0 Numbers.base0958 PriceData.ledger0958 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0958_0000) w0958_0001) w0958_0002) w0958_0003) w0958_0004) w0958_0005) w0958_0006) w0958_0007) w0958_0008) w0958_0009) w0958_0010)

private theorem w0959_0000 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 0=true := by decide +kernel

private theorem w0959_0001 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 1=true := by decide +kernel

private theorem w0959_0002 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 2=true := by decide +kernel

private theorem w0959_0003 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 3=true := by decide +kernel

private theorem w0959_0004 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 4=true := by decide +kernel

private theorem w0959_0005 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 5=true := by decide +kernel

private theorem w0959_0006 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 6=true := by decide +kernel

private theorem w0959_0007 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 7=true := by decide +kernel

private theorem w0959_0008 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 8=true := by decide +kernel

private theorem w0959_0009 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 9=true := by decide +kernel

private theorem w0959_0010 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 10=true := by decide +kernel

private theorem w0959_0011 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 11=true := by decide +kernel

private theorem w0959_0012 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 12=true := by decide +kernel

theorem batch0959_0000 : Machine.batch 8 0 Numbers.base0959 PriceData.ledger0959 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0959_0000) w0959_0001) w0959_0002) w0959_0003) w0959_0004) w0959_0005) w0959_0006) w0959_0007) w0959_0008) w0959_0009) w0959_0010) w0959_0011) w0959_0012)

private theorem w0960_0000 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 0=true := by decide +kernel

private theorem w0960_0001 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 1=true := by decide +kernel

private theorem w0960_0002 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 2=true := by decide +kernel

private theorem w0960_0003 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 3=true := by decide +kernel

private theorem w0960_0004 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 4=true := by decide +kernel

private theorem w0960_0005 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 5=true := by decide +kernel

private theorem w0960_0006 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 6=true := by decide +kernel

private theorem w0960_0007 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 7=true := by decide +kernel

private theorem w0960_0008 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 8=true := by decide +kernel

private theorem w0960_0009 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 9=true := by decide +kernel

private theorem w0960_0010 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 10=true := by decide +kernel

private theorem w0960_0011 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 11=true := by decide +kernel

private theorem w0960_0012 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 12=true := by decide +kernel

private theorem w0960_0013 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 13=true := by decide +kernel

private theorem w0960_0014 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 14=true := by decide +kernel

private theorem w0960_0015 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 15=true := by decide +kernel

private theorem w0960_0016 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 16=true := by decide +kernel

private theorem w0960_0017 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 17=true := by decide +kernel

private theorem w0960_0018 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 18=true := by decide +kernel

theorem batch0960_0000 : Machine.batch 9 0 Numbers.base0960 PriceData.ledger0960 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0960_0000) w0960_0001) w0960_0002) w0960_0003) w0960_0004) w0960_0005) w0960_0006) w0960_0007) w0960_0008) w0960_0009) w0960_0010) w0960_0011) w0960_0012) w0960_0013) w0960_0014) w0960_0015) w0960_0016) w0960_0017) w0960_0018)

private theorem w0957_0000 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 0=true := by decide +kernel

private theorem w0957_0001 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 1=true := by decide +kernel

private theorem w0957_0002 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 2=true := by decide +kernel

private theorem w0957_0003 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 3=true := by decide +kernel

private theorem w0957_0004 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 4=true := by decide +kernel

private theorem w0957_0005 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 5=true := by decide +kernel

private theorem w0957_0006 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 6=true := by decide +kernel

private theorem w0957_0007 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 7=true := by decide +kernel

private theorem w0957_0008 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 8=true := by decide +kernel

private theorem w0957_0009 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 9=true := by decide +kernel

private theorem w0957_0010 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 10=true := by decide +kernel

private theorem w0957_0011 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 11=true := by decide +kernel

private theorem w0957_0012 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 12=true := by decide +kernel

private theorem w0957_0013 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 13=true := by decide +kernel

private theorem w0957_0014 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 14=true := by decide +kernel

private theorem w0957_0015 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 15=true := by decide +kernel

private theorem w0957_0016 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 16=true := by decide +kernel

private theorem w0957_0017 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 17=true := by decide +kernel

private theorem w0957_0018 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 18=true := by decide +kernel

private theorem w0957_0019 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 19=true := by decide +kernel

theorem batch0957_0000 : Machine.batch 9 0 Numbers.base0957 PriceData.ledger0957 96 0 20=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0957_0000) w0957_0001) w0957_0002) w0957_0003) w0957_0004) w0957_0005) w0957_0006) w0957_0007) w0957_0008) w0957_0009) w0957_0010) w0957_0011) w0957_0012) w0957_0013) w0957_0014) w0957_0015) w0957_0016) w0957_0017) w0957_0018) w0957_0019)

end Levine.BookPair.IntegerChecks
