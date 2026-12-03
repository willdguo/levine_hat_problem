import Levine.BookPairNumbers.Part080
import Levine.BookPairPriceData.Part080

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8247_0000 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 0=true := by decide +kernel

private theorem w8247_0001 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 1=true := by decide +kernel

private theorem w8247_0002 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 2=true := by decide +kernel

private theorem w8247_0003 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 3=true := by decide +kernel

private theorem w8247_0004 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 4=true := by decide +kernel

private theorem w8247_0005 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 5=true := by decide +kernel

private theorem w8247_0006 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 6=true := by decide +kernel

private theorem w8247_0007 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 7=true := by decide +kernel

private theorem w8247_0008 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 8=true := by decide +kernel

private theorem w8247_0009 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 9=true := by decide +kernel

private theorem w8247_0010 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 10=true := by decide +kernel

theorem batch8247_0000 : Machine.batch 10 2 Numbers.base8247 PriceData.ledger8247 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8247_0000) w8247_0001) w8247_0002) w8247_0003) w8247_0004) w8247_0005) w8247_0006) w8247_0007) w8247_0008) w8247_0009) w8247_0010)

private theorem w8242_0000 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 0=true := by decide +kernel

private theorem w8242_0001 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 1=true := by decide +kernel

private theorem w8242_0002 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 2=true := by decide +kernel

private theorem w8242_0003 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 3=true := by decide +kernel

private theorem w8242_0004 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 4=true := by decide +kernel

private theorem w8242_0005 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 5=true := by decide +kernel

private theorem w8242_0006 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 6=true := by decide +kernel

private theorem w8242_0007 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 7=true := by decide +kernel

private theorem w8242_0008 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 8=true := by decide +kernel

private theorem w8242_0009 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 9=true := by decide +kernel

private theorem w8242_0010 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 10=true := by decide +kernel

private theorem w8242_0011 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 11=true := by decide +kernel

theorem batch8242_0000 : Machine.batch 8 2 Numbers.base8242 PriceData.ledger8242 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8242_0000) w8242_0001) w8242_0002) w8242_0003) w8242_0004) w8242_0005) w8242_0006) w8242_0007) w8242_0008) w8242_0009) w8242_0010) w8242_0011)

private theorem w8245_0000 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 0=true := by decide +kernel

private theorem w8245_0001 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 1=true := by decide +kernel

private theorem w8245_0002 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 2=true := by decide +kernel

private theorem w8245_0003 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 3=true := by decide +kernel

private theorem w8245_0004 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 4=true := by decide +kernel

private theorem w8245_0005 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 5=true := by decide +kernel

private theorem w8245_0006 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 6=true := by decide +kernel

private theorem w8245_0007 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 7=true := by decide +kernel

private theorem w8245_0008 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 8=true := by decide +kernel

private theorem w8245_0009 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 9=true := by decide +kernel

private theorem w8245_0010 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 10=true := by decide +kernel

private theorem w8245_0011 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 11=true := by decide +kernel

private theorem w8245_0012 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 12=true := by decide +kernel

theorem batch8245_0000 : Machine.batch 10 2 Numbers.base8245 PriceData.ledger8245 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8245_0000) w8245_0001) w8245_0002) w8245_0003) w8245_0004) w8245_0005) w8245_0006) w8245_0007) w8245_0008) w8245_0009) w8245_0010) w8245_0011) w8245_0012)

private theorem w8241_0000 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 0=true := by decide +kernel

private theorem w8241_0001 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 1=true := by decide +kernel

private theorem w8241_0002 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 2=true := by decide +kernel

private theorem w8241_0003 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 3=true := by decide +kernel

private theorem w8241_0004 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 4=true := by decide +kernel

private theorem w8241_0005 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 5=true := by decide +kernel

private theorem w8241_0006 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 6=true := by decide +kernel

private theorem w8241_0007 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 7=true := by decide +kernel

private theorem w8241_0008 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 8=true := by decide +kernel

private theorem w8241_0009 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 9=true := by decide +kernel

private theorem w8241_0010 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 10=true := by decide +kernel

private theorem w8241_0011 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 11=true := by decide +kernel

private theorem w8241_0012 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 12=true := by decide +kernel

private theorem w8241_0013 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 13=true := by decide +kernel

private theorem w8241_0014 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 14=true := by decide +kernel

private theorem w8241_0015 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 15=true := by decide +kernel

private theorem w8241_0016 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 16=true := by decide +kernel

private theorem w8241_0017 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 17=true := by decide +kernel

private theorem w8241_0018 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 18=true := by decide +kernel

private theorem w8241_0019 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 19=true := by decide +kernel

private theorem w8241_0020 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 20=true := by decide +kernel

private theorem w8241_0021 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 21=true := by decide +kernel

theorem batch8241_0000 : Machine.batch 9 2 Numbers.base8241 PriceData.ledger8241 96 0 22=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8241_0000) w8241_0001) w8241_0002) w8241_0003) w8241_0004) w8241_0005) w8241_0006) w8241_0007) w8241_0008) w8241_0009) w8241_0010) w8241_0011) w8241_0012) w8241_0013) w8241_0014) w8241_0015) w8241_0016) w8241_0017) w8241_0018) w8241_0019) w8241_0020) w8241_0021)

end Levine.BookPair.IntegerChecks
