import Levine.BookPairNumbers.Part082
import Levine.BookPairPriceData.Part082

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8287_0000 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 0=true := by decide +kernel

private theorem w8287_0001 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 1=true := by decide +kernel

private theorem w8287_0002 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 2=true := by decide +kernel

private theorem w8287_0003 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 3=true := by decide +kernel

private theorem w8287_0004 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 4=true := by decide +kernel

private theorem w8287_0005 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 5=true := by decide +kernel

private theorem w8287_0006 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 6=true := by decide +kernel

private theorem w8287_0007 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 7=true := by decide +kernel

theorem batch8287_0000 : Machine.batch 9 2 Numbers.base8287 PriceData.ledger8287 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8287_0000) w8287_0001) w8287_0002) w8287_0003) w8287_0004) w8287_0005) w8287_0006) w8287_0007)

private theorem w8283_0000 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 0=true := by decide +kernel

private theorem w8283_0001 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 1=true := by decide +kernel

private theorem w8283_0002 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 2=true := by decide +kernel

private theorem w8283_0003 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 3=true := by decide +kernel

private theorem w8283_0004 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 4=true := by decide +kernel

private theorem w8283_0005 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 5=true := by decide +kernel

private theorem w8283_0006 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 6=true := by decide +kernel

private theorem w8283_0007 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 7=true := by decide +kernel

theorem batch8283_0000 : Machine.batch 9 2 Numbers.base8283 PriceData.ledger8283 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8283_0000) w8283_0001) w8283_0002) w8283_0003) w8283_0004) w8283_0005) w8283_0006) w8283_0007)

private theorem w8285_0000 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 0=true := by decide +kernel

private theorem w8285_0001 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 1=true := by decide +kernel

private theorem w8285_0002 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 2=true := by decide +kernel

private theorem w8285_0003 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 3=true := by decide +kernel

private theorem w8285_0004 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 4=true := by decide +kernel

private theorem w8285_0005 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 5=true := by decide +kernel

private theorem w8285_0006 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 6=true := by decide +kernel

private theorem w8285_0007 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 7=true := by decide +kernel

theorem batch8285_0000 : Machine.batch 9 2 Numbers.base8285 PriceData.ledger8285 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8285_0000) w8285_0001) w8285_0002) w8285_0003) w8285_0004) w8285_0005) w8285_0006) w8285_0007)

private theorem w8281_0000 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 0=true := by decide +kernel

private theorem w8281_0001 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 1=true := by decide +kernel

private theorem w8281_0002 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 2=true := by decide +kernel

private theorem w8281_0003 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 3=true := by decide +kernel

private theorem w8281_0004 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 4=true := by decide +kernel

private theorem w8281_0005 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 5=true := by decide +kernel

private theorem w8281_0006 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 6=true := by decide +kernel

private theorem w8281_0007 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 7=true := by decide +kernel

private theorem w8281_0008 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 8=true := by decide +kernel

theorem batch8281_0000 : Machine.batch 9 2 Numbers.base8281 PriceData.ledger8281 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8281_0000) w8281_0001) w8281_0002) w8281_0003) w8281_0004) w8281_0005) w8281_0006) w8281_0007) w8281_0008)

private theorem w8284_0000 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 0=true := by decide +kernel

private theorem w8284_0001 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 1=true := by decide +kernel

private theorem w8284_0002 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 2=true := by decide +kernel

private theorem w8284_0003 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 3=true := by decide +kernel

private theorem w8284_0004 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 4=true := by decide +kernel

private theorem w8284_0005 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 5=true := by decide +kernel

private theorem w8284_0006 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 6=true := by decide +kernel

private theorem w8284_0007 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 7=true := by decide +kernel

private theorem w8284_0008 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 8=true := by decide +kernel

theorem batch8284_0000 : Machine.batch 9 2 Numbers.base8284 PriceData.ledger8284 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8284_0000) w8284_0001) w8284_0002) w8284_0003) w8284_0004) w8284_0005) w8284_0006) w8284_0007) w8284_0008)

private theorem w8277_0000 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 0=true := by decide +kernel

private theorem w8277_0001 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 1=true := by decide +kernel

private theorem w8277_0002 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 2=true := by decide +kernel

private theorem w8277_0003 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 3=true := by decide +kernel

private theorem w8277_0004 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 4=true := by decide +kernel

private theorem w8277_0005 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 5=true := by decide +kernel

private theorem w8277_0006 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 6=true := by decide +kernel

private theorem w8277_0007 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 7=true := by decide +kernel

private theorem w8277_0008 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 8=true := by decide +kernel

private theorem w8277_0009 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 9=true := by decide +kernel

theorem batch8277_0000 : Machine.batch 10 2 Numbers.base8277 PriceData.ledger8277 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8277_0000) w8277_0001) w8277_0002) w8277_0003) w8277_0004) w8277_0005) w8277_0006) w8277_0007) w8277_0008) w8277_0009)

private theorem w8272_0000 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 0=true := by decide +kernel

private theorem w8272_0001 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 1=true := by decide +kernel

private theorem w8272_0002 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 2=true := by decide +kernel

private theorem w8272_0003 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 3=true := by decide +kernel

private theorem w8272_0004 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 4=true := by decide +kernel

private theorem w8272_0005 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 5=true := by decide +kernel

private theorem w8272_0006 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 6=true := by decide +kernel

private theorem w8272_0007 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 7=true := by decide +kernel

private theorem w8272_0008 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 8=true := by decide +kernel

private theorem w8272_0009 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 9=true := by decide +kernel

private theorem w8272_0010 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 10=true := by decide +kernel

theorem batch8272_0000 : Machine.batch 10 2 Numbers.base8272 PriceData.ledger8272 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8272_0000) w8272_0001) w8272_0002) w8272_0003) w8272_0004) w8272_0005) w8272_0006) w8272_0007) w8272_0008) w8272_0009) w8272_0010)

private theorem w8265_0000 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 0=true := by decide +kernel

private theorem w8265_0001 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 1=true := by decide +kernel

private theorem w8265_0002 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 2=true := by decide +kernel

private theorem w8265_0003 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 3=true := by decide +kernel

private theorem w8265_0004 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 4=true := by decide +kernel

private theorem w8265_0005 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 5=true := by decide +kernel

private theorem w8265_0006 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 6=true := by decide +kernel

private theorem w8265_0007 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 7=true := by decide +kernel

private theorem w8265_0008 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 8=true := by decide +kernel

private theorem w8265_0009 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 9=true := by decide +kernel

private theorem w8265_0010 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 10=true := by decide +kernel

theorem batch8265_0000 : Machine.batch 10 2 Numbers.base8265 PriceData.ledger8265 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8265_0000) w8265_0001) w8265_0002) w8265_0003) w8265_0004) w8265_0005) w8265_0006) w8265_0007) w8265_0008) w8265_0009) w8265_0010)

end Levine.BookPair.IntegerChecks
