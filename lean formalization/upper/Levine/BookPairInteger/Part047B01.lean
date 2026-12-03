import Levine.BookPairNumbers.Part047
import Levine.BookPairPriceData.Part047

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w1252_0000 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 0=true := by decide +kernel

private theorem w1252_0001 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 1=true := by decide +kernel

private theorem w1252_0002 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 2=true := by decide +kernel

private theorem w1252_0003 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 3=true := by decide +kernel

private theorem w1252_0004 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 4=true := by decide +kernel

private theorem w1252_0005 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 5=true := by decide +kernel

private theorem w1252_0006 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 6=true := by decide +kernel

private theorem w1252_0007 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 7=true := by decide +kernel

private theorem w1252_0008 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 8=true := by decide +kernel

private theorem w1252_0009 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 9=true := by decide +kernel

private theorem w1252_0010 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 10=true := by decide +kernel

theorem batch1252_0000 : Machine.batch 10 0 Numbers.base1252 PriceData.ledger1252 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1252_0000) w1252_0001) w1252_0002) w1252_0003) w1252_0004) w1252_0005) w1252_0006) w1252_0007) w1252_0008) w1252_0009) w1252_0010)

private theorem w1238_0000 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 0=true := by decide +kernel

private theorem w1238_0001 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 1=true := by decide +kernel

private theorem w1238_0002 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 2=true := by decide +kernel

private theorem w1238_0003 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 3=true := by decide +kernel

private theorem w1238_0004 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 4=true := by decide +kernel

private theorem w1238_0005 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 5=true := by decide +kernel

private theorem w1238_0006 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 6=true := by decide +kernel

private theorem w1238_0007 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 7=true := by decide +kernel

private theorem w1238_0008 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 8=true := by decide +kernel

private theorem w1238_0009 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 9=true := by decide +kernel

private theorem w1238_0010 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 10=true := by decide +kernel

theorem batch1238_0000 : Machine.batch 9 0 Numbers.base1238 PriceData.ledger1238 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1238_0000) w1238_0001) w1238_0002) w1238_0003) w1238_0004) w1238_0005) w1238_0006) w1238_0007) w1238_0008) w1238_0009) w1238_0010)

private theorem w1240_0000 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 0=true := by decide +kernel

private theorem w1240_0001 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 1=true := by decide +kernel

private theorem w1240_0002 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 2=true := by decide +kernel

private theorem w1240_0003 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 3=true := by decide +kernel

private theorem w1240_0004 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 4=true := by decide +kernel

private theorem w1240_0005 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 5=true := by decide +kernel

private theorem w1240_0006 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 6=true := by decide +kernel

private theorem w1240_0007 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 7=true := by decide +kernel

private theorem w1240_0008 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 8=true := by decide +kernel

private theorem w1240_0009 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 9=true := by decide +kernel

private theorem w1240_0010 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 10=true := by decide +kernel

theorem batch1240_0000 : Machine.batch 9 0 Numbers.base1240 PriceData.ledger1240 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1240_0000) w1240_0001) w1240_0002) w1240_0003) w1240_0004) w1240_0005) w1240_0006) w1240_0007) w1240_0008) w1240_0009) w1240_0010)

private theorem w1247_0000 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 0=true := by decide +kernel

private theorem w1247_0001 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 1=true := by decide +kernel

private theorem w1247_0002 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 2=true := by decide +kernel

private theorem w1247_0003 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 3=true := by decide +kernel

private theorem w1247_0004 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 4=true := by decide +kernel

private theorem w1247_0005 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 5=true := by decide +kernel

private theorem w1247_0006 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 6=true := by decide +kernel

private theorem w1247_0007 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 7=true := by decide +kernel

private theorem w1247_0008 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 8=true := by decide +kernel

private theorem w1247_0009 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 9=true := by decide +kernel

private theorem w1247_0010 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 10=true := by decide +kernel

private theorem w1247_0011 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 11=true := by decide +kernel

theorem batch1247_0000 : Machine.batch 9 0 Numbers.base1247 PriceData.ledger1247 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1247_0000) w1247_0001) w1247_0002) w1247_0003) w1247_0004) w1247_0005) w1247_0006) w1247_0007) w1247_0008) w1247_0009) w1247_0010) w1247_0011)

private theorem w1234_0000 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 0=true := by decide +kernel

private theorem w1234_0001 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 1=true := by decide +kernel

private theorem w1234_0002 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 2=true := by decide +kernel

private theorem w1234_0003 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 3=true := by decide +kernel

private theorem w1234_0004 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 4=true := by decide +kernel

private theorem w1234_0005 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 5=true := by decide +kernel

private theorem w1234_0006 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 6=true := by decide +kernel

private theorem w1234_0007 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 7=true := by decide +kernel

private theorem w1234_0008 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 8=true := by decide +kernel

private theorem w1234_0009 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 9=true := by decide +kernel

private theorem w1234_0010 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 10=true := by decide +kernel

private theorem w1234_0011 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 11=true := by decide +kernel

private theorem w1234_0012 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 12=true := by decide +kernel

theorem batch1234_0000 : Machine.batch 10 0 Numbers.base1234 PriceData.ledger1234 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1234_0000) w1234_0001) w1234_0002) w1234_0003) w1234_0004) w1234_0005) w1234_0006) w1234_0007) w1234_0008) w1234_0009) w1234_0010) w1234_0011) w1234_0012)

private theorem w1246_0000 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 0=true := by decide +kernel

private theorem w1246_0001 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 1=true := by decide +kernel

private theorem w1246_0002 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 2=true := by decide +kernel

private theorem w1246_0003 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 3=true := by decide +kernel

private theorem w1246_0004 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 4=true := by decide +kernel

private theorem w1246_0005 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 5=true := by decide +kernel

private theorem w1246_0006 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 6=true := by decide +kernel

private theorem w1246_0007 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 7=true := by decide +kernel

private theorem w1246_0008 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 8=true := by decide +kernel

private theorem w1246_0009 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 9=true := by decide +kernel

private theorem w1246_0010 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 10=true := by decide +kernel

private theorem w1246_0011 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 11=true := by decide +kernel

private theorem w1246_0012 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 12=true := by decide +kernel

theorem batch1246_0000 : Machine.batch 9 0 Numbers.base1246 PriceData.ledger1246 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1246_0000) w1246_0001) w1246_0002) w1246_0003) w1246_0004) w1246_0005) w1246_0006) w1246_0007) w1246_0008) w1246_0009) w1246_0010) w1246_0011) w1246_0012)

end Levine.BookPair.IntegerChecks
