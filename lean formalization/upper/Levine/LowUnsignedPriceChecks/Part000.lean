import Levine.LowUnsignedPriceMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem priceAtFrom0 : Covers priceAt 0 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom4 : Covers priceAt 4 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom8 : Covers priceAt 8 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom12 : Covers priceAt 12 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom16 : Covers priceAt 16 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom20 : Covers priceAt 20 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom24 : Covers priceAt 24 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom28 : Covers priceAt 28 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom32 : Covers priceAt 32 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom36 : Covers priceAt 36 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom40 : Covers priceAt 40 4 :=
  covers_checked (by decide +kernel)

private theorem priceAtFrom44 : Covers priceAt 44 1 :=
  covers_checked (by decide +kernel)

theorem priceAtPart000 : Covers priceAt 0 45 :=
  (covers_join (covers_join (covers_join priceAtFrom0 (covers_join priceAtFrom4 priceAtFrom8)) (covers_join priceAtFrom12 (covers_join priceAtFrom16 priceAtFrom20))) (covers_join (covers_join priceAtFrom24 (covers_join priceAtFrom28 priceAtFrom32)) (covers_join priceAtFrom36 (covers_join priceAtFrom40 priceAtFrom44))))

end Levine.LowUnsigned
