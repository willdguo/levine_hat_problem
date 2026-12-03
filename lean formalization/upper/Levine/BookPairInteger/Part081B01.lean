import Levine.BookPairNumbers.Part081
import Levine.BookPairPriceData.Part081

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8250_0000 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 0=true := by decide +kernel

private theorem w8250_0001 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 1=true := by decide +kernel

private theorem w8250_0002 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 2=true := by decide +kernel

private theorem w8250_0003 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 3=true := by decide +kernel

private theorem w8250_0004 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 4=true := by decide +kernel

private theorem w8250_0005 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 5=true := by decide +kernel

private theorem w8250_0006 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 6=true := by decide +kernel

private theorem w8250_0007 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 7=true := by decide +kernel

private theorem w8250_0008 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 8=true := by decide +kernel

private theorem w8250_0009 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 9=true := by decide +kernel

private theorem w8250_0010 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 10=true := by decide +kernel

theorem batch8250_0000 : Machine.batch 10 2 Numbers.base8250 PriceData.ledger8250 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8250_0000) w8250_0001) w8250_0002) w8250_0003) w8250_0004) w8250_0005) w8250_0006) w8250_0007) w8250_0008) w8250_0009) w8250_0010)

private theorem w8255_0000 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 0=true := by decide +kernel

private theorem w8255_0001 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 1=true := by decide +kernel

private theorem w8255_0002 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 2=true := by decide +kernel

private theorem w8255_0003 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 3=true := by decide +kernel

private theorem w8255_0004 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 4=true := by decide +kernel

private theorem w8255_0005 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 5=true := by decide +kernel

private theorem w8255_0006 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 6=true := by decide +kernel

private theorem w8255_0007 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 7=true := by decide +kernel

private theorem w8255_0008 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 8=true := by decide +kernel

private theorem w8255_0009 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 9=true := by decide +kernel

private theorem w8255_0010 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 10=true := by decide +kernel

theorem batch8255_0000 : Machine.batch 10 2 Numbers.base8255 PriceData.ledger8255 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8255_0000) w8255_0001) w8255_0002) w8255_0003) w8255_0004) w8255_0005) w8255_0006) w8255_0007) w8255_0008) w8255_0009) w8255_0010)

private theorem w8258_0000 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 0=true := by decide +kernel

private theorem w8258_0001 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 1=true := by decide +kernel

private theorem w8258_0002 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 2=true := by decide +kernel

private theorem w8258_0003 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 3=true := by decide +kernel

private theorem w8258_0004 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 4=true := by decide +kernel

private theorem w8258_0005 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 5=true := by decide +kernel

private theorem w8258_0006 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 6=true := by decide +kernel

private theorem w8258_0007 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 7=true := by decide +kernel

private theorem w8258_0008 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 8=true := by decide +kernel

private theorem w8258_0009 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 9=true := by decide +kernel

private theorem w8258_0010 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 10=true := by decide +kernel

private theorem w8258_0011 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 11=true := by decide +kernel

theorem batch8258_0000 : Machine.batch 10 2 Numbers.base8258 PriceData.ledger8258 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8258_0000) w8258_0001) w8258_0002) w8258_0003) w8258_0004) w8258_0005) w8258_0006) w8258_0007) w8258_0008) w8258_0009) w8258_0010) w8258_0011)

private theorem w8254_0000 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 0=true := by decide +kernel

private theorem w8254_0001 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 1=true := by decide +kernel

private theorem w8254_0002 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 2=true := by decide +kernel

private theorem w8254_0003 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 3=true := by decide +kernel

private theorem w8254_0004 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 4=true := by decide +kernel

private theorem w8254_0005 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 5=true := by decide +kernel

private theorem w8254_0006 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 6=true := by decide +kernel

private theorem w8254_0007 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 7=true := by decide +kernel

private theorem w8254_0008 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 8=true := by decide +kernel

private theorem w8254_0009 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 9=true := by decide +kernel

private theorem w8254_0010 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 10=true := by decide +kernel

private theorem w8254_0011 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 11=true := by decide +kernel

theorem batch8254_0000 : Machine.batch 10 2 Numbers.base8254 PriceData.ledger8254 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8254_0000) w8254_0001) w8254_0002) w8254_0003) w8254_0004) w8254_0005) w8254_0006) w8254_0007) w8254_0008) w8254_0009) w8254_0010) w8254_0011)

private theorem w8259_0000 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 0=true := by decide +kernel

private theorem w8259_0001 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 1=true := by decide +kernel

private theorem w8259_0002 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 2=true := by decide +kernel

private theorem w8259_0003 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 3=true := by decide +kernel

private theorem w8259_0004 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 4=true := by decide +kernel

private theorem w8259_0005 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 5=true := by decide +kernel

private theorem w8259_0006 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 6=true := by decide +kernel

private theorem w8259_0007 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 7=true := by decide +kernel

private theorem w8259_0008 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 8=true := by decide +kernel

private theorem w8259_0009 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 9=true := by decide +kernel

private theorem w8259_0010 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 10=true := by decide +kernel

private theorem w8259_0011 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 11=true := by decide +kernel

private theorem w8259_0012 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 12=true := by decide +kernel

theorem batch8259_0000 : Machine.batch 10 2 Numbers.base8259 PriceData.ledger8259 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8259_0000) w8259_0001) w8259_0002) w8259_0003) w8259_0004) w8259_0005) w8259_0006) w8259_0007) w8259_0008) w8259_0009) w8259_0010) w8259_0011) w8259_0012)

end Levine.BookPair.IntegerChecks
