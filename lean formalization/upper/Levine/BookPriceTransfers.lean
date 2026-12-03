import Levine.BookPriceTransfer
import Levine.BookPairProgress.AdditionalCertificates

/-! Each map permutes the input hats and sends every state of the first
diagram to a state with equal integer scores and arrow signs in the second. -/
namespace Levine.BookPair.Transferred
open SevenProduct
set_option maxHeartbeats 10000000
set_option maxRecDepth 65536
set_option Elab.async false

private def names8281 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,3,4,5,6,7,8]
  invFun := ![0,1,2,3,4,5,6,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def hats8281 : Fin (catalogue 8281).count ≃ Fin (catalogue 8304).count := names8281

private def slots8281 : Square ≃ Square where
  toFun := ![0,1,2,3,4,5,6,7]
  invFun := ![0,1,2,3,4,5,6,7]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def states8281 : State → State := ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,19,18,17,16,23,22,21,20,27,26,25,24,31,30,29,28]

theorem priced8281 : (catalogue 8281).Priced :=
  priced_of_relabelling hats8281 slots8281 states8281 (by decide +kernel) (by decide +kernel)
    (Verified.additional_prices.atIndex 8304 (by decide +kernel))

private def names8283 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,3,8,7,4,5,2]
  invFun := ![0,1,8,3,6,7,2,5,4]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def hats8283 : Fin (catalogue 8283).count ≃ Fin (catalogue 8311).count := names8283

private def slots8283 : Square ≃ Square where
  toFun := ![0,5,2,7,6,3,4,1]
  invFun := ![0,7,2,5,6,1,4,3]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def states8283 : State → State := ![0,1,2,3,13,12,15,14,9,8,11,10,4,5,6,7,19,18,17,16,30,31,28,29,26,27,24,25,23,22,21,20]

theorem priced8283 : (catalogue 8283).Priced :=
  priced_of_relabelling hats8283 slots8283 states8283 (by decide +kernel) (by decide +kernel)
    (Verified.additional_prices.atIndex 8311 (by decide +kernel))

private def names8284 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,5,2,7,4,3,8]
  invFun := ![0,1,4,7,6,3,2,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def hats8284 : Fin (catalogue 8284).count ≃ Fin (catalogue 8293).count := names8284

private def slots8284 : Square ≃ Square where
  toFun := ![0,3,4,7,6,5,2,1]
  invFun := ![0,7,6,1,2,5,4,3]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def states8284 : State → State := ![0,1,2,3,13,12,15,14,6,7,4,5,11,10,9,8,19,18,17,16,30,31,28,29,21,20,23,22,24,25,26,27]

theorem priced8284 : (catalogue 8284).Priced :=
  priced_of_relabelling hats8284 slots8284 states8284 (by decide +kernel) (by decide +kernel)
    (Verified.additional_prices.atIndex 8293 (by decide +kernel))

private def names8285 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,5,6,3,4,7,8]
  invFun := ![0,1,2,5,6,3,4,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def hats8285 : Fin (catalogue 8285).count ≃ Fin (catalogue 8306).count := names8285

private def slots8285 : Square ≃ Square where
  toFun := ![0,7,4,3,2,5,6,1]
  invFun := ![0,7,4,3,2,5,6,1]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def states8285 : State → State := ![0,1,2,3,10,11,8,9,6,7,4,5,12,13,14,15,19,18,17,16,25,24,27,26,21,20,23,22,31,30,29,28]

theorem priced8285 : (catalogue 8285).Priced :=
  priced_of_relabelling hats8285 slots8285 states8285 (by decide +kernel) (by decide +kernel)
    (Verified.additional_prices.atIndex 8306 (by decide +kernel))

end Levine.BookPair.Transferred
