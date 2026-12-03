import Levine.BookPairNumbers.Part029
import Levine.BookPairPriceData.Part029

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0215_0000 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 0=true := by decide +kernel

private theorem w0215_0001 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 1=true := by decide +kernel

private theorem w0215_0002 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 2=true := by decide +kernel

private theorem w0215_0003 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 3=true := by decide +kernel

private theorem w0215_0004 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 4=true := by decide +kernel

private theorem w0215_0005 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 5=true := by decide +kernel

private theorem w0215_0006 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 6=true := by decide +kernel

private theorem w0215_0007 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 7=true := by decide +kernel

private theorem w0215_0008 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 8=true := by decide +kernel

private theorem w0215_0009 : Machine.window 10 0 Numbers.base0215 PriceData.ledger0215 96 9=true := by decide +kernel

theorem batch0215_0000 : Machine.batch 10 0 Numbers.base0215 PriceData.ledger0215 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0215_0000) w0215_0001) w0215_0002) w0215_0003) w0215_0004) w0215_0005) w0215_0006) w0215_0007) w0215_0008) w0215_0009)

private theorem w0216_0000 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 0=true := by decide +kernel

private theorem w0216_0001 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 1=true := by decide +kernel

private theorem w0216_0002 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 2=true := by decide +kernel

private theorem w0216_0003 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 3=true := by decide +kernel

private theorem w0216_0004 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 4=true := by decide +kernel

private theorem w0216_0005 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 5=true := by decide +kernel

private theorem w0216_0006 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 6=true := by decide +kernel

private theorem w0216_0007 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 7=true := by decide +kernel

private theorem w0216_0008 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 8=true := by decide +kernel

private theorem w0216_0009 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 9=true := by decide +kernel

private theorem w0216_0010 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 10=true := by decide +kernel

private theorem w0216_0011 : Machine.window 11 0 Numbers.base0216 PriceData.ledger0216 96 11=true := by decide +kernel

theorem batch0216_0000 : Machine.batch 11 0 Numbers.base0216 PriceData.ledger0216 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0216_0000) w0216_0001) w0216_0002) w0216_0003) w0216_0004) w0216_0005) w0216_0006) w0216_0007) w0216_0008) w0216_0009) w0216_0010) w0216_0011)

private theorem w0213_0000 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 0=true := by decide +kernel

private theorem w0213_0001 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 1=true := by decide +kernel

private theorem w0213_0002 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 2=true := by decide +kernel

private theorem w0213_0003 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 3=true := by decide +kernel

private theorem w0213_0004 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 4=true := by decide +kernel

private theorem w0213_0005 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 5=true := by decide +kernel

private theorem w0213_0006 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 6=true := by decide +kernel

private theorem w0213_0007 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 7=true := by decide +kernel

private theorem w0213_0008 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 8=true := by decide +kernel

private theorem w0213_0009 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 9=true := by decide +kernel

private theorem w0213_0010 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 10=true := by decide +kernel

private theorem w0213_0011 : Machine.window 11 0 Numbers.base0213 PriceData.ledger0213 96 11=true := by decide +kernel

theorem batch0213_0000 : Machine.batch 11 0 Numbers.base0213 PriceData.ledger0213 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0213_0000) w0213_0001) w0213_0002) w0213_0003) w0213_0004) w0213_0005) w0213_0006) w0213_0007) w0213_0008) w0213_0009) w0213_0010) w0213_0011)

private theorem w0217_0000 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 0=true := by decide +kernel

private theorem w0217_0001 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 1=true := by decide +kernel

private theorem w0217_0002 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 2=true := by decide +kernel

private theorem w0217_0003 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 3=true := by decide +kernel

private theorem w0217_0004 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 4=true := by decide +kernel

private theorem w0217_0005 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 5=true := by decide +kernel

private theorem w0217_0006 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 6=true := by decide +kernel

private theorem w0217_0007 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 7=true := by decide +kernel

private theorem w0217_0008 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 8=true := by decide +kernel

private theorem w0217_0009 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 9=true := by decide +kernel

private theorem w0217_0010 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 10=true := by decide +kernel

private theorem w0217_0011 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 11=true := by decide +kernel

private theorem w0217_0012 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 12=true := by decide +kernel

private theorem w0217_0013 : Machine.window 12 0 Numbers.base0217 PriceData.ledger0217 96 13=true := by decide +kernel

theorem batch0217_0000 : Machine.batch 12 0 Numbers.base0217 PriceData.ledger0217 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0217_0000) w0217_0001) w0217_0002) w0217_0003) w0217_0004) w0217_0005) w0217_0006) w0217_0007) w0217_0008) w0217_0009) w0217_0010) w0217_0011) w0217_0012) w0217_0013)

private theorem w0214_0000 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 0=true := by decide +kernel

private theorem w0214_0001 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 1=true := by decide +kernel

private theorem w0214_0002 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 2=true := by decide +kernel

private theorem w0214_0003 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 3=true := by decide +kernel

private theorem w0214_0004 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 4=true := by decide +kernel

private theorem w0214_0005 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 5=true := by decide +kernel

private theorem w0214_0006 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 6=true := by decide +kernel

private theorem w0214_0007 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 7=true := by decide +kernel

private theorem w0214_0008 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 8=true := by decide +kernel

private theorem w0214_0009 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 9=true := by decide +kernel

private theorem w0214_0010 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 10=true := by decide +kernel

private theorem w0214_0011 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 11=true := by decide +kernel

private theorem w0214_0012 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 12=true := by decide +kernel

private theorem w0214_0013 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 13=true := by decide +kernel

private theorem w0214_0014 : Machine.window 10 0 Numbers.base0214 PriceData.ledger0214 96 14=true := by decide +kernel

theorem batch0214_0000 : Machine.batch 10 0 Numbers.base0214 PriceData.ledger0214 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0214_0000) w0214_0001) w0214_0002) w0214_0003) w0214_0004) w0214_0005) w0214_0006) w0214_0007) w0214_0008) w0214_0009) w0214_0010) w0214_0011) w0214_0012) w0214_0013) w0214_0014)

end Levine.BookPair.IntegerChecks
