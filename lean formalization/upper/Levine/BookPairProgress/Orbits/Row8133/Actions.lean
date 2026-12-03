import Levine.BookPairCatalogue
import Levine.BookPairProgress.Orbits.Row8133.References
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit8133
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def values : State → Fin 10 → Int := ![![336,-90,-90,-90,-90,-90,-90,-90,336,-42],![-66,90,-90,90,-90,90,-90,90,-66,42],![336,0,0,0,0,0,0,-42,-336,42],![-66,0,0,0,0,0,0,42,66,-42],![-66,0,0,0,0,0,0,42,66,-42],![-24,0,0,0,0,0,0,-42,24,42],![-66,-90,90,90,-90,-90,90,90,-66,42],![-24,90,90,-90,-90,90,90,-90,-24,-42],![-66,-90,-90,-90,90,90,90,90,-66,42],![-24,90,-90,90,90,-90,90,-90,-24,-42],![-66,0,0,0,0,0,0,42,66,-42],![-24,0,0,0,0,0,0,-42,24,42],![-24,0,0,0,0,0,0,-42,24,42],![-66,0,0,0,0,0,0,42,66,-42],![-24,-90,90,90,90,90,-90,-90,-24,-42],![-66,90,90,-90,90,-90,-90,90,-66,42],![336,-48,-48,-48,-48,-48,-48,-90,0,42],![-66,48,-48,48,-48,48,-48,90,18,-42],![336,-42,-42,-42,-42,-42,-42,-42,0,-42],![-66,42,-42,42,-42,42,-42,42,-18,42],![-66,-42,42,42,-42,-42,42,42,-18,42],![-24,42,42,-42,-42,42,42,-42,24,-42],![-66,-48,48,48,-48,-48,48,90,18,-42],![-24,48,48,-48,-48,48,48,-90,-24,42],![-66,-48,-48,-48,48,48,48,90,18,-42],![-24,48,-48,48,48,-48,48,-90,-24,42],![-66,-42,-42,-42,42,42,42,42,-18,42],![-24,42,-42,42,42,-42,42,-42,24,-42],![-24,-42,42,42,42,42,-42,-42,24,-42],![-66,42,42,-42,42,-42,-42,42,-18,42],![-24,-48,48,48,48,48,-48,-90,-24,42],![-66,48,48,-48,48,-48,-48,90,18,-42]]
private theorem readValues (i : State) (v : Fin (catalogue 8133).count) : (catalogue 8133).coefficient i v=values i v :=
  (by decide +kernel : ∀ (s : State) (t : Fin (catalogue 8133).count),(catalogue 8133).coefficient s t=values s t) i v

private def old0 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,3,4,5,6,7,8,9]
  invFun := ![0,1,2,3,4,5,6,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state0 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca307b9ac5a928398a418820 i.val)
private def core0 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)
  old := old0
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state0
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state0 x) (old0 y)) i v).trans
      (readValues (state0 i) (old0 v)).symm)
  phase := by decide +kernel

private def old1 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,3,2,5,4,6,7,8,9]
  invFun := ![0,1,3,2,5,4,6,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state1 (i : State) : State := Fin.ofNat 32 (entry 5 0x8fa7caeaf8cdb74ecbf00b86c2a8e849964689e0 i.val)
private def core1 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9876452310 0xfedcba9876452310 (by decide +kernel) (by decide +kernel)
  old := old1
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfa54c8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state1
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state1 x) (old1 y)) i v).trans
      (readValues (state1 i) (old1 v)).symm)
  phase := by decide +kernel

private def old2 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,4,5,2,3,6,7,8,9]
  invFun := ![0,1,4,5,2,3,6,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state2 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcad2f6ce37a9ca307b9ac290e64a16a18820 i.val)
private def core2 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9876325410 0xfedcba9876325410 (by decide +kernel) (by decide +kernel)
  old := old2
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf9ab08 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state2
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state2 x) (old2 y)) i v).trans
      (readValues (state2 i) (old2 v)).symm)
  phase := by decide +kernel

private def old3 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,5,4,3,2,6,7,8,9]
  invFun := ![0,1,5,4,3,2,6,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state3 (i : State) : State := Fin.ofNat 32 (entry 5 0x8fa7cdd336be2baecbf00b86c591263a0aa689e0 i.val)
private def core3 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9876234510 0xfedcba9876234510 (by decide +kernel) (by decide +kernel)
  old := old3
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf93948 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state3
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state3 x) (old3 y)) i v).trans
      (readValues (state3 i) (old3 v)).symm)
  phase := by decide +kernel

private def old4 : Fin 10 ≃ Fin 10 where
  toFun := ![0,2,1,3,4,6,5,7,8,9]
  invFun := ![0,2,1,3,4,6,5,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state4 (i : State) : State := Fin.ofNat 32 (entry 5 0xfe7bbe6bd8bc6b3a4ad07a5ab629c8384a3208c0 i.val)
private def core4 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9875643120 0xfedcba9875643120 (by decide +kernel) (by decide +kernel)
  old := old4
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf74650 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state4
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state4 x) (old4 y)) i v).trans
      (readValues (state4 i) (old4 v)).symm)
  phase := by decide +kernel

private def old5 : Fin 10 ≃ Fin 10 where
  toFun := ![0,2,3,1,6,4,5,7,8,9]
  invFun := ![0,3,1,2,5,6,4,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state5 (i : State) : State := Fin.ofNat 32 (entry 5 0xb669baeaf8f4793ecbf03248b2a8e870583689e0 i.val)
private def core5 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9875461320 0xfedcba9874652130 (by decide +kernel) (by decide +kernel)
  old := old5
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf662d0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state5
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state5 x) (old5 y)) i v).trans
      (readValues (state5 i) (old5 v)).symm)
  phase := by decide +kernel

private def old6 : Fin 10 ≃ Fin 10 where
  toFun := ![0,2,4,6,1,3,5,7,8,9]
  invFun := ![0,4,1,5,2,6,3,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state6 (i : State) : State := Fin.ofNat 32 (entry 5 0xfe7bbacef1f639aa4ad07a5ab28ce17218a208c0 i.val)
private def core6 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9875316420 0xfedcba9873625140 (by decide +kernel) (by decide +kernel)
  old := old6
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf59d10 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state6
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state6 x) (old6 y)) i v).trans
      (readValues (state6 i) (old6 v)).symm)
  phase := by decide +kernel

private def old7 : Fin 10 ≃ Fin 10 where
  toFun := ![0,2,6,4,3,1,5,7,8,9]
  invFun := ![0,5,1,4,3,6,2,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state7 (i : State) : State := Fin.ofNat 32 (entry 5 0xb669be4fd1be2baecbf03248b60dc13a0aa689e0 i.val)
private def core7 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9875134620 0xfedcba9872634150 (by decide +kernel) (by decide +kernel)
  old := old7
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf4b990 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state7
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state7 x) (old7 y)) i v).trans
      (readValues (state7 i) (old7 v)).symm)
  phase := by decide +kernel

private def old8 : Fin 10 ≃ Fin 10 where
  toFun := ![0,3,1,2,5,6,4,7,8,9]
  invFun := ![0,2,3,1,6,4,5,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state8 (i : State) : State := Fin.ofNat 32 (entry 5 0x8de75e6bd8cff7da4ad009c65629c84bd6d208c0 i.val)
private def core8 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9874652130 0xfedcba9875461320 (by decide +kernel) (by decide +kernel)
  old := old8
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf35458 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state8
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state8 x) (old8 y)) i v).trans
      (readValues (state8 i) (old8 v)).symm)
  phase := by decide +kernel

private def old9 : Fin 10 ≃ Fin 10 where
  toFun := ![0,3,2,1,6,5,4,7,8,9]
  invFun := ![0,3,2,1,6,5,4,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state9 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95deb38f7f9d9ca3031c855a92873d8d18820 i.val)
private def core9 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9874561230 0xfedcba9874561230 (by decide +kernel) (by decide +kernel)
  old := old9
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf2e298 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state9
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state9 x) (old9 y)) i v).trans
      (readValues (state9 i) (old9 v)).symm)
  phase := by decide +kernel

private def old10 : Fin 10 ≃ Fin 10 where
  toFun := ![0,3,5,6,1,2,4,7,8,9]
  invFun := ![0,4,5,1,6,2,3,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state10 (i : State) : State := Fin.ofNat 32 (entry 5 0x8de75df73ff639aa4ad009c655b52f7218a208c0 i.val)
private def core10 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9874216530 0xfedcba9873261540 (by decide +kernel) (by decide +kernel)
  old := old10
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf11d58 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state10
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state10 x) (old10 y)) i v).trans
      (readValues (state10 i) (old10 v)).symm)
  phase := by decide +kernel

private def old11 : Fin 10 ≃ Fin 10 where
  toFun := ![0,3,6,5,2,1,4,7,8,9]
  invFun := ![0,5,4,1,6,3,2,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state11 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95e77dfce37a9ca3031c85635cf4a16a18820 i.val)
private def core11 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9874125630 0xfedcba9872361450 (by decide +kernel) (by decide +kernel)
  old := old11
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf0ab98 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state11
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state11 x) (old11 y)) i v).trans
      (readValues (state11 i) (old11 v)).symm)
  phase := by decide +kernel

private def old12 : Fin 10 ≃ Fin 10 where
  toFun := ![0,4,1,5,2,6,3,7,8,9]
  invFun := ![0,2,4,6,1,3,5,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state12 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdfb5e53d6cc773d4b1079da5611c64856350900 i.val)
private def core12 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9873625140 0xfedcba9875316420 (by decide +kernel) (by decide +kernel)
  old := old12
  slot := fun u=>Fin.ofNat 8 (entry 3 0xef2a60 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state12
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state12 x) (old12 y)) i v).trans
      (readValues (state12 i) (old12 v)).symm)
  phase := by decide +kernel

private def old13 : Fin 10 ≃ Fin 10 where
  toFun := ![0,4,2,6,1,5,3,7,8,9]
  invFun := ![0,4,2,6,1,5,3,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state13 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdfb5dcf31f5b94d4b1079da558d217198450900 i.val)
private def core13 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9873516240 0xfedcba9873516240 (by decide +kernel) (by decide +kernel)
  old := old13
  slot := fun u=>Fin.ofNat 8 (entry 3 0xee9ca0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state13
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state13 x) (old13 y)) i v).trans
      (readValues (state13 i) (old13 v)).symm)
  phase := by decide +kernel

private def old14 : Fin 10 ≃ Fin 10 where
  toFun := ![0,4,5,1,6,2,3,7,8,9]
  invFun := ![0,3,5,6,1,2,4,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state14 (i : State) : State := Fin.ofNat 32 (entry 5 0xc5f55dd336f4793ecbf041d455912670583689e0 i.val)
private def core14 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9873261540 0xfedcba9874216530 (by decide +kernel) (by decide +kernel)
  old := old14
  slot := fun u=>Fin.ofNat 8 (entry 3 0xed6360 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state14
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state14 x) (old14 y)) i v).trans
      (readValues (state14 i) (old14 v)).symm)
  phase := by decide +kernel

private def old15 : Fin 10 ≃ Fin 10 where
  toFun := ![0,4,6,2,5,1,3,7,8,9]
  invFun := ![0,5,3,6,1,4,2,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state15 (i : State) : State := Fin.ofNat 32 (entry 5 0xc5f55e4fd1cdb74ecbf041d4560dc149964689e0 i.val)
private def core15 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9873152640 0xfedcba9872416350 (by decide +kernel) (by decide +kernel)
  old := old15
  slot := fun u=>Fin.ofNat 8 (entry 3 0xecd5a0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state15
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state15 x) (old15 y)) i v).trans
      (readValues (state15 i) (old15 v)).symm)
  phase := by decide +kernel

private def old16 : Fin 10 ≃ Fin 10 where
  toFun := ![0,5,1,4,3,6,2,7,8,9]
  invFun := ![0,2,6,4,3,1,5,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state16 (i : State) : State := Fin.ofNat 32 (entry 5 0x8e67be53d6bfebdd4b100a46b611c63bcad50900 i.val)
private def core16 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9872634150 0xfedcba9875134620 (by decide +kernel) (by decide +kernel)
  old := old16
  slot := fun u=>Fin.ofNat 8 (entry 3 0xeb3868 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state16
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state16 x) (old16 y)) i v).trans
      (readValues (state16 i) (old16 v)).symm)
  phase := by decide +kernel

private def old17 : Fin 10 ≃ Fin 10 where
  toFun := ![0,5,3,6,1,4,2,7,8,9]
  invFun := ![0,4,6,2,5,1,3,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state17 (i : State) : State := Fin.ofNat 32 (entry 5 0x8e67baf6fff5b94d4b100a46b2b4ef7198450900 i.val)
private def core17 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9872416350 0xfedcba9873152640 (by decide +kernel) (by decide +kernel)
  old := old17
  slot := fun u=>Fin.ofNat 8 (entry 3 0xea1ce8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state17
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state17 x) (old17 y)) i v).trans
      (readValues (state17 i) (old17 v)).symm)
  phase := by decide +kernel

private def old18 : Fin 10 ≃ Fin 10 where
  toFun := ![0,5,4,1,6,3,2,7,8,9]
  invFun := ![0,3,6,5,2,1,4,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state18 (i : State) : State := Fin.ofNat 32 (entry 5 0xc675bad2f6f7f9d9ca304254b290e673d8d18820 i.val)
private def core18 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9872361450 0xfedcba9874125630 (by decide +kernel) (by decide +kernel)
  old := old18
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe9e328 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state18
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state18 x) (old18 y)) i v).trans
      (readValues (state18 i) (old18 v)).symm)
  phase := by decide +kernel

private def old19 : Fin 10 ≃ Fin 10 where
  toFun := ![0,5,6,3,4,1,2,7,8,9]
  invFun := ![0,5,6,3,4,1,2,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state19 (i : State) : State := Fin.ofNat 32 (entry 5 0xc675be77dfbdab49ca304254b635cf398a418820 i.val)
private def core19 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9872143650 0xfedcba9872143650 (by decide +kernel) (by decide +kernel)
  old := old19
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe8c7a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state19
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state19 x) (old19 y)) i v).trans
      (readValues (state19 i) (old19 v)).symm)
  phase := by decide +kernel

private def old20 : Fin 10 ≃ Fin 10 where
  toFun := ![0,6,2,4,3,5,1,7,8,9]
  invFun := ![0,6,2,4,3,5,1,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state20 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7a9cdcf31bfebdd4b103388c58d213bcad50900 i.val)
private def core20 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9871534260 0xfedcba9871534260 (by decide +kernel) (by decide +kernel)
  old := old20
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe6b8b0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state20
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state20 x) (old20 y)) i v).trans
      (readValues (state20 i) (old20 v)).symm)
  phase := by decide +kernel

private def old21 : Fin 10 ≃ Fin 10 where
  toFun := ![0,6,3,5,2,4,1,7,8,9]
  invFun := ![0,6,4,2,5,3,1,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state21 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7a9caf6ffcc773d4b103388c2b4ef4856350900 i.val)
private def core21 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9871425360 0xfedcba9871352460 (by decide +kernel) (by decide +kernel)
  old := old21
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe62af0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state21
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state21 x) (old21 y)) i v).trans
      (readValues (state21 i) (old21 v)).symm)
  phase := by decide +kernel

private def old22 : Fin 10 ≃ Fin 10 where
  toFun := ![0,6,4,2,5,3,1,7,8,9]
  invFun := ![0,6,3,5,2,4,1,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state22 (i : State) : State := Fin.ofNat 32 (entry 5 0xc7b5cacef1cff7da4ad04394c28ce14bd6d208c0 i.val)
private def core22 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9871352460 0xfedcba9871425360 (by decide +kernel) (by decide +kernel)
  old := old22
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe5d530 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state22
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state22 x) (old22 y)) i v).trans
      (readValues (state22 i) (old22 v)).symm)
  phase := by decide +kernel

private def old23 : Fin 10 ≃ Fin 10 where
  toFun := ![0,6,5,3,4,2,1,7,8,9]
  invFun := ![0,6,5,3,4,2,1,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state23 (i : State) : State := Fin.ofNat 32 (entry 5 0xc7b5cdf73fbc6b3a4ad04394c5b52f384a3208c0 i.val)
private def core23 : Motion (catalogue 8133) where
  hats := hatPermutation 0xfedcba9871243560 0xfedcba9871243560 (by decide +kernel) (by decide +kernel)
  old := old23
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe54770 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state23
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state23 x) (old23 y)) i v).trans
      (readValues (state23 i) (old23 v)).symm)
  phase := by decide +kernel

private def move0 := core0.fresh (hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move1 := core4.fresh (hatPermutation 0xfedcba9875643120 0xfedcba9875643120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move2 := core5.fresh (hatPermutation 0xfedcba9875461320 0xfedcba9874652130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move3 := core6.fresh (hatPermutation 0xfedcba9875316420 0xfedcba9873625140 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move4 := core7.fresh (hatPermutation 0xfedcba9875134620 0xfedcba9872634150 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move5 := core20.fresh (hatPermutation 0xfedcba9871534260 0xfedcba9871534260 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move6 := core1.fresh (hatPermutation 0xfedcba9876452310 0xfedcba9876452310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move7 := core2.fresh (hatPermutation 0xfedcba9876325410 0xfedcba9876325410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move8 := core3.fresh (hatPermutation 0xfedcba9876234510 0xfedcba9876234510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move9 := core8.fresh (hatPermutation 0xfedcba9874652130 0xfedcba9875461320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move10 := core12.fresh (hatPermutation 0xfedcba9873625140 0xfedcba9875316420 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move11 := core16.fresh (hatPermutation 0xfedcba9872634150 0xfedcba9875134620 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move12 := core9.fresh (hatPermutation 0xfedcba9874561230 0xfedcba9874561230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move13 := core14.fresh (hatPermutation 0xfedcba9873261540 0xfedcba9874216530 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move14 := core18.fresh (hatPermutation 0xfedcba9872361450 0xfedcba9874125630 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move15 := core13.fresh (hatPermutation 0xfedcba9873516240 0xfedcba9873516240 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move16 := core10.fresh (hatPermutation 0xfedcba9874216530 0xfedcba9873261540 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move17 := core17.fresh (hatPermutation 0xfedcba9872416350 0xfedcba9873152640 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move18 := core15.fresh (hatPermutation 0xfedcba9873152640 0xfedcba9872416350 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move19 := core11.fresh (hatPermutation 0xfedcba9874125630 0xfedcba9872361450 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move20 := core19.fresh (hatPermutation 0xfedcba9872143650 0xfedcba9872143650 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move21 := core22.fresh (hatPermutation 0xfedcba9871352460 0xfedcba9871425360 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move22 := core21.fresh (hatPermutation 0xfedcba9871425360 0xfedcba9871352460 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move23 := core23.fresh (hatPermutation 0xfedcba9871243560 0xfedcba9871243560 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move24 := core4.fresh (hatPermutation 0xfedcab9875643120 0xfedcab9875643120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move25 := core4.fresh (hatPermutation 0xfedabc9875643120 0xfedabc9875643120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move26 := core4.fresh (hatPermutation 0xfedacb9875643120 0xfedbac9875643120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move27 := core20.fresh (hatPermutation 0xfedcab9871534260 0xfedcab9871534260 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move28 := core5.fresh (hatPermutation 0xfedcab9875461320 0xfedcab9874652130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move29 := core8.fresh (hatPermutation 0xfedcab9874652130 0xfedcab9875461320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move30 := core9.fresh (hatPermutation 0xfedcab9874561230 0xfedcab9874561230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move31 := core1.fresh (hatPermutation 0xfedcab9876452310 0xfedcab9876452310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move32 := core1.fresh (hatPermutation 0xfedbca9876452310 0xfedbca9876452310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move33 := core8.fresh (hatPermutation 0xfedbac9874652130 0xfedacb9875461320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move34 := core5.fresh (hatPermutation 0xfedacb9875461320 0xfedbac9874652130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move35 := core7.fresh (hatPermutation 0xfedcab9875134620 0xfedcab9872634150 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move36 := core7.fresh (hatPermutation 0xfedabc9875134620 0xfedabc9872634150 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move37 := core3.fresh (hatPermutation 0xfedcab9876234510 0xfedcab9876234510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move38 := core3.fresh (hatPermutation 0xfedbca9876234510 0xfedbca9876234510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move39 := core5.fresh (hatPermutation 0xfedabc9875461320 0xfedabc9874652130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move40 := core9.fresh (hatPermutation 0xfedabc9874561230 0xfedabc9874561230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move41 := core9.fresh (hatPermutation 0xfedacb9874561230 0xfedbac9874561230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move42 := core8.fresh (hatPermutation 0xfedabc9874652130 0xfedabc9875461320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move43 := core1.fresh (hatPermutation 0xfedabc9876452310 0xfedabc9876452310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move44 := core1.fresh (hatPermutation 0xfedbac9876452310 0xfedacb9876452310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move45 := core9.fresh (hatPermutation 0xfedbac9874561230 0xfedacb9874561230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move46 := core19.fresh (hatPermutation 0xfedcab9872143650 0xfedcab9872143650 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move47 := core16.fresh (hatPermutation 0xfedcab9872634150 0xfedcab9875134620 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move48 := core14.fresh (hatPermutation 0xfedcab9873261540 0xfedcab9874216530 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move49 := core18.fresh (hatPermutation 0xfedcab9872361450 0xfedcab9874125630 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move50 := core15.fresh (hatPermutation 0xfedcab9873152640 0xfedcab9872416350 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move51 := core22.fresh (hatPermutation 0xfedcab9871352460 0xfedcab9871425360 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move52 := core13.fresh (hatPermutation 0xfedcab9873516240 0xfedcab9873516240 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move53 := core6.fresh (hatPermutation 0xfedcab9875316420 0xfedcab9873625140 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move54 := core6.fresh (hatPermutation 0xfedabc9875316420 0xfedabc9873625140 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move55 := core13.fresh (hatPermutation 0xfedabc9873516240 0xfedabc9873516240 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move56 := core6.fresh (hatPermutation 0xfedacb9875316420 0xfedbac9873625140 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move57 := core2.fresh (hatPermutation 0xfedcab9876325410 0xfedcab9876325410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)

private def moves : Array (Motion (catalogue 8133)) := #[move0,move1,move2,move3,move4,move5,move6,move7,move8,move9,move10,move11,move12,move13,move14,move15,move16,move17,move18,move19,move20,move21,move22,move23,move24,move25,move26,move27,move28,move29,move30,move31,move32,move33,move34,move35,move36,move37,move38,move39,move40,move41,move42,move43,move44,move45,move46,move47,move48,move49,move50,move51,move52,move53,move54,move55,move56,move57]
private def pick (i : Fin 58) : Motion (catalogue 8133) := moves[i.val]?.getD core0
def motion (i : Nat) := pick (Fin.ofNat 58 i)
theorem agreement (i : Nat) : Agree (motion i) (rawMotion i) := by
  let k := Fin.ofNat 58 i
  exact ⟨(by decide +kernel : ∀ (j : Fin 58) (v : Hat),((pick j).hats v).val=(rawPick j).hat v.val) k,
    (by decide +kernel : ∀ (j : Fin 58) (u : Fin 8),(pick j).slot u=(rawPick j).slot u) k,
    (by decide +kernel : ∀ (j : Fin 58) (u : Fin 8),(pick j).reverse u=(rawPick j).reverse.testBit u.val) k⟩

end Levine.BookPair.Verified.Orbit8133
