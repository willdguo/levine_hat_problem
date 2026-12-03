import Levine.BookPairNumbers.Part071
import Levine.BookPairPriceData.Part071

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8223_0000 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 0=true := by decide +kernel

private theorem w8223_0001 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 1=true := by decide +kernel

private theorem w8223_0002 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 2=true := by decide +kernel

private theorem w8223_0003 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 3=true := by decide +kernel

private theorem w8223_0004 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 4=true := by decide +kernel

private theorem w8223_0005 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 5=true := by decide +kernel

private theorem w8223_0006 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 6=true := by decide +kernel

private theorem w8223_0007 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 7=true := by decide +kernel

theorem batch8223_0000 : Machine.batch 9 1 Numbers.base8223 PriceData.ledger8223 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8223_0000) w8223_0001) w8223_0002) w8223_0003) w8223_0004) w8223_0005) w8223_0006) w8223_0007)

private theorem w8196_0000 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 0=true := by decide +kernel

private theorem w8196_0001 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 1=true := by decide +kernel

private theorem w8196_0002 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 2=true := by decide +kernel

private theorem w8196_0003 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 3=true := by decide +kernel

private theorem w8196_0004 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 4=true := by decide +kernel

private theorem w8196_0005 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 5=true := by decide +kernel

private theorem w8196_0006 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 6=true := by decide +kernel

private theorem w8196_0007 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 7=true := by decide +kernel

theorem batch8196_0000 : Machine.batch 9 1 Numbers.base8196 PriceData.ledger8196 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8196_0000) w8196_0001) w8196_0002) w8196_0003) w8196_0004) w8196_0005) w8196_0006) w8196_0007)

private theorem w8197_0000 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 0=true := by decide +kernel

private theorem w8197_0001 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 1=true := by decide +kernel

private theorem w8197_0002 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 2=true := by decide +kernel

private theorem w8197_0003 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 3=true := by decide +kernel

private theorem w8197_0004 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 4=true := by decide +kernel

private theorem w8197_0005 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 5=true := by decide +kernel

private theorem w8197_0006 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 6=true := by decide +kernel

private theorem w8197_0007 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 7=true := by decide +kernel

theorem batch8197_0000 : Machine.batch 9 1 Numbers.base8197 PriceData.ledger8197 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8197_0000) w8197_0001) w8197_0002) w8197_0003) w8197_0004) w8197_0005) w8197_0006) w8197_0007)

private theorem w8199_0000 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 0=true := by decide +kernel

private theorem w8199_0001 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 1=true := by decide +kernel

private theorem w8199_0002 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 2=true := by decide +kernel

private theorem w8199_0003 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 3=true := by decide +kernel

private theorem w8199_0004 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 4=true := by decide +kernel

private theorem w8199_0005 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 5=true := by decide +kernel

private theorem w8199_0006 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 6=true := by decide +kernel

private theorem w8199_0007 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 7=true := by decide +kernel

theorem batch8199_0000 : Machine.batch 9 1 Numbers.base8199 PriceData.ledger8199 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8199_0000) w8199_0001) w8199_0002) w8199_0003) w8199_0004) w8199_0005) w8199_0006) w8199_0007)

private theorem w8193_0000 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 0=true := by decide +kernel

private theorem w8193_0001 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 1=true := by decide +kernel

private theorem w8193_0002 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 2=true := by decide +kernel

private theorem w8193_0003 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 3=true := by decide +kernel

private theorem w8193_0004 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 4=true := by decide +kernel

private theorem w8193_0005 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 5=true := by decide +kernel

private theorem w8193_0006 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 6=true := by decide +kernel

private theorem w8193_0007 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 7=true := by decide +kernel

theorem batch8193_0000 : Machine.batch 9 1 Numbers.base8193 PriceData.ledger8193 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8193_0000) w8193_0001) w8193_0002) w8193_0003) w8193_0004) w8193_0005) w8193_0006) w8193_0007)

private theorem w8204_0000 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 0=true := by decide +kernel

private theorem w8204_0001 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 1=true := by decide +kernel

private theorem w8204_0002 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 2=true := by decide +kernel

private theorem w8204_0003 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 3=true := by decide +kernel

private theorem w8204_0004 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 4=true := by decide +kernel

private theorem w8204_0005 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 5=true := by decide +kernel

private theorem w8204_0006 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 6=true := by decide +kernel

private theorem w8204_0007 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 7=true := by decide +kernel

theorem batch8204_0000 : Machine.batch 9 1 Numbers.base8204 PriceData.ledger8204 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8204_0000) w8204_0001) w8204_0002) w8204_0003) w8204_0004) w8204_0005) w8204_0006) w8204_0007)

private theorem w8195_0000 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 0=true := by decide +kernel

private theorem w8195_0001 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 1=true := by decide +kernel

private theorem w8195_0002 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 2=true := by decide +kernel

private theorem w8195_0003 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 3=true := by decide +kernel

private theorem w8195_0004 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 4=true := by decide +kernel

private theorem w8195_0005 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 5=true := by decide +kernel

private theorem w8195_0006 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 6=true := by decide +kernel

private theorem w8195_0007 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 7=true := by decide +kernel

private theorem w8195_0008 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 8=true := by decide +kernel

theorem batch8195_0000 : Machine.batch 9 1 Numbers.base8195 PriceData.ledger8195 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8195_0000) w8195_0001) w8195_0002) w8195_0003) w8195_0004) w8195_0005) w8195_0006) w8195_0007) w8195_0008)

private theorem w8205_0000 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 0=true := by decide +kernel

private theorem w8205_0001 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 1=true := by decide +kernel

private theorem w8205_0002 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 2=true := by decide +kernel

private theorem w8205_0003 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 3=true := by decide +kernel

private theorem w8205_0004 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 4=true := by decide +kernel

private theorem w8205_0005 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 5=true := by decide +kernel

private theorem w8205_0006 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 6=true := by decide +kernel

private theorem w8205_0007 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 7=true := by decide +kernel

private theorem w8205_0008 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 8=true := by decide +kernel

theorem batch8205_0000 : Machine.batch 9 1 Numbers.base8205 PriceData.ledger8205 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8205_0000) w8205_0001) w8205_0002) w8205_0003) w8205_0004) w8205_0005) w8205_0006) w8205_0007) w8205_0008)

private theorem w8203_0000 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 0=true := by decide +kernel

private theorem w8203_0001 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 1=true := by decide +kernel

private theorem w8203_0002 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 2=true := by decide +kernel

private theorem w8203_0003 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 3=true := by decide +kernel

private theorem w8203_0004 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 4=true := by decide +kernel

private theorem w8203_0005 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 5=true := by decide +kernel

private theorem w8203_0006 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 6=true := by decide +kernel

private theorem w8203_0007 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 7=true := by decide +kernel

private theorem w8203_0008 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 8=true := by decide +kernel

theorem batch8203_0000 : Machine.batch 9 1 Numbers.base8203 PriceData.ledger8203 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8203_0000) w8203_0001) w8203_0002) w8203_0003) w8203_0004) w8203_0005) w8203_0006) w8203_0007) w8203_0008)

end Levine.BookPair.IntegerChecks
