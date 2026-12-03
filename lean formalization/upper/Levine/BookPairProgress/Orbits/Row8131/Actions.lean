import Levine.BookPairCatalogue
import Levine.BookPairProgress.Orbits.Row8131.References
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit8131
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def values : State → Fin 9 → Int := ![![336,-96,-96,-96,-96,-96,-96,-96,336],![-48,96,-96,96,-96,96,-96,96,-48],![336,0,0,0,0,0,0,0,-336],![-48,0,0,0,0,0,0,0,48],![-48,0,0,0,0,0,0,0,48],![-48,0,0,0,0,0,0,0,48],![-48,-96,96,96,-96,-96,96,96,-48],![-48,96,96,-96,-96,96,96,-96,-48],![-48,-96,-96,-96,96,96,96,96,-48],![-48,96,-96,96,96,-96,96,-96,-48],![-48,0,0,0,0,0,0,0,48],![-48,0,0,0,0,0,0,0,48],![-48,0,0,0,0,0,0,0,48],![-48,0,0,0,0,0,0,0,48],![-48,-96,96,96,96,96,-96,-96,-48],![-48,96,96,-96,96,-96,-96,96,-48],![336,-48,-48,-48,-48,-48,-48,-48,0],![-48,48,-48,48,-48,48,-48,48,0],![336,-48,-48,-48,-48,-48,-48,-48,0],![-48,48,-48,48,-48,48,-48,48,0],![-48,-48,48,48,-48,-48,48,48,0],![-48,48,48,-48,-48,48,48,-48,0],![-48,-48,48,48,-48,-48,48,48,0],![-48,48,48,-48,-48,48,48,-48,0],![-48,-48,-48,-48,48,48,48,48,0],![-48,48,-48,48,48,-48,48,-48,0],![-48,-48,-48,-48,48,48,48,48,0],![-48,48,-48,48,48,-48,48,-48,0],![-48,-48,48,48,48,48,-48,-48,0],![-48,48,48,-48,48,-48,-48,48,0],![-48,-48,48,48,48,48,-48,-48,0],![-48,48,48,-48,48,-48,-48,48,0]]
private theorem readValues (i : State) (v : Fin (catalogue 8131).count) : (catalogue 8131).coefficient i v=values i v :=
  (by decide +kernel : ∀ (s : State) (t : Fin (catalogue 8131).count),(catalogue 8131).coefficient s t=values s t) i v

private def old0 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,3,4,5,6,7,8]
  invFun := ![0,1,2,3,4,5,6,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state0 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca307b9ac5a928398a418820 i.val)
private def core0 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)
  old := old0
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state0
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state0 x) (old0 y)) i v).trans
      (readValues (state0 i) (old0 v)).symm)
  phase := by decide +kernel

private def old1 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,3,5,4,7,6,8]
  invFun := ![0,1,2,3,5,4,7,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state1 (i : State) : State := Fin.ofNat 32 (entry 5 0xbfabc9ea38fdbb4dcb303b8ac1a828799a458920 i.val)
private def core1 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9867453210 0xfedcba9867453210 (by decide +kernel) (by decide +kernel)
  old := old1
  slot := fun u=>Fin.ofNat 8 (entry 3 0xde5688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state1
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state1 x) (old1 y)) i v).trans
      (readValues (state1 i) (old1 v)).symm)
  phase := by decide +kernel

private def old2 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,3,6,7,4,5,8]
  invFun := ![0,1,2,3,6,7,4,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state2 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4deb38ffbbc9ca30398a45a9287b9ac18820 i.val)
private def core2 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9854763210 0xfedcba9854763210 (by decide +kernel) (by decide +kernel)
  old := old2
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb3e688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state2
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state2 x) (old2 y)) i v).trans
      (readValues (state2 i) (old2 v)).symm)
  phase := by decide +kernel

private def old3 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,3,7,6,5,4,8]
  invFun := ![0,1,2,3,7,6,5,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state3 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdbb49ea38bfabcdcb30799a41a8283b8ac58920 i.val)
private def core3 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9845673210 0xfedcba9845673210 (by decide +kernel) (by decide +kernel)
  old := old3
  slot := fun u=>Fin.ofNat 8 (entry 3 0x977688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state3
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state3 x) (old3 y)) i v).trans
      (readValues (state3 i) (old3 v)).symm)
  phase := by decide +kernel

private def old4 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,3,2,4,5,7,6,8]
  invFun := ![0,1,3,2,4,5,7,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state4 (i : State) : State := Fin.ofNat 32 (entry 5 0xdfb3cfebb89da34bcab04b96c6a9e809864288e0 i.val)
private def core4 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9867542310 0xfedcba9867542310 (by decide +kernel) (by decide +kernel)
  old := old4
  slot := fun u=>Fin.ofNat 8 (entry 3 0xdec4c8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state4
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state4 x) (old4 y)) i v).trans
      (readValues (state4 i) (old4 v)).symm)
  phase := by decide +kernel

private def old5 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,3,2,5,4,6,7,8]
  invFun := ![0,1,3,2,5,4,6,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state5 (i : State) : State := Fin.ofNat 32 (entry 5 0x9fa3cbeab8ddb34fcbb00b86c2a8e849964689e0 i.val)
private def core5 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9876452310 0xfedcba9876452310 (by decide +kernel) (by decide +kernel)
  old := old5
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfa54c8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state5
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state5 x) (old5 y)) i v).trans
      (readValues (state5 i) (old5 v)).symm)
  phase := by decide +kernel

private def old6 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,3,2,6,7,5,4,8]
  invFun := ![0,1,3,2,7,6,4,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state6 (i : State) : State := Fin.ofNat 32 (entry 5 0xddb34beab89fa3cfcbb0499642a8e80b86c689e0 i.val)
private def core6 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9845762310 0xfedcba9854672310 (by decide +kernel) (by decide +kernel)
  old := old6
  slot := fun u=>Fin.ofNat 8 (entry 3 0x97e4c8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state6
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state6 x) (old6 y)) i v).trans
      (readValues (state6 i) (old6 v)).symm)
  phase := by decide +kernel

private def old7 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,3,2,7,6,4,5,8]
  invFun := ![0,1,3,2,6,7,5,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state7 (i : State) : State := Fin.ofNat 32 (entry 5 0x9da34febb8dfb3cbcab0098646a9e84b96c288e0 i.val)
private def core7 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9854672310 0xfedcba9845762310 (by decide +kernel) (by decide +kernel)
  old := old7
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb374c8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state7
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state7 x) (old7 y)) i v).trans
      (readValues (state7 i) (old7 v)).symm)
  phase := by decide +kernel

private def old8 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,5,2,3,6,7,8]
  invFun := ![0,1,4,5,2,3,6,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state8 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcbdab4deb389ca307b9ac290e64a16a18820 i.val)
private def core8 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9876325410 0xfedcba9876325410 (by decide +kernel) (by decide +kernel)
  old := old8
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf9ab08 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state8
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state8 x) (old8 y)) i v).trans
      (readValues (state8 i) (old8 v)).symm)
  phase := by decide +kernel

private def old9 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,5,3,2,7,6,8]
  invFun := ![0,1,5,4,2,3,7,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state9 (i : State) : State := Fin.ofNat 32 (entry 5 0xdfb3c9da34febb8bcab04b96c190267a1aa288e0 i.val)
private def core9 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9867235410 0xfedcba9867324510 (by decide +kernel) (by decide +kernel)
  old := old9
  slot := fun u=>Fin.ofNat 8 (entry 3 0xdd3b08 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state9
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state9 x) (old9 y)) i v).trans
      (readValues (state9 i) (old9 v)).symm)
  phase := by decide +kernel

private def old10 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,5,6,7,2,3,8]
  invFun := ![0,1,6,7,2,3,4,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state10 (i : State) : State := Fin.ofNat 32 (entry 5 0xdeb38bdab4ffbbc9ca304a16a290e67b9ac18820 i.val)
private def core10 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9832765410 0xfedcba9854327610 (by decide +kernel) (by decide +kernel)
  old := old10
  slot := fun u=>Fin.ofNat 8 (entry 3 0x6beb08 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state10
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state10 x) (old10 y)) i v).trans
      (readValues (state10 i) (old10 v)).symm)
  phase := by decide +kernel

private def old11 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,5,7,6,3,2,8]
  invFun := ![0,1,7,6,2,3,5,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state11 (i : State) : State := Fin.ofNat 32 (entry 5 0xfebb89da34dfb3cbcab07a1aa190264b96c288e0 i.val)
private def core11 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9823675410 0xfedcba9845326710 (by decide +kernel) (by decide +kernel)
  old := old11
  slot := fun u=>Fin.ofNat 8 (entry 3 0x4f7b08 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state11
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state11 x) (old11 y)) i v).trans
      (readValues (state11 i) (old11 v)).symm)
  phase := by decide +kernel

private def old12 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,5,4,2,3,7,6,8]
  invFun := ![0,1,4,5,3,2,7,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state12 (i : State) : State := Fin.ofNat 32 (entry 5 0xbfabcfdbb49ea38dcb303b8ac691e60a06a58920 i.val)
private def core12 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9867324510 0xfedcba9867235410 (by decide +kernel) (by decide +kernel)
  old := old12
  slot := fun u=>Fin.ofNat 8 (entry 3 0xdda948 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state12
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state12 x) (old12 y)) i v).trans
      (readValues (state12 i) (old12 v)).symm)
  phase := by decide +kernel

private def old13 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,5,4,3,2,6,7,8]
  invFun := ![0,1,5,4,3,2,6,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state13 (i : State) : State := Fin.ofNat 32 (entry 5 0x9fa3cddb34beab8fcbb00b86c591263a0aa689e0 i.val)
private def core13 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9876234510 0xfedcba9876234510 (by decide +kernel) (by decide +kernel)
  old := old13
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf93948 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state13
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state13 x) (old13 y)) i v).trans
      (readValues (state13 i) (old13 v)).symm)
  phase := by decide +kernel

private def old14 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,5,4,6,7,3,2,8]
  invFun := ![0,1,7,6,3,2,4,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state14 (i : State) : State := Fin.ofNat 32 (entry 5 0xbeab8ddb349fa3cfcbb03a0aa591260b86c689e0 i.val)
private def core14 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9823764510 0xfedcba9854236710 (by decide +kernel) (by decide +kernel)
  old := old14
  slot := fun u=>Fin.ofNat 8 (entry 3 0x4fe948 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state14
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state14 x) (old14 y)) i v).trans
      (readValues (state14 i) (old14 v)).symm)
  phase := by decide +kernel

private def old15 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,5,4,7,6,2,3,8]
  invFun := ![0,1,6,7,3,2,5,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state15 (i : State) : State := Fin.ofNat 32 (entry 5 0x9ea38fdbb4bfabcdcb300a06a691e63b8ac58920 i.val)
private def core15 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9832674510 0xfedcba9845237610 (by decide +kernel) (by decide +kernel)
  old := old15
  slot := fun u=>Fin.ofNat 8 (entry 3 0x6b7948 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state15
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state15 x) (old15 y)) i v).trans
      (readValues (state15 i) (old15 v)).symm)
  phase := by decide +kernel

private def old16 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,7,2,3,4,5,8]
  invFun := ![0,1,4,5,6,7,2,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state16 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4ffbbcdeb389ca30398a46b1ee4a16a18820 i.val)
private def core16 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9854327610 0xfedcba9832765410 (by decide +kernel) (by decide +kernel)
  old := old16
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb1af88 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state16
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state16 x) (old16 y)) i v).trans
      (readValues (state16 i) (old16 v)).symm)
  phase := by decide +kernel

private def old17 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,7,3,2,5,4,8]
  invFun := ![0,1,5,4,7,6,2,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state17 (i : State) : State := Fin.ofNat 32 (entry 5 0xddb349fa3cbeab8fcbb0499641b02e3a0aa689e0 i.val)
private def core17 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9845237610 0xfedcba9832674510 (by decide +kernel) (by decide +kernel)
  old := old17
  slot := fun u=>Fin.ofNat 8 (entry 3 0x953f88 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state17
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state17 x) (old17 y)) i v).trans
      (readValues (state17 i) (old17 v)).symm)
  phase := by decide +kernel

private def old18 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,7,4,5,2,3,8]
  invFun := ![0,1,6,7,4,5,2,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state18 (i : State) : State := Fin.ofNat 32 (entry 5 0xdeb38ffbbcbdab49ca304a16a6b1ee398a418820 i.val)
private def core18 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9832547610 0xfedcba9832547610 (by decide +kernel) (by decide +kernel)
  old := old18
  slot := fun u=>Fin.ofNat 8 (entry 3 0x6acf88 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state18
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state18 x) (old18 y)) i v).trans
      (readValues (state18 i) (old18 v)).symm)
  phase := by decide +kernel

private def old19 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,7,5,4,3,2,8]
  invFun := ![0,1,7,6,5,4,2,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state19 (i : State) : State := Fin.ofNat 32 (entry 5 0xbeab89fa3cddb34fcbb03a0aa1b02e49964689e0 i.val)
private def core19 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9823457610 0xfedcba9832456710 (by decide +kernel) (by decide +kernel)
  old := old19
  slot := fun u=>Fin.ofNat 8 (entry 3 0x4e5f88 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state19
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state19 x) (old19 y)) i v).trans
      (readValues (state19 i) (old19 v)).symm)
  phase := by decide +kernel

private def old20 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,7,6,2,3,5,4,8]
  invFun := ![0,1,4,5,7,6,3,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state20 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdbb4bfabc9ea38dcb30799a42b0ee0a06a58920 i.val)
private def core20 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9845326710 0xfedcba9823675410 (by decide +kernel) (by decide +kernel)
  old := old20
  slot := fun u=>Fin.ofNat 8 (entry 3 0x95adc8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state20
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state20 x) (old20 y)) i v).trans
      (readValues (state20 i) (old20 v)).symm)
  phase := by decide +kernel

private def old21 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,7,6,3,2,4,5,8]
  invFun := ![0,1,5,4,6,7,3,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state21 (i : State) : State := Fin.ofNat 32 (entry 5 0x9da34dfb3cfebb8bcab0098645b12e7a1aa288e0 i.val)
private def core21 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9854236710 0xfedcba9823764510 (by decide +kernel) (by decide +kernel)
  old := old21
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb13dc8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state21
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state21 x) (old21 y)) i v).trans
      (readValues (state21 i) (old21 v)).symm)
  phase := by decide +kernel

private def old22 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,7,6,4,5,3,2,8]
  invFun := ![0,1,7,6,4,5,3,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state22 (i : State) : State := Fin.ofNat 32 (entry 5 0xfebb8dfb3c9da34bcab07a1aa5b12e09864288e0 i.val)
private def core22 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9823546710 0xfedcba9823546710 (by decide +kernel) (by decide +kernel)
  old := old22
  slot := fun u=>Fin.ofNat 8 (entry 3 0x4ecdc8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state22
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state22 x) (old22 y)) i v).trans
      (readValues (state22 i) (old22 v)).symm)
  phase := by decide +kernel

private def old23 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,7,6,5,4,2,3,8]
  invFun := ![0,1,6,7,5,4,3,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state23 (i : State) : State := Fin.ofNat 32 (entry 5 0x9ea38bfabcfdbb4dcb300a06a2b0ee799a458920 i.val)
private def core23 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9832456710 0xfedcba9823457610 (by decide +kernel) (by decide +kernel)
  old := old23
  slot := fun u=>Fin.ofNat 8 (entry 3 0x6a5dc8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state23
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state23 x) (old23 y)) i v).trans
      (readValues (state23 i) (old23 v)).symm)
  phase := by decide +kernel

private def old24 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,1,3,4,6,5,7,8]
  invFun := ![0,2,1,3,4,6,5,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state24 (i : State) : State := Fin.ofNat 32 (entry 5 0xfefb9f6b98bceb1b4a907a5ab629c8384a3208c0 i.val)
private def core24 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9875643120 0xfedcba9875643120 (by decide +kernel) (by decide +kernel)
  old := old24
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf74650 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state24
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state24 x) (old24 y)) i v).trans
      (readValues (state24 i) (old24 v)).symm)
  phase := by decide +kernel

private def old25 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,1,3,5,7,4,6,8]
  invFun := ![0,2,1,3,6,4,7,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state25 (i : State) : State := Fin.ofNat 32 (entry 5 0xbceb1f6b98fefb9b4a90384a3629c87a5ab208c0 i.val)
private def core25 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9864753120 0xfedcba9857463120 (by decide +kernel) (by decide +kernel)
  old := old25
  slot := fun u=>Fin.ofNat 8 (entry 3 0xd3d650 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state25
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state25 x) (old25 y)) i v).trans
      (readValues (state25 i) (old25 v)).symm)
  phase := by decide +kernel

private def old26 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,1,3,6,4,7,5,8]
  invFun := ![0,2,1,3,5,7,4,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state26 (i : State) : State := Fin.ofNat 32 (entry 5 0xbeeb9b6a98fcfb1f4b903a4ab228c8785a3609c0 i.val)
private def core26 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9857463120 0xfedcba9864753120 (by decide +kernel) (by decide +kernel)
  old := old26
  slot := fun u=>Fin.ofNat 8 (entry 3 0xbe6650 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state26
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state26 x) (old26 y)) i v).trans
      (readValues (state26 i) (old26 v)).symm)
  phase := by decide +kernel

private def old27 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,1,3,7,5,6,4,8]
  invFun := ![0,2,1,3,7,5,6,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state27 (i : State) : State := Fin.ofNat 32 (entry 5 0xfcfb1b6a98beeb9f4b90785a3228c83a4ab609c0 i.val)
private def core27 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9846573120 0xfedcba9846573120 (by decide +kernel) (by decide +kernel)
  old := old27
  slot := fun u=>Fin.ofNat 8 (entry 3 0x9af650 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state27
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state27 x) (old27 y)) i v).trans
      (readValues (state27 i) (old27 v)).symm)
  phase := by decide +kernel

private def old28 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,3,1,4,6,7,5,8]
  invFun := ![0,3,1,2,4,7,5,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state28 (i : State) : State := Fin.ofNat 32 (entry 5 0xf6f99febb8b4e91bcab07258b6a9e830483288e0 i.val)
private def core28 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9857641320 0xfedcba9865742130 (by decide +kernel) (by decide +kernel)
  old := old28
  slot := fun u=>Fin.ofNat 8 (entry 3 0xbf42d0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state28
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state28 x) (old28 y)) i v).trans
      (readValues (state28 i) (old28 v)).symm)
  phase := by decide +kernel

private def old29 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,3,1,5,7,6,4,8]
  invFun := ![0,3,1,2,7,4,6,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state29 (i : State) : State := Fin.ofNat 32 (entry 5 0xf4f91beab8b6e99fcbb0705832a8e83248b689e0 i.val)
private def core29 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9846751320 0xfedcba9856472130 (by decide +kernel) (by decide +kernel)
  old := old29
  slot := fun u=>Fin.ofNat 8 (entry 3 0x9bd2d0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state29
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state29 x) (old29 y)) i v).trans
      (readValues (state29 i) (old29 v)).symm)
  phase := by decide +kernel

private def old30 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,3,1,6,4,5,7,8]
  invFun := ![0,3,1,2,5,6,4,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state30 (i : State) : State := Fin.ofNat 32 (entry 5 0xb6e99beab8f4f91fcbb03248b2a8e870583689e0 i.val)
private def core30 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9875461320 0xfedcba9874652130 (by decide +kernel) (by decide +kernel)
  old := old30
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf662d0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state30
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state30 x) (old30 y)) i v).trans
      (readValues (state30 i) (old30 v)).symm)
  phase := by decide +kernel

private def old31 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,3,1,7,5,4,6,8]
  invFun := ![0,3,1,2,6,5,7,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state31 (i : State) : State := Fin.ofNat 32 (entry 5 0xb4e91febb8f6f99bcab0304836a9e87258b288e0 i.val)
private def core31 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9864571320 0xfedcba9847562130 (by decide +kernel) (by decide +kernel)
  old := old31
  slot := fun u=>Fin.ofNat 8 (entry 3 0xd2f2d0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state31
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state31 x) (old31 y)) i v).trans
      (readValues (state31 i) (old31 v)).symm)
  phase := by decide +kernel

private def old32 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,4,6,1,3,5,7,8]
  invFun := ![0,4,1,5,2,6,3,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state32 (i : State) : State := Fin.ofNat 32 (entry 5 0xfefb9bceb1f6b98b4a907a5ab28ce17218a208c0 i.val)
private def core32 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9875316420 0xfedcba9873625140 (by decide +kernel) (by decide +kernel)
  old := old32
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf59d10 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state32
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state32 x) (old32 y)) i v).trans
      (readValues (state32 i) (old32 v)).symm)
  phase := by decide +kernel

private def old33 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,4,6,3,1,7,5,8]
  invFun := ![0,5,1,4,2,7,3,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state33 (i : State) : State := Fin.ofNat 32 (entry 5 0xf6f99b4e91febb8bcab07258b20cc17a1aa288e0 i.val)
private def core33 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9857136420 0xfedcba9863724150 (by decide +kernel) (by decide +kernel)
  old := old33
  slot := fun u=>Fin.ofNat 8 (entry 3 0xbcbd10 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state33
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state33 x) (old33 y)) i v).trans
      (readValues (state33 i) (old33 v)).symm)
  phase := by decide +kernel

private def old34 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,4,6,5,7,1,3,8]
  invFun := ![0,6,1,7,2,4,3,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state34 (i : State) : State := Fin.ofNat 32 (entry 5 0xf6b98bceb1fefb9b4a907218a28ce17a5ab208c0 i.val)
private def core34 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9831756420 0xfedcba9853427160 (by decide +kernel) (by decide +kernel)
  old := old34
  slot := fun u=>Fin.ofNat 8 (entry 3 0x67dd10 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state34
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state34 x) (old34 y)) i v).trans
      (readValues (state34 i) (old34 v)).symm)
  phase := by decide +kernel

private def old35 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,4,6,7,5,3,1,8]
  invFun := ![0,7,1,6,2,5,3,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state35 (i : State) : State := Fin.ofNat 32 (entry 5 0xfebb8b4e91f6f99bcab07a1aa20cc17258b288e0 i.val)
private def core35 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9813576420 0xfedcba9843526170 (by decide +kernel) (by decide +kernel)
  old := old35
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2efd10 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state35
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state35 x) (old35 y)) i v).trans
      (readValues (state35 i) (old35 v)).symm)
  phase := by decide +kernel

private def old36 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,5,7,1,3,4,6,8]
  invFun := ![0,4,1,5,6,2,7,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state36 (i : State) : State := Fin.ofNat 32 (entry 5 0xbceb1fefb9f6b98b4a90384a36ade97218a208c0 i.val)
private def core36 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9864317520 0xfedcba9837265140 (by decide +kernel) (by decide +kernel)
  old := old36
  slot := fun u=>Fin.ofNat 8 (entry 3 0xd19f50 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state36
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state36 x) (old36 y)) i v).trans
      (readValues (state36 i) (old36 v)).symm)
  phase := by decide +kernel

private def old37 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,5,7,3,1,6,4,8]
  invFun := ![0,5,1,4,7,2,6,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state37 (i : State) : State := Fin.ofNat 32 (entry 5 0xf4f91b6e99beab8fcbb07058322cc93a0aa689e0 i.val)
private def core37 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9846137520 0xfedcba9836274150 (by decide +kernel) (by decide +kernel)
  old := old37
  slot := fun u=>Fin.ofNat 8 (entry 3 0x98bf50 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state37
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state37 x) (old37 y)) i v).trans
      (readValues (state37 i) (old37 v)).symm)
  phase := by decide +kernel

private def old38 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,5,7,4,6,1,3,8]
  invFun := ![0,6,1,7,4,2,5,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state38 (i : State) : State := Fin.ofNat 32 (entry 5 0xf6b98fefb9bceb1b4a907218a6ade9384a3208c0 i.val)
private def core38 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9831647520 0xfedcba9835247160 (by decide +kernel) (by decide +kernel)
  old := old38
  slot := fun u=>Fin.ofNat 8 (entry 3 0x674f50 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state38
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state38 x) (old38 y)) i v).trans
      (readValues (state38 i) (old38 v)).symm)
  phase := by decide +kernel

private def old39 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,5,7,6,4,3,1,8]
  invFun := ![0,7,1,6,5,2,4,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state39 (i : State) : State := Fin.ofNat 32 (entry 5 0xbeab8b6e99f4f91fcbb03a0aa22cc970583689e0 i.val)
private def core39 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9813467520 0xfedcba9834256170 (by decide +kernel) (by decide +kernel)
  old := old39
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2e6f50 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state39
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state39 x) (old39 y)) i v).trans
      (readValues (state39 i) (old39 v)).symm)
  phase := by decide +kernel

private def old40 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,6,4,1,3,7,5,8]
  invFun := ![0,4,1,5,3,7,2,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state40 (i : State) : State := Fin.ofNat 32 (entry 5 0xbeeb9fcfb1b6a98f4b903a4ab68de13208a609c0 i.val)
private def core40 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9857314620 0xfedcba9862735140 (by decide +kernel) (by decide +kernel)
  old := old40
  slot := fun u=>Fin.ofNat 8 (entry 3 0xbd9990 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state40
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state40 x) (old40 y)) i v).trans
      (readValues (state40 i) (old40 v)).symm)
  phase := by decide +kernel

private def old41 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,6,4,3,1,5,7,8]
  invFun := ![0,5,1,4,3,6,2,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state41 (i : State) : State := Fin.ofNat 32 (entry 5 0xb6e99f4f91beab8fcbb03248b60dc13a0aa689e0 i.val)
private def core41 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9875134620 0xfedcba9872634150 (by decide +kernel) (by decide +kernel)
  old := old41
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf4b990 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state41
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state41 x) (old41 y)) i v).trans
      (readValues (state41 i) (old41 v)).symm)
  phase := by decide +kernel

private def old42 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,6,4,5,7,3,1,8]
  invFun := ![0,7,1,6,3,4,2,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state42 (i : State) : State := Fin.ofNat 32 (entry 5 0xbeab8f4f91b6e99fcbb03a0aa60dc13248b689e0 i.val)
private def core42 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9813754620 0xfedcba9852436170 (by decide +kernel) (by decide +kernel)
  old := old42
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2fd990 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state42
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state42 x) (old42 y)) i v).trans
      (readValues (state42 i) (old42 v)).symm)
  phase := by decide +kernel

private def old43 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,6,4,7,5,1,3,8]
  invFun := ![0,6,1,7,3,5,2,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state43 (i : State) : State := Fin.ofNat 32 (entry 5 0xb6a98fcfb1beeb9f4b903208a68de13a4ab609c0 i.val)
private def core43 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9831574620 0xfedcba9842537160 (by decide +kernel) (by decide +kernel)
  old := old43
  slot := fun u=>Fin.ofNat 8 (entry 3 0x66f990 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state43
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state43 x) (old43 y)) i v).trans
      (readValues (state43 i) (old43 v)).symm)
  phase := by decide +kernel

private def old44 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,7,5,1,3,6,4,8]
  invFun := ![0,4,1,5,7,3,6,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state44 (i : State) : State := Fin.ofNat 32 (entry 5 0xfcfb1beeb9b6a98f4b90785a32ace93208a609c0 i.val)
private def core44 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9846315720 0xfedcba9826375140 (by decide +kernel) (by decide +kernel)
  old := old44
  slot := fun u=>Fin.ofNat 8 (entry 3 0x999bd0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state44
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state44 x) (old44 y)) i v).trans
      (readValues (state44 i) (old44 v)).symm)
  phase := by decide +kernel

private def old45 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,7,5,3,1,4,6,8]
  invFun := ![0,5,1,4,6,3,7,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state45 (i : State) : State := Fin.ofNat 32 (entry 5 0xb4e91f6f99febb8bcab03048362dc97a1aa288e0 i.val)
private def core45 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9864135720 0xfedcba9827364150 (by decide +kernel) (by decide +kernel)
  old := old45
  slot := fun u=>Fin.ofNat 8 (entry 3 0xd0bbd0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state45
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state45 x) (old45 y)) i v).trans
      (readValues (state45 i) (old45 v)).symm)
  phase := by decide +kernel

private def old46 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,7,5,4,6,3,1,8]
  invFun := ![0,7,1,6,4,3,5,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state46 (i : State) : State := Fin.ofNat 32 (entry 5 0xfebb8f6f99b4e91bcab07a1aa62dc930483288e0 i.val)
private def core46 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9813645720 0xfedcba9825346170 (by decide +kernel) (by decide +kernel)
  old := old46
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2f4bd0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state46
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state46 x) (old46 y)) i v).trans
      (readValues (state46 i) (old46 v)).symm)
  phase := by decide +kernel

private def old47 : Fin 9 ≃ Fin 9 where
  toFun := ![0,2,7,5,6,4,1,3,8]
  invFun := ![0,6,1,7,5,3,4,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state47 (i : State) : State := Fin.ofNat 32 (entry 5 0xb6a98beeb9fcfb1f4b903208a2ace9785a3609c0 i.val)
private def core47 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9831465720 0xfedcba9824357160 (by decide +kernel) (by decide +kernel)
  old := old47
  slot := fun u=>Fin.ofNat 8 (entry 3 0x666bd0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state47
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state47 x) (old47 y)) i v).trans
      (readValues (state47 i) (old47 v)).symm)
  phase := by decide +kernel

private def old48 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,1,2,4,7,5,6,8]
  invFun := ![0,2,3,1,4,6,7,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state48 (i : State) : State := Fin.ofNat 32 (entry 5 0xdff3df6b989de35b4a904bd6d629c809c65208c0 i.val)
private def core48 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9865742130 0xfedcba9857641320 (by decide +kernel) (by decide +kernel)
  old := old48
  slot := fun u=>Fin.ofNat 8 (entry 3 0xd7c458 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state48
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state48 x) (old48 y)) i v).trans
      (readValues (state48 i) (old48 v)).symm)
  phase := by decide +kernel

private def old49 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,1,2,5,6,4,7,8]
  invFun := ![0,2,3,1,6,4,5,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state49 (i : State) : State := Fin.ofNat 32 (entry 5 0x9de35f6b98dff3db4a9009c65629c84bd6d208c0 i.val)
private def core49 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9874652130 0xfedcba9875461320 (by decide +kernel) (by decide +kernel)
  old := old49
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf35458 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state49
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state49 x) (old49 y)) i v).trans
      (readValues (state49 i) (old49 v)).symm)
  phase := by decide +kernel

private def old50 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,1,2,6,5,7,4,8]
  invFun := ![0,2,3,1,7,5,4,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state50 (i : State) : State := Fin.ofNat 32 (entry 5 0xddf35b6a989fe3df4b9049d65228c80bc6d609c0 i.val)
private def core50 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9847562130 0xfedcba9864571320 (by decide +kernel) (by decide +kernel)
  old := old50
  slot := fun u=>Fin.ofNat 8 (entry 3 0x9ee458 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state50
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state50 x) (old50 y)) i v).trans
      (readValues (state50 i) (old50 v)).symm)
  phase := by decide +kernel

private def old51 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,1,2,7,4,6,5,8]
  invFun := ![0,2,3,1,5,7,6,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state51 (i : State) : State := Fin.ofNat 32 (entry 5 0x9fe3db6a98ddf35f4b900bc6d228c849d65609c0 i.val)
private def core51 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9856472130 0xfedcba9846751320 (by decide +kernel) (by decide +kernel)
  old := old51
  slot := fun u=>Fin.ofNat 8 (entry 3 0xba7458 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state51
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state51 x) (old51 y)) i v).trans
      (readValues (state51 i) (old51 v)).symm)
  phase := by decide +kernel

private def old52 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,2,1,4,7,6,5,8]
  invFun := ![0,3,2,1,4,7,6,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state52 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9ddeb38b5e959ca3073d8d5a92831c8518820 i.val)
private def core52 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9856741230 0xfedcba9856741230 (by decide +kernel) (by decide +kernel)
  old := old52
  slot := fun u=>Fin.ofNat 8 (entry 3 0xbbc298 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state52
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state52 x) (old52 y)) i v).trans
      (readValues (state52 i) (old52 v)).symm)
  phase := by decide +kernel

private def old53 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,2,1,5,6,7,4,8]
  invFun := ![0,3,2,1,7,4,5,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state53 (i : State) : State := Fin.ofNat 32 (entry 5 0xf5f959ea38b7e9ddcb3071d851a82833c8d58920 i.val)
private def core53 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9847651230 0xfedcba9865471230 (by decide +kernel) (by decide +kernel)
  old := old53
  slot := fun u=>Fin.ofNat 8 (entry 3 0x9f5298 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state53
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state53 x) (old53 y)) i v).trans
      (readValues (state53 i) (old53 v)).symm)
  phase := by decide +kernel

private def old54 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,2,1,6,5,4,7,8]
  invFun := ![0,3,2,1,6,5,4,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state54 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95deb38f7f9d9ca3031c855a92873d8d18820 i.val)
private def core54 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9874561230 0xfedcba9874561230 (by decide +kernel) (by decide +kernel)
  old := old54
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf2e298 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state54
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state54 x) (old54 y)) i v).trans
      (readValues (state54 i) (old54 v)).symm)
  phase := by decide +kernel

private def old55 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,2,1,7,4,5,6,8]
  invFun := ![0,3,2,1,5,6,7,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state55 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7e9d9ea38f5f95dcb3033c8d1a82871d8558920 i.val)
private def core55 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9865471230 0xfedcba9847651230 (by decide +kernel) (by decide +kernel)
  old := old55
  slot := fun u=>Fin.ofNat 8 (entry 3 0xd67298 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state55
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state55 x) (old55 y)) i v).trans
      (readValues (state55 i) (old55 v)).symm)
  phase := by decide +kernel

private def old56 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,4,7,1,2,5,6,8]
  invFun := ![0,4,5,1,2,6,7,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state56 (i : State) : State := Fin.ofNat 32 (entry 5 0xdff3d9de35f6b98b4a904bd6d194277218a208c0 i.val)
private def core56 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9865217430 0xfedcba9837621540 (by decide +kernel) (by decide +kernel)
  old := old56
  slot := fun u=>Fin.ofNat 8 (entry 3 0xd51f18 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state56
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state56 x) (old56 y)) i v).trans
      (readValues (state56 i) (old56 v)).symm)
  phase := by decide +kernel

private def old57 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,4,7,2,1,6,5,8]
  invFun := ![0,5,4,1,2,7,6,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state57 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9db5e95deb389ca3073d8d214c74a16a18820 i.val)
private def core57 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9856127430 0xfedcba9836721450 (by decide +kernel) (by decide +kernel)
  old := old57
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb8af18 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state57
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state57 x) (old57 y)) i v).trans
      (readValues (state57 i) (old57 v)).symm)
  phase := by decide +kernel

private def old58 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,4,7,5,6,1,2,8]
  invFun := ![0,6,7,1,2,4,5,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state58 (i : State) : State := Fin.ofNat 32 (entry 5 0xf6b989de35dff3db4a907218a194274bd6d208c0 i.val)
private def core58 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9821657430 0xfedcba9835421760 (by decide +kernel) (by decide +kernel)
  old := old58
  slot := fun u=>Fin.ofNat 8 (entry 3 0x475f18 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state58
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state58 x) (old58 y)) i v).trans
      (readValues (state58 i) (old58 v)).symm)
  phase := by decide +kernel

private def old59 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,4,7,6,5,2,1,8]
  invFun := ![0,7,6,1,2,5,4,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state59 (i : State) : State := Fin.ofNat 32 (entry 5 0xdeb38b5e95f7f9d9ca304a16a214c773d8d18820 i.val)
private def core59 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9812567430 0xfedcba9834521670 (by decide +kernel) (by decide +kernel)
  old := old59
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2aef18 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state59
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state59 x) (old59 y)) i v).trans
      (readValues (state59 i) (old59 v)).symm)
  phase := by decide +kernel

private def old60 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,5,6,1,2,4,7,8]
  invFun := ![0,4,5,1,6,2,3,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state60 (i : State) : State := Fin.ofNat 32 (entry 5 0x9de35dff3df6b98b4a9009c655b52f7218a208c0 i.val)
private def core60 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9874216530 0xfedcba9873261540 (by decide +kernel) (by decide +kernel)
  old := old60
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf11d58 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state60
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state60 x) (old60 y)) i v).trans
      (readValues (state60 i) (old60 v)).symm)
  phase := by decide +kernel

private def old61 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,5,6,2,1,7,4,8]
  invFun := ![0,5,4,1,7,2,3,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state61 (i : State) : State := Fin.ofNat 32 (entry 5 0xf5f95b7e9d9ea38dcb3071d85234cf0a06a58920 i.val)
private def core61 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9847126530 0xfedcba9863271450 (by decide +kernel) (by decide +kernel)
  old := old61
  slot := fun u=>Fin.ofNat 8 (entry 3 0x9cad58 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state61
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state61 x) (old61 y)) i v).trans
      (readValues (state61 i) (old61 v)).symm)
  phase := by decide +kernel

private def old62 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,5,6,4,7,1,2,8]
  invFun := ![0,6,7,1,4,2,3,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state62 (i : State) : State := Fin.ofNat 32 (entry 5 0xf6b98dff3d9de35b4a907218a5b52f09c65208c0 i.val)
private def core62 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9821746530 0xfedcba9853241760 (by decide +kernel) (by decide +kernel)
  old := old62
  slot := fun u=>Fin.ofNat 8 (entry 3 0x47cd58 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state62
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state62 x) (old62 y)) i v).trans
      (readValues (state62 i) (old62 v)).symm)
  phase := by decide +kernel

private def old63 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,5,6,7,4,2,1,8]
  invFun := ![0,7,6,1,5,2,3,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state63 (i : State) : State := Fin.ofNat 32 (entry 5 0x9ea38b7e9df5f95dcb300a06a234cf71d8558920 i.val)
private def core63 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9812476530 0xfedcba9843251670 (by decide +kernel) (by decide +kernel)
  old := old63
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2a7d58 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state63
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state63 x) (old63 y)) i v).trans
      (readValues (state63 i) (old63 v)).symm)
  phase := by decide +kernel

private def old64 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,6,5,1,2,7,4,8]
  invFun := ![0,4,5,1,7,3,2,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state64 (i : State) : State := Fin.ofNat 32 (entry 5 0xddf359fe3db6a98f4b9049d651b42f3208a609c0 i.val)
private def core64 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9847215630 0xfedcba9862371540 (by decide +kernel) (by decide +kernel)
  old := old64
  slot := fun u=>Fin.ofNat 8 (entry 3 0x9d1b98 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state64
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state64 x) (old64 y)) i v).trans
      (readValues (state64 i) (old64 v)).symm)
  phase := by decide +kernel

private def old65 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,6,5,2,1,4,7,8]
  invFun := ![0,5,4,1,6,3,2,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state65 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95f7f9ddeb389ca3031c85635cf4a16a18820 i.val)
private def core65 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9874125630 0xfedcba9872361450 (by decide +kernel) (by decide +kernel)
  old := old65
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf0ab98 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state65
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state65 x) (old65 y)) i v).trans
      (readValues (state65 i) (old65 v)).symm)
  phase := by decide +kernel

private def old66 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,6,5,4,7,2,1,8]
  invFun := ![0,7,6,1,4,3,2,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state66 (i : State) : State := Fin.ofNat 32 (entry 5 0xdeb38f7f9db5e959ca304a16a635cf31c8518820 i.val)
private def core66 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9812745630 0xfedcba9852341670 (by decide +kernel) (by decide +kernel)
  old := old66
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2bcb98 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state66
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state66 x) (old66 y)) i v).trans
      (readValues (state66 i) (old66 v)).symm)
  phase := by decide +kernel

private def old67 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,6,5,7,4,1,2,8]
  invFun := ![0,6,7,1,5,3,2,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state67 (i : State) : State := Fin.ofNat 32 (entry 5 0xb6a989fe3dddf35f4b903208a1b42f49d65609c0 i.val)
private def core67 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9821475630 0xfedcba9842351760 (by decide +kernel) (by decide +kernel)
  old := old67
  slot := fun u=>Fin.ofNat 8 (entry 3 0x467b98 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state67
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state67 x) (old67 y)) i v).trans
      (readValues (state67 i) (old67 v)).symm)
  phase := by decide +kernel

private def old68 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,7,4,1,2,6,5,8]
  invFun := ![0,4,5,1,3,7,6,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state68 (i : State) : State := Fin.ofNat 32 (entry 5 0x9fe3dddf35b6a98f4b900bc6d595273208a609c0 i.val)
private def core68 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9856214730 0xfedcba9826731540 (by decide +kernel) (by decide +kernel)
  old := old68
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb919d8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state68
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state68 x) (old68 y)) i v).trans
      (readValues (state68 i) (old68 v)).symm)
  phase := by decide +kernel

private def old69 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,7,4,2,1,5,6,8]
  invFun := ![0,5,4,1,3,6,7,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state69 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7e9df5f959ea38dcb3033c8d615c70a06a58920 i.val)
private def core69 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9865124730 0xfedcba9827631450 (by decide +kernel) (by decide +kernel)
  old := old69
  slot := fun u=>Fin.ofNat 8 (entry 3 0xd4a9d8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state69
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state69 x) (old69 y)) i v).trans
      (readValues (state69 i) (old69 v)).symm)
  phase := by decide +kernel

private def old70 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,7,4,5,6,2,1,8]
  invFun := ![0,7,6,1,3,4,5,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state70 (i : State) : State := Fin.ofNat 32 (entry 5 0x9ea38f5f95b7e9ddcb300a06a615c733c8d58920 i.val)
private def core70 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9812654730 0xfedcba9825431670 (by decide +kernel) (by decide +kernel)
  old := old70
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2b59d8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state70
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state70 x) (old70 y)) i v).trans
      (readValues (state70 i) (old70 v)).symm)
  phase := by decide +kernel

private def old71 : Fin 9 ≃ Fin 9 where
  toFun := ![0,3,7,4,6,5,1,2,8]
  invFun := ![0,6,7,1,3,5,4,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state71 (i : State) : State := Fin.ofNat 32 (entry 5 0xb6a98ddf359fe3df4b903208a595270bc6d609c0 i.val)
private def core71 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9821564730 0xfedcba9824531760 (by decide +kernel) (by decide +kernel)
  old := old71
  slot := fun u=>Fin.ofNat 8 (entry 3 0x46e9d8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state71
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state71 x) (old71 y)) i v).trans
      (readValues (state71 i) (old71 v)).symm)
  phase := by decide +kernel

private def old72 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,1,5,2,6,3,7,8]
  invFun := ![0,2,4,6,1,3,5,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state72 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdfb5f5b94dcf31d4b1079da5611c64856350900 i.val)
private def core72 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9873625140 0xfedcba9875316420 (by decide +kernel) (by decide +kernel)
  old := old72
  slot := fun u=>Fin.ofNat 8 (entry 3 0xef2a60 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state72
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state72 x) (old72 y)) i v).trans
      (readValues (state72 i) (old72 v)).symm)
  phase := by decide +kernel

private def old73 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,1,5,3,7,2,6,8]
  invFun := ![0,2,6,4,1,3,7,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state73 (i : State) : State := Fin.ofNat 32 (entry 5 0xdcf31f5b94fdfb5d4b1048563611c679da550900 i.val)
private def core73 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9862735140 0xfedcba9857314620 (by decide +kernel) (by decide +kernel)
  old := old73
  slot := fun u=>Fin.ofNat 8 (entry 3 0xcbba60 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state73
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state73 x) (old73 y)) i v).trans
      (readValues (state73 i) (old73 v)).symm)
  phase := by decide +kernel

private def old74 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,1,5,6,2,7,3,8]
  invFun := ![0,2,5,7,1,3,4,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state74 (i : State) : State := Fin.ofNat 32 (entry 5 0xddf35d5b14fcfb1f4b9049d6551106785a3609c0 i.val)
private def core74 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9837265140 0xfedcba9864317520 (by decide +kernel) (by decide +kernel)
  old := old74
  slot := fun u=>Fin.ofNat 8 (entry 3 0x7d6a60 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state74
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state74 x) (old74 y)) i v).trans
      (readValues (state74 i) (old74 v)).symm)
  phase := by decide +kernel

private def old75 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,1,5,7,3,6,2,8]
  invFun := ![0,2,7,5,1,3,6,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state75 (i : State) : State := Fin.ofNat 32 (entry 5 0xfcfb1d5b14ddf35f4b90785a35110649d65609c0 i.val)
private def core75 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9826375140 0xfedcba9846315720 (by decide +kernel) (by decide +kernel)
  old := old75
  slot := fun u=>Fin.ofNat 8 (entry 3 0x59fa60 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state75
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state75 x) (old75 y)) i v).trans
      (readValues (state75 i) (old75 v)).symm)
  phase := by decide +kernel

private def old76 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,2,6,1,5,3,7,8]
  invFun := ![0,4,2,6,1,5,3,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state76 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdfb5dcf31f5b94d4b1079da558d217198450900 i.val)
private def core76 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9873516240 0xfedcba9873516240 (by decide +kernel) (by decide +kernel)
  old := old76
  slot := fun u=>Fin.ofNat 8 (entry 3 0xee9ca0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state76
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state76 x) (old76 y)) i v).trans
      (readValues (state76 i) (old76 v)).symm)
  phase := by decide +kernel

private def old77 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,2,6,3,7,1,5,8]
  invFun := ![0,6,2,4,1,7,3,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state77 (i : State) : State := Fin.ofNat 32 (entry 5 0xf5b94dcf31fdfb5d4b107198458d2179da550900 i.val)
private def core77 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9851736240 0xfedcba9853714260 (by decide +kernel) (by decide +kernel)
  old := old77
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa7bca0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state77
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state77 x) (old77 y)) i v).trans
      (readValues (state77 i) (old77 v)).symm)
  phase := by decide +kernel

private def old78 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,2,6,5,1,7,3,8]
  invFun := ![0,5,2,7,1,4,3,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state78 (i : State) : State := Fin.ofNat 32 (entry 5 0xf5f95d4f11fdbb4dcb3071d8550d01799a458920 i.val)
private def core78 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9837156240 0xfedcba9863417250 (by decide +kernel) (by decide +kernel)
  old := old78
  slot := fun u=>Fin.ofNat 8 (entry 3 0x7cdca0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state78
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state78 x) (old78 y)) i v).trans
      (readValues (state78 i) (old78 v)).symm)
  phase := by decide +kernel

private def old79 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,2,6,7,3,5,1,8]
  invFun := ![0,7,2,5,1,6,3,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state79 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdbb4d4f11f5f95dcb30799a450d0171d8558920 i.val)
private def core79 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9815376240 0xfedcba9843615270 (by decide +kernel) (by decide +kernel)
  old := old79
  slot := fun u=>Fin.ofNat 8 (entry 3 0x35fca0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state79
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state79 x) (old79 y)) i v).trans
      (readValues (state79 i) (old79 v)).symm)
  phase := by decide +kernel

private def old80 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,3,7,1,5,2,6,8]
  invFun := ![0,4,6,2,1,5,7,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state80 (i : State) : State := Fin.ofNat 32 (entry 5 0xdcf31fdfb5f5b94d4b1048563695e77198450900 i.val)
private def core80 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9862517340 0xfedcba9837512640 (by decide +kernel) (by decide +kernel)
  old := old80
  slot := fun u=>Fin.ofNat 8 (entry 3 0xca9ee0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state80
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state80 x) (old80 y)) i v).trans
      (readValues (state80 i) (old80 v)).symm)
  phase := by decide +kernel

private def old81 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,3,7,2,6,1,5,8]
  invFun := ![0,6,4,2,1,7,5,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state81 (i : State) : State := Fin.ofNat 32 (entry 5 0xf5b94fdfb5dcf31d4b1071984695e74856350900 i.val)
private def core81 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9851627340 0xfedcba9835712460 (by decide +kernel) (by decide +kernel)
  old := old81
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa72ee0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state81
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state81 x) (old81 y)) i v).trans
      (readValues (state81 i) (old81 v)).symm)
  phase := by decide +kernel

private def old82 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,3,7,5,1,6,2,8]
  invFun := ![0,5,7,2,1,4,6,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state82 (i : State) : State := Fin.ofNat 32 (entry 5 0xf4f91d5f15ddb34fcbb0705835150749964689e0 i.val)
private def core82 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9826157340 0xfedcba9836412750 (by decide +kernel) (by decide +kernel)
  old := old82
  slot := fun u=>Fin.ofNat 8 (entry 3 0x58dee0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state82
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state82 x) (old82 y)) i v).trans
      (readValues (state82 i) (old82 v)).symm)
  phase := by decide +kernel

private def old83 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,3,7,6,2,5,1,8]
  invFun := ![0,7,5,2,1,6,4,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state83 (i : State) : State := Fin.ofNat 32 (entry 5 0xddb34d5f15f4f91fcbb0499645150770583689e0 i.val)
private def core83 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9815267340 0xfedcba9834612570 (by decide +kernel) (by decide +kernel)
  old := old83
  slot := fun u=>Fin.ofNat 8 (entry 3 0x356ee0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state83
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state83 x) (old83 y)) i v).trans
      (readValues (state83 i) (old83 v)).symm)
  phase := by decide +kernel

private def old84 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,5,1,2,6,7,3,8]
  invFun := ![0,3,4,7,1,2,5,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state84 (i : State) : State := Fin.ofNat 32 (entry 5 0xf5f95fdbb4d4f11dcb3071d85691e64054358920 i.val)
private def core84 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9837621540 0xfedcba9865217430 (by decide +kernel) (by decide +kernel)
  old := old84
  slot := fun u=>Fin.ofNat 8 (entry 3 0x7f2360 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state84
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state84 x) (old84 y)) i v).trans
      (readValues (state84 i) (old84 v)).symm)
  phase := by decide +kernel

private def old85 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,5,1,3,7,6,2,8]
  invFun := ![0,3,7,4,1,2,6,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state85 (i : State) : State := Fin.ofNat 32 (entry 5 0xf4f91ddb34d5f15fcbb0705835912641d45689e0 i.val)
private def core85 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9826731540 0xfedcba9856214730 (by decide +kernel) (by decide +kernel)
  old := old85
  slot := fun u=>Fin.ofNat 8 (entry 3 0x5bb360 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state85
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state85 x) (old85 y)) i v).trans
      (readValues (state85 i) (old85 v)).symm)
  phase := by decide +kernel

private def old86 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,5,1,6,2,3,7,8]
  invFun := ![0,3,5,6,1,2,4,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state86 (i : State) : State := Fin.ofNat 32 (entry 5 0xd5f15ddb34f4f91fcbb041d455912670583689e0 i.val)
private def core86 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9873261540 0xfedcba9874216530 (by decide +kernel) (by decide +kernel)
  old := old86
  slot := fun u=>Fin.ofNat 8 (entry 3 0xed6360 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state86
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state86 x) (old86 y)) i v).trans
      (readValues (state86 i) (old86 v)).symm)
  phase := by decide +kernel

private def old87 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,5,1,7,3,2,6,8]
  invFun := ![0,3,6,5,1,2,7,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state87 (i : State) : State := Fin.ofNat 32 (entry 5 0xd4f11fdbb4f5f95dcb3040543691e671d8558920 i.val)
private def core87 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9862371540 0xfedcba9847215630 (by decide +kernel) (by decide +kernel)
  old := old87
  slot := fun u=>Fin.ofNat 8 (entry 3 0xc9f360 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state87
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state87 x) (old87 y)) i v).trans
      (readValues (state87 i) (old87 v)).symm)
  phase := by decide +kernel

private def old88 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,6,2,1,5,7,3,8]
  invFun := ![0,4,3,7,1,5,2,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state88 (i : State) : State := Fin.ofNat 32 (entry 5 0xddf35fcfb1d5b14f4b9049d6568de141944609c0 i.val)
private def core88 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9837512640 0xfedcba9862517340 (by decide +kernel) (by decide +kernel)
  old := old88
  slot := fun u=>Fin.ofNat 8 (entry 3 0x7e95a0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state88
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state88 x) (old88 y)) i v).trans
      (readValues (state88 i) (old88 v)).symm)
  phase := by decide +kernel

private def old89 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,6,2,3,7,5,1,8]
  invFun := ![0,7,3,4,1,6,2,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state89 (i : State) : State := Fin.ofNat 32 (entry 5 0xddb34f4f91d5f15fcbb04996460dc141d45689e0 i.val)
private def core89 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9815732640 0xfedcba9852614370 (by decide +kernel) (by decide +kernel)
  old := old89
  slot := fun u=>Fin.ofNat 8 (entry 3 0x37b5a0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state89
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state89 x) (old89 y)) i v).trans
      (readValues (state89 i) (old89 v)).symm)
  phase := by decide +kernel

private def old90 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,6,2,5,1,3,7,8]
  invFun := ![0,5,3,6,1,4,2,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state90 (i : State) : State := Fin.ofNat 32 (entry 5 0xd5f15f4f91ddb34fcbb041d4560dc149964689e0 i.val)
private def core90 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9873152640 0xfedcba9872416350 (by decide +kernel) (by decide +kernel)
  old := old90
  slot := fun u=>Fin.ofNat 8 (entry 3 0xecd5a0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state90
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state90 x) (old90 y)) i v).trans
      (readValues (state90 i) (old90 v)).symm)
  phase := by decide +kernel

private def old91 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,6,2,7,3,1,5,8]
  invFun := ![0,6,3,5,1,7,2,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state91 (i : State) : State := Fin.ofNat 32 (entry 5 0xd5b14fcfb1ddf35f4b904194468de149d65609c0 i.val)
private def core91 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9851372640 0xfedcba9842715360 (by decide +kernel) (by decide +kernel)
  old := old91
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa5f5a0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state91
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state91 x) (old91 y)) i v).trans
      (readValues (state91 i) (old91 v)).symm)
  phase := by decide +kernel

private def old92 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,7,3,1,5,6,2,8]
  invFun := ![0,4,7,3,1,5,6,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state92 (i : State) : State := Fin.ofNat 32 (entry 5 0xfcfb1ddf35d5b14f4b90785a35952741944609c0 i.val)
private def core92 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9826513740 0xfedcba9826513740 (by decide +kernel) (by decide +kernel)
  old := old92
  slot := fun u=>Fin.ofNat 8 (entry 3 0x5a97e0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state92
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state92 x) (old92 y)) i v).trans
      (readValues (state92 i) (old92 v)).symm)
  phase := by decide +kernel

private def old93 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,7,3,2,6,5,1,8]
  invFun := ![0,7,4,3,1,6,5,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state93 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdbb4f5f95d4f11dcb30799a4615c74054358920 i.val)
private def core93 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9815623740 0xfedcba9825613470 (by decide +kernel) (by decide +kernel)
  old := old93
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3727e0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state93
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state93 x) (old93 y)) i v).trans
      (readValues (state93 i) (old93 v)).symm)
  phase := by decide +kernel

private def old94 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,7,3,5,1,2,6,8]
  invFun := ![0,5,6,3,1,4,7,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state94 (i : State) : State := Fin.ofNat 32 (entry 5 0xd4f11f5f95fdbb4dcb3040543615c7799a458920 i.val)
private def core94 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9862153740 0xfedcba9827413650 (by decide +kernel) (by decide +kernel)
  old := old94
  slot := fun u=>Fin.ofNat 8 (entry 3 0xc8d7e0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state94
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state94 x) (old94 y)) i v).trans
      (readValues (state94 i) (old94 v)).symm)
  phase := by decide +kernel

private def old95 : Fin 9 ≃ Fin 9 where
  toFun := ![0,4,7,3,6,2,1,5,8]
  invFun := ![0,6,5,3,1,7,4,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state95 (i : State) : State := Fin.ofNat 32 (entry 5 0xd5b14ddf35fcfb1f4b904194459527785a3609c0 i.val)
private def core95 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9851263740 0xfedcba9824713560 (by decide +kernel) (by decide +kernel)
  old := old95
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa567e0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state95
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state95 x) (old95 y)) i v).trans
      (readValues (state95 i) (old95 v)).symm)
  phase := by decide +kernel

private def old96 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,1,4,2,7,3,6,8]
  invFun := ![0,2,4,6,3,1,7,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state96 (i : State) : State := Fin.ofNat 32 (entry 5 0xbfebdf5b949ee39d4b103bcad611c60a46b50900 i.val)
private def core96 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9863724150 0xfedcba9857136420 (by decide +kernel) (by decide +kernel)
  old := old96
  slot := fun u=>Fin.ofNat 8 (entry 3 0xcfa868 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state96
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state96 x) (old96 y)) i v).trans
      (readValues (state96 i) (old96 v)).symm)
  phase := by decide +kernel

private def old97 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,1,4,3,6,2,7,8]
  invFun := ![0,2,6,4,3,1,5,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state97 (i : State) : State := Fin.ofNat 32 (entry 5 0x9ee39f5b94bfebdd4b100a46b611c63bcad50900 i.val)
private def core97 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9872634150 0xfedcba9875134620 (by decide +kernel) (by decide +kernel)
  old := old97
  slot := fun u=>Fin.ofNat 8 (entry 3 0xeb3868 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state97
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state97 x) (old97 y)) i v).trans
      (readValues (state97 i) (old97 v)).symm)
  phase := by decide +kernel

private def old98 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,1,4,6,3,7,2,8]
  invFun := ![0,2,7,5,3,1,4,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state98 (i : State) : State := Fin.ofNat 32 (entry 5 0xbeeb9d5b149fe3df4b903a4ab511060bc6d609c0 i.val)
private def core98 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9827364150 0xfedcba9864135720 (by decide +kernel) (by decide +kernel)
  old := old98
  slot := fun u=>Fin.ofNat 8 (entry 3 0x5de868 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state98
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state98 x) (old98 y)) i v).trans
      (readValues (state98 i) (old98 v)).symm)
  phase := by decide +kernel

private def old99 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,1,4,7,2,6,3,8]
  invFun := ![0,2,5,7,3,1,6,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state99 (i : State) : State := Fin.ofNat 32 (entry 5 0x9fe3dd5b14beeb9f4b900bc6d511063a4ab609c0 i.val)
private def core99 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9836274150 0xfedcba9846137520 (by decide +kernel) (by decide +kernel)
  old := old99
  slot := fun u=>Fin.ofNat 8 (entry 3 0x797868 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state99
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state99 x) (old99 y)) i v).trans
      (readValues (state99 i) (old99 v)).symm)
  phase := by decide +kernel

private def old100 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,2,7,1,4,3,6,8]
  invFun := ![0,4,2,6,5,1,7,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state100 (i : State) : State := Fin.ofNat 32 (entry 5 0xbfebd9ee39f5b94d4b103bcad1ac297198450900 i.val)
private def core100 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9863417250 0xfedcba9837156240 (by decide +kernel) (by decide +kernel)
  old := old100
  slot := fun u=>Fin.ofNat 8 (entry 3 0xce1ea8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state100
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state100 x) (old100 y)) i v).trans
      (readValues (state100 i) (old100 v)).symm)
  phase := by decide +kernel

private def old101 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,2,7,3,6,1,4,8]
  invFun := ![0,6,2,4,7,1,5,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state101 (i : State) : State := Fin.ofNat 32 (entry 5 0xf5b949ee39bfebdd4b10719841ac293bcad50900 i.val)
private def core101 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9841637250 0xfedcba9835174260 (by decide +kernel) (by decide +kernel)
  old := old101
  slot := fun u=>Fin.ofNat 8 (entry 3 0x873ea8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state101
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state101 x) (old101 y)) i v).trans
      (readValues (state101 i) (old101 v)).symm)
  phase := by decide +kernel

private def old102 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,2,7,4,1,6,3,8]
  invFun := ![0,5,2,7,4,1,6,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state102 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9dd6f19bdab49ca3073d8d52d09398a418820 i.val)
private def core102 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9836147250 0xfedcba9836147250 (by decide +kernel) (by decide +kernel)
  old := old102
  slot := fun u=>Fin.ofNat 8 (entry 3 0x78cea8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state102
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state102 x) (old102 y)) i v).trans
      (readValues (state102 i) (old102 v)).symm)
  phase := by decide +kernel

private def old103 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,2,7,6,3,4,1,8]
  invFun := ![0,7,2,5,6,1,4,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state103 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4d6f19f7f9d9ca30398a452d0973d8d18820 i.val)
private def core103 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9814367250 0xfedcba9834165270 (by decide +kernel) (by decide +kernel)
  old := old103
  slot := fun u=>Fin.ofNat 8 (entry 3 0x31eea8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state103
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state103 x) (old103 y)) i v).trans
      (readValues (state103 i) (old103 v)).symm)
  phase := by decide +kernel

private def old104 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,3,6,1,4,2,7,8]
  invFun := ![0,4,6,2,5,1,3,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state104 (i : State) : State := Fin.ofNat 32 (entry 5 0x9ee39bfebdf5b94d4b100a46b2b4ef7198450900 i.val)
private def core104 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9872416350 0xfedcba9873152640 (by decide +kernel) (by decide +kernel)
  old := old104
  slot := fun u=>Fin.ofNat 8 (entry 3 0xea1ce8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state104
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state104 x) (old104 y)) i v).trans
      (readValues (state104 i) (old104 v)).symm)
  phase := by decide +kernel

private def old105 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,3,6,2,7,1,4,8]
  invFun := ![0,6,4,2,7,1,3,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state105 (i : State) : State := Fin.ofNat 32 (entry 5 0xf5b94bfebd9ee39d4b10719842b4ef0a46b50900 i.val)
private def core105 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9841726350 0xfedcba9853172460 (by decide +kernel) (by decide +kernel)
  old := old105
  slot := fun u=>Fin.ofNat 8 (entry 3 0x87ace8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state105
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state105 x) (old105 y)) i v).trans
      (readValues (state105 i) (old105 v)).symm)
  phase := by decide +kernel

private def old106 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,3,6,4,1,7,2,8]
  invFun := ![0,5,7,2,4,1,3,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state106 (i : State) : State := Fin.ofNat 32 (entry 5 0xf6f99d7f1d9da34bcab07258b5350f09864288e0 i.val)
private def core106 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9827146350 0xfedcba9863142750 (by decide +kernel) (by decide +kernel)
  old := old106
  slot := fun u=>Fin.ofNat 8 (entry 3 0x5ccce8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state106
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state106 x) (old106 y)) i v).trans
      (readValues (state106 i) (old106 v)).symm)
  phase := by decide +kernel

private def old107 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,3,6,7,2,4,1,8]
  invFun := ![0,7,5,2,6,1,3,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state107 (i : State) : State := Fin.ofNat 32 (entry 5 0x9da34d7f1df6f99bcab0098645350f7258b288e0 i.val)
private def core107 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9814276350 0xfedcba9843162570 (by decide +kernel) (by decide +kernel)
  old := old107
  slot := fun u=>Fin.ofNat 8 (entry 3 0x317ce8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state107
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state107 x) (old107 y)) i v).trans
      (readValues (state107 i) (old107 v)).symm)
  phase := by decide +kernel

private def old108 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,4,1,2,7,6,3,8]
  invFun := ![0,3,4,7,2,1,6,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state108 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9dbdab4d6f199ca3073d8d290e64254b18820 i.val)
private def core108 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9836721450 0xfedcba9856127430 (by decide +kernel) (by decide +kernel)
  old := old108
  slot := fun u=>Fin.ofNat 8 (entry 3 0x7ba328 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state108
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state108 x) (old108 y)) i v).trans
      (readValues (state108 i) (old108 v)).symm)
  phase := by decide +kernel

private def old109 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,4,1,3,6,7,2,8]
  invFun := ![0,3,7,4,2,1,5,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state109 (i : State) : State := Fin.ofNat 32 (entry 5 0xf6f999da34d7f1dbcab07258b1902643d4d288e0 i.val)
private def core109 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9827631450 0xfedcba9865124730 (by decide +kernel) (by decide +kernel)
  old := old109
  slot := fun u=>Fin.ofNat 8 (entry 3 0x5f3328 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state109
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state109 x) (old109 y)) i v).trans
      (readValues (state109 i) (old109 v)).symm)
  phase := by decide +kernel

private def old110 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,4,1,6,3,2,7,8]
  invFun := ![0,3,6,5,2,1,4,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state110 (i : State) : State := Fin.ofNat 32 (entry 5 0xd6f19bdab4f7f9d9ca304254b290e673d8d18820 i.val)
private def core110 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9872361450 0xfedcba9874125630 (by decide +kernel) (by decide +kernel)
  old := old110
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe9e328 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state110
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state110 x) (old110 y)) i v).trans
      (readValues (state110 i) (old110 v)).symm)
  phase := by decide +kernel

private def old111 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,4,1,7,2,3,6,8]
  invFun := ![0,3,5,6,2,1,7,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state111 (i : State) : State := Fin.ofNat 32 (entry 5 0xd7f1d9da34f6f99bcab043d4d190267258b288e0 i.val)
private def core111 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9863271450 0xfedcba9847126530 (by decide +kernel) (by decide +kernel)
  old := old111
  slot := fun u=>Fin.ofNat 8 (entry 3 0xcd7328 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state111
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state111 x) (old111 y)) i v).trans
      (readValues (state111 i) (old111 v)).symm)
  phase := by decide +kernel

private def old112 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,6,3,1,4,7,2,8]
  invFun := ![0,4,7,3,5,1,2,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state112 (i : State) : State := Fin.ofNat 32 (entry 5 0xbeeb99fe3dd5b14f4b903a4ab1b42f41944609c0 i.val)
private def core112 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9827413650 0xfedcba9862153740 (by decide +kernel) (by decide +kernel)
  old := old112
  slot := fun u=>Fin.ofNat 8 (entry 3 0x5e17a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state112
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state112 x) (old112 y)) i v).trans
      (readValues (state112 i) (old112 v)).symm)
  phase := by decide +kernel

private def old113 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,6,3,2,7,4,1,8]
  invFun := ![0,7,4,3,6,1,2,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state113 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4f7f9dd6f199ca30398a4635cf4254b18820 i.val)
private def core113 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9814723650 0xfedcba9852163470 (by decide +kernel) (by decide +kernel)
  old := old113
  slot := fun u=>Fin.ofNat 8 (entry 3 0x33a7a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state113
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state113 x) (old113 y)) i v).trans
      (readValues (state113 i) (old113 v)).symm)
  phase := by decide +kernel

private def old114 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,6,3,4,1,2,7,8]
  invFun := ![0,5,6,3,4,1,2,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state114 (i : State) : State := Fin.ofNat 32 (entry 5 0xd6f19f7f9dbdab49ca304254b635cf398a418820 i.val)
private def core114 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9872143650 0xfedcba9872143650 (by decide +kernel) (by decide +kernel)
  old := old114
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe8c7a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state114
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state114 x) (old114 y)) i v).trans
      (readValues (state114 i) (old114 v)).symm)
  phase := by decide +kernel

private def old115 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,6,3,7,2,1,4,8]
  invFun := ![0,6,5,3,7,1,2,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state115 (i : State) : State := Fin.ofNat 32 (entry 5 0xd5b149fe3dbeeb9f4b90419441b42f3a4ab609c0 i.val)
private def core115 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9841273650 0xfedcba9842173560 (by decide +kernel) (by decide +kernel)
  old := old115
  slot := fun u=>Fin.ofNat 8 (entry 3 0x8577a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state115
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state115 x) (old115 y)) i v).trans
      (readValues (state115 i) (old115 v)).symm)
  phase := by decide +kernel

private def old116 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,7,2,1,4,6,3,8]
  invFun := ![0,4,3,7,5,1,6,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state116 (i : State) : State := Fin.ofNat 32 (entry 5 0x9fe3dbeeb9d5b14f4b900bc6d2ace941944609c0 i.val)
private def core116 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9836412750 0xfedcba9826157340 (by decide +kernel) (by decide +kernel)
  old := old116
  slot := fun u=>Fin.ofNat 8 (entry 3 0x7a15e8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state116
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state116 x) (old116 y)) i v).trans
      (readValues (state116 i) (old116 v)).symm)
  phase := by decide +kernel

private def old117 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,7,2,3,6,4,1,8]
  invFun := ![0,7,3,4,6,1,5,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state117 (i : State) : State := Fin.ofNat 32 (entry 5 0x9da34f6f99d7f1dbcab00986462dc943d4d288e0 i.val)
private def core117 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9814632750 0xfedcba9825164370 (by decide +kernel) (by decide +kernel)
  old := old117
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3335e8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state117
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state117 x) (old117 y)) i v).trans
      (readValues (state117 i) (old117 v)).symm)
  phase := by decide +kernel

private def old118 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,7,2,4,1,3,6,8]
  invFun := ![0,5,3,6,4,1,7,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state118 (i : State) : State := Fin.ofNat 32 (entry 5 0xd7f1df6f999da34bcab043d4d62dc909864288e0 i.val)
private def core118 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9863142750 0xfedcba9827146350 (by decide +kernel) (by decide +kernel)
  old := old118
  slot := fun u=>Fin.ofNat 8 (entry 3 0xccc5e8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state118
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state118 x) (old118 y)) i v).trans
      (readValues (state118 i) (old118 v)).symm)
  phase := by decide +kernel

private def old119 : Fin 9 ≃ Fin 9 where
  toFun := ![0,5,7,2,6,3,1,4,8]
  invFun := ![0,6,3,5,7,1,4,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state119 (i : State) : State := Fin.ofNat 32 (entry 5 0xd5b14beeb99fe3df4b90419442ace90bc6d609c0 i.val)
private def core119 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9841362750 0xfedcba9824175360 (by decide +kernel) (by decide +kernel)
  old := old119
  slot := fun u=>Fin.ofNat 8 (entry 3 0x85e5e8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state119
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state119 x) (old119 y)) i v).trans
      (readValues (state119 i) (old119 v)).symm)
  phase := by decide +kernel

private def old120 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,1,7,2,4,3,5,8]
  invFun := ![0,2,4,6,5,7,1,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state120 (i : State) : State := Fin.ofNat 32 (entry 5 0xbfebdb7a9cdcf31d4b103bcad230ce4856350900 i.val)
private def core120 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9853427160 0xfedcba9831756420 (by decide +kernel) (by decide +kernel)
  old := old120
  slot := fun u=>Fin.ofNat 8 (entry 3 0xae2e70 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state120
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state120 x) (old120 y)) i v).trans
      (readValues (state120 i) (old120 v)).symm)
  phase := by decide +kernel

private def old121 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,1,7,3,5,2,4,8]
  invFun := ![0,2,6,4,7,5,1,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state121 (i : State) : State := Fin.ofNat 32 (entry 5 0xdcf31b7a9cbfebdd4b1048563230ce3bcad50900 i.val)
private def core121 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9842537160 0xfedcba9831574620 (by decide +kernel) (by decide +kernel)
  old := old121
  slot := fun u=>Fin.ofNat 8 (entry 3 0x8abe70 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state121
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state121 x) (old121 y)) i v).trans
      (readValues (state121 i) (old121 v)).symm)
  phase := by decide +kernel

private def old122 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,1,7,4,2,5,3,8]
  invFun := ![0,2,5,7,4,6,1,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state122 (i : State) : State := Fin.ofNat 32 (entry 5 0xdff3dd7b1cbceb1b4a904bd6d5310e384a3208c0 i.val)
private def core122 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9835247160 0xfedcba9831647520 (by decide +kernel) (by decide +kernel)
  old := old122
  slot := fun u=>Fin.ofNat 8 (entry 3 0x754e70 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state122
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state122 x) (old122 y)) i v).trans
      (readValues (state122 i) (old122 v)).symm)
  phase := by decide +kernel

private def old123 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,1,7,5,3,4,2,8]
  invFun := ![0,2,7,5,6,4,1,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state123 (i : State) : State := Fin.ofNat 32 (entry 5 0xbceb1d7b1cdff3db4a90384a35310e4bd6d208c0 i.val)
private def core123 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9824357160 0xfedcba9831465720 (by decide +kernel) (by decide +kernel)
  old := old123
  slot := fun u=>Fin.ofNat 8 (entry 3 0x51de70 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state123
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state123 x) (old123 y)) i v).trans
      (readValues (state123 i) (old123 v)).symm)
  phase := by decide +kernel

private def old124 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,2,4,1,7,3,5,8]
  invFun := ![0,4,2,6,3,7,1,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state124 (i : State) : State := Fin.ofNat 32 (entry 5 0xbfebddcf31b7a9cd4b103bcad58d213388c50900 i.val)
private def core124 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9853714260 0xfedcba9851736240 (by decide +kernel) (by decide +kernel)
  old := old124
  slot := fun u=>Fin.ofNat 8 (entry 3 0xaf98b0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state124
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state124 x) (old124 y)) i v).trans
      (readValues (state124 i) (old124 v)).symm)
  phase := by decide +kernel

private def old125 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,2,4,3,5,1,7,8]
  invFun := ![0,6,2,4,3,5,1,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state125 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7a9cdcf31bfebdd4b103388c58d213bcad50900 i.val)
private def core125 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9871534260 0xfedcba9871534260 (by decide +kernel) (by decide +kernel)
  old := old125
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe6b8b0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state125
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state125 x) (old125 y)) i v).trans
      (readValues (state125 i) (old125 v)).symm)
  phase := by decide +kernel

private def old126 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,2,4,5,3,7,1,8]
  invFun := ![0,7,2,5,3,4,1,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state126 (i : State) : State := Fin.ofNat 32 (entry 5 0xbfabcd4f11b7e9ddcb303b8ac50d0133c8d58920 i.val)
private def core126 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9817354260 0xfedcba9861435270 (by decide +kernel) (by decide +kernel)
  old := old126
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3dd8b0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state126
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state126 x) (old126 y)) i v).trans
      (readValues (state126 i) (old126 v)).symm)
  phase := by decide +kernel

private def old127 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,2,4,7,1,5,3,8]
  invFun := ![0,5,2,7,3,6,1,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state127 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7e9dd4f11bfabcdcb3033c8d50d013b8ac58920 i.val)
private def core127 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9835174260 0xfedcba9841637250 (by decide +kernel) (by decide +kernel)
  old := old127
  slot := fun u=>Fin.ofNat 8 (entry 3 0x74f8b0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state127
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state127 x) (old127 y)) i v).trans
      (readValues (state127 i) (old127 v)).symm)
  phase := by decide +kernel

private def old128 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,3,5,1,7,2,4,8]
  invFun := ![0,4,6,2,7,3,1,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state128 (i : State) : State := Fin.ofNat 32 (entry 5 0xdcf31bfebdb7a9cd4b10485632b4ef3388c50900 i.val)
private def core128 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9842715360 0xfedcba9851372640 (by decide +kernel) (by decide +kernel)
  old := old128
  slot := fun u=>Fin.ofNat 8 (entry 3 0x8b9af0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state128
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state128 x) (old128 y)) i v).trans
      (readValues (state128 i) (old128 v)).symm)
  phase := by decide +kernel

private def old129 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,3,5,2,4,1,7,8]
  invFun := ![0,6,4,2,5,3,1,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state129 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7a9cbfebddcf31d4b103388c2b4ef4856350900 i.val)
private def core129 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9871425360 0xfedcba9871352460 (by decide +kernel) (by decide +kernel)
  old := old129
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe62af0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state129
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state129 x) (old129 y)) i v).trans
      (readValues (state129 i) (old129 v)).symm)
  phase := by decide +kernel

private def old130 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,3,5,4,2,7,1,8]
  invFun := ![0,7,5,2,4,3,1,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state130 (i : State) : State := Fin.ofNat 32 (entry 5 0xdfb3cd7f1db4e91bcab04b96c5350f30483288e0 i.val)
private def core130 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9817245360 0xfedcba9861342570 (by decide +kernel) (by decide +kernel)
  old := old130
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3d4af0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state130
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state130 x) (old130 y)) i v).trans
      (readValues (state130 i) (old130 v)).symm)
  phase := by decide +kernel

private def old131 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,3,5,7,1,4,2,8]
  invFun := ![0,5,7,2,6,3,1,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state131 (i : State) : State := Fin.ofNat 32 (entry 5 0xb4e91d7f1ddfb3cbcab0304835350f4b96c288e0 i.val)
private def core131 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9824175360 0xfedcba9841362750 (by decide +kernel) (by decide +kernel)
  old := old131
  slot := fun u=>Fin.ofNat 8 (entry 3 0x50faf0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state131
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state131 x) (old131 y)) i v).trans
      (readValues (state131 i) (old131 v)).symm)
  phase := by decide +kernel

private def old132 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,4,2,1,7,5,3,8]
  invFun := ![0,4,3,7,2,6,1,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state132 (i : State) : State := Fin.ofNat 32 (entry 5 0xdff3dbceb1d7b1cb4a904bd6d28ce14394c208c0 i.val)
private def core132 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9835712460 0xfedcba9851627340 (by decide +kernel) (by decide +kernel)
  old := old132
  slot := fun u=>Fin.ofNat 8 (entry 3 0x779530 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state132
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state132 x) (old132 y)) i v).trans
      (readValues (state132 i) (old132 v)).symm)
  phase := by decide +kernel

private def old133 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,4,2,3,5,7,1,8]
  invFun := ![0,7,3,4,2,5,1,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state133 (i : State) : State := Fin.ofNat 32 (entry 5 0xdfb3cb4e91d7f1dbcab04b96c20cc143d4d288e0 i.val)
private def core133 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9817532460 0xfedcba9861524370 (by decide +kernel) (by decide +kernel)
  old := old133
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3eb530 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state133
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state133 x) (old133 y)) i v).trans
      (readValues (state133 i) (old133 v)).symm)
  phase := by decide +kernel

private def old134 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,4,2,5,3,1,7,8]
  invFun := ![0,6,3,5,2,4,1,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state134 (i : State) : State := Fin.ofNat 32 (entry 5 0xd7b1cbceb1dff3db4a904394c28ce14bd6d208c0 i.val)
private def core134 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9871352460 0xfedcba9871425360 (by decide +kernel) (by decide +kernel)
  old := old134
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe5d530 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state134
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state134 x) (old134 y)) i v).trans
      (readValues (state134 i) (old134 v)).symm)
  phase := by decide +kernel

private def old135 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,4,2,7,1,3,5,8]
  invFun := ![0,5,3,6,2,7,1,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state135 (i : State) : State := Fin.ofNat 32 (entry 5 0xd7f1db4e91dfb3cbcab043d4d20cc14b96c288e0 i.val)
private def core135 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9853172460 0xfedcba9841726350 (by decide +kernel) (by decide +kernel)
  old := old135
  slot := fun u=>Fin.ofNat 8 (entry 3 0xacf530 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state135
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state135 x) (old135 y)) i v).trans
      (readValues (state135 i) (old135 v)).symm)
  phase := by decide +kernel

private def old136 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,5,3,1,7,4,2,8]
  invFun := ![0,4,7,3,6,2,1,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state136 (i : State) : State := Fin.ofNat 32 (entry 5 0xbceb1dff3dd7b1cb4a90384a35b52f4394c208c0 i.val)
private def core136 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9824713560 0xfedcba9851263740 (by decide +kernel) (by decide +kernel)
  old := old136
  slot := fun u=>Fin.ofNat 8 (entry 3 0x539770 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state136
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state136 x) (old136 y)) i v).trans
      (readValues (state136 i) (old136 v)).symm)
  phase := by decide +kernel

private def old137 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,5,3,2,4,7,1,8]
  invFun := ![0,7,4,3,5,2,1,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state137 (i : State) : State := Fin.ofNat 32 (entry 5 0xbfabcb7e9dd4f11dcb303b8ac234cf4054358920 i.val)
private def core137 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9817423560 0xfedcba9861253470 (by decide +kernel) (by decide +kernel)
  old := old137
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3e2770 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state137
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state137 x) (old137 y)) i v).trans
      (readValues (state137 i) (old137 v)).symm)
  phase := by decide +kernel

private def old138 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,5,3,4,2,1,7,8]
  invFun := ![0,6,5,3,4,2,1,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state138 (i : State) : State := Fin.ofNat 32 (entry 5 0xd7b1cdff3dbceb1b4a904394c5b52f384a3208c0 i.val)
private def core138 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9871243560 0xfedcba9871243560 (by decide +kernel) (by decide +kernel)
  old := old138
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe54770 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state138
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state138 x) (old138 y)) i v).trans
      (readValues (state138 i) (old138 v)).symm)
  phase := by decide +kernel

private def old139 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,5,3,7,1,2,4,8]
  invFun := ![0,5,6,3,7,2,1,4,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state139 (i : State) : State := Fin.ofNat 32 (entry 5 0xd4f11b7e9dbfabcdcb3040543234cf3b8ac58920 i.val)
private def core139 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9842173560 0xfedcba9841273650 (by decide +kernel) (by decide +kernel)
  old := old139
  slot := fun u=>Fin.ofNat 8 (entry 3 0x88f770 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state139
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state139 x) (old139 y)) i v).trans
      (readValues (state139 i) (old139 v)).symm)
  phase := by decide +kernel

private def old140 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,7,1,2,4,5,3,8]
  invFun := ![0,3,4,7,5,6,1,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state140 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7e9dbfabcd4f11dcb3033c8d2b0ee4054358920 i.val)
private def core140 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9835421760 0xfedcba9821657430 (by decide +kernel) (by decide +kernel)
  old := old140
  slot := fun u=>Fin.ofNat 8 (entry 3 0x7623f0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state140
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state140 x) (old140 y)) i v).trans
      (readValues (state140 i) (old140 v)).symm)
  phase := by decide +kernel

private def old141 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,7,1,3,5,4,2,8]
  invFun := ![0,3,7,4,6,5,1,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state141 (i : State) : State := Fin.ofNat 32 (entry 5 0xb4e91dfb3cd7f1dbcab0304835b12e43d4d288e0 i.val)
private def core141 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9824531760 0xfedcba9821564730 (by decide +kernel) (by decide +kernel)
  old := old141
  slot := fun u=>Fin.ofNat 8 (entry 3 0x52b3f0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state141
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state141 x) (old141 y)) i v).trans
      (readValues (state141 i) (old141 v)).symm)
  phase := by decide +kernel

private def old142 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,7,1,4,2,3,5,8]
  invFun := ![0,3,5,6,4,7,1,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state142 (i : State) : State := Fin.ofNat 32 (entry 5 0xd7f1ddfb3cb4e91bcab043d4d5b12e30483288e0 i.val)
private def core142 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9853241760 0xfedcba9821746530 (by decide +kernel) (by decide +kernel)
  old := old142
  slot := fun u=>Fin.ofNat 8 (entry 3 0xad43f0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state142
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state142 x) (old142 y)) i v).trans
      (readValues (state142 i) (old142 v)).symm)
  phase := by decide +kernel

private def old143 : Fin 9 ≃ Fin 9 where
  toFun := ![0,6,7,1,5,3,2,4,8]
  invFun := ![0,3,6,5,7,4,1,2,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state143 (i : State) : State := Fin.ofNat 32 (entry 5 0xd4f11bfabcb7e9ddcb30405432b0ee33c8d58920 i.val)
private def core143 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9842351760 0xfedcba9821475630 (by decide +kernel) (by decide +kernel)
  old := old143
  slot := fun u=>Fin.ofNat 8 (entry 3 0x89d3f0 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state143
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state143 x) (old143 y)) i v).trans
      (readValues (state143 i) (old143 v)).symm)
  phase := by decide +kernel

private def old144 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,1,6,2,5,3,4,8]
  invFun := ![0,2,4,6,7,5,3,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state144 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdfb5b7a9c9ee39d4b1079da5230ce0a46b50900 i.val)
private def core144 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9843526170 0xfedcba9813576420 (by decide +kernel) (by decide +kernel)
  old := old144
  slot := fun u=>Fin.ofNat 8 (entry 3 0x8eac78 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state144
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state144 x) (old144 y)) i v).trans
      (readValues (state144 i) (old144 v)).symm)
  phase := by decide +kernel

private def old145 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,1,6,3,4,2,5,8]
  invFun := ![0,2,6,4,5,7,3,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state145 (i : State) : State := Fin.ofNat 32 (entry 5 0x9ee39b7a9cfdfb5d4b100a46b230ce79da550900 i.val)
private def core145 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9852436170 0xfedcba9813754620 (by decide +kernel) (by decide +kernel)
  old := old145
  slot := fun u=>Fin.ofNat 8 (entry 3 0xaa3c78 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state145
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state145 x) (old145 y)) i v).trans
      (readValues (state145 i) (old145 v)).symm)
  phase := by decide +kernel

private def old146 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,1,6,4,3,5,2,8]
  invFun := ![0,2,7,5,4,6,3,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state146 (i : State) : State := Fin.ofNat 32 (entry 5 0xfefb9d7b1c9de35b4a907a5ab5310e09c65208c0 i.val)
private def core146 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9825346170 0xfedcba9813645720 (by decide +kernel) (by decide +kernel)
  old := old146
  slot := fun u=>Fin.ofNat 8 (entry 3 0x55cc78 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state146
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state146 x) (old146 y)) i v).trans
      (readValues (state146 i) (old146 v)).symm)
  phase := by decide +kernel

private def old147 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,1,6,5,2,4,3,8]
  invFun := ![0,2,5,7,6,4,3,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state147 (i : State) : State := Fin.ofNat 32 (entry 5 0x9de35d7b1cfefb9b4a9009c655310e7a5ab208c0 i.val)
private def core147 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9834256170 0xfedcba9813467520 (by decide +kernel) (by decide +kernel)
  old := old147
  slot := fun u=>Fin.ofNat 8 (entry 3 0x715c78 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state147
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state147 x) (old147 y)) i v).trans
      (readValues (state147 i) (old147 v)).symm)
  phase := by decide +kernel

private def old148 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,2,5,1,6,3,4,8]
  invFun := ![0,4,2,6,7,3,5,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state148 (i : State) : State := Fin.ofNat 32 (entry 5 0xfdfb59ee39b7a9cd4b1079da51ac293388c50900 i.val)
private def core148 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9843615270 0xfedcba9815376240 (by decide +kernel) (by decide +kernel)
  old := old148
  slot := fun u=>Fin.ofNat 8 (entry 3 0x8f1ab8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state148
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state148 x) (old148 y)) i v).trans
      (readValues (state148 i) (old148 v)).symm)
  phase := by decide +kernel

private def old149 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,2,5,3,4,1,6,8]
  invFun := ![0,6,2,4,5,3,7,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state149 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7a9c9ee39fdfb5d4b103388c1ac2979da550900 i.val)
private def core149 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9861435270 0xfedcba9817354260 (by decide +kernel) (by decide +kernel)
  old := old149
  slot := fun u=>Fin.ofNat 8 (entry 3 0xc63ab8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state149
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state149 x) (old149 y)) i v).trans
      (readValues (state149 i) (old149 v)).symm)
  phase := by decide +kernel

private def old150 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,2,5,4,3,6,1,8]
  invFun := ![0,7,2,5,4,3,6,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state150 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcd6f19b5e959ca307b9ac52d0931c8518820 i.val)
private def core150 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9816345270 0xfedcba9816345270 (by decide +kernel) (by decide +kernel)
  old := old150
  slot := fun u=>Fin.ofNat 8 (entry 3 0x39cab8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state150
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state150 x) (old150 y)) i v).trans
      (readValues (state150 i) (old150 v)).symm)
  phase := by decide +kernel

private def old151 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,2,5,6,1,4,3,8]
  invFun := ![0,5,2,7,6,3,4,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state151 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95d6f19ffbbc9ca3031c8552d097b9ac18820 i.val)
private def core151 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9834165270 0xfedcba9814367250 (by decide +kernel) (by decide +kernel)
  old := old151
  slot := fun u=>Fin.ofNat 8 (entry 3 0x70eab8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state151
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state151 x) (old151 y)) i v).trans
      (readValues (state151 i) (old151 v)).symm)
  phase := by decide +kernel

private def old152 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,3,4,1,6,2,5,8]
  invFun := ![0,4,6,2,3,7,5,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state152 (i : State) : State := Fin.ofNat 32 (entry 5 0x9ee39fdfb5b7a9cd4b100a46b695e73388c50900 i.val)
private def core152 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9852614370 0xfedcba9815732640 (by decide +kernel) (by decide +kernel)
  old := old152
  slot := fun u=>Fin.ofNat 8 (entry 3 0xab18f8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state152
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state152 x) (old152 y)) i v).trans
      (readValues (state152 i) (old152 v)).symm)
  phase := by decide +kernel

private def old153 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,3,4,2,5,1,6,8]
  invFun := ![0,6,4,2,3,5,7,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state153 (i : State) : State := Fin.ofNat 32 (entry 5 0xb7a9cfdfb59ee39d4b103388c695e70a46b50900 i.val)
private def core153 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9861524370 0xfedcba9817532460 (by decide +kernel) (by decide +kernel)
  old := old153
  slot := fun u=>Fin.ofNat 8 (entry 3 0xc6a8f8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state153
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state153 x) (old153 y)) i v).trans
      (readValues (state153 i) (old153 v)).symm)
  phase := by decide +kernel

private def old154 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,3,4,5,2,6,1,8]
  invFun := ![0,7,5,2,3,4,6,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state154 (i : State) : State := Fin.ofNat 32 (entry 5 0x9fa3cd5f15b6e99fcbb00b86c515073248b689e0 i.val)
private def core154 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9816254370 0xfedcba9816432570 (by decide +kernel) (by decide +kernel)
  old := old154
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3958f8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state154
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state154 x) (old154 y)) i v).trans
      (readValues (state154 i) (old154 v)).symm)
  phase := by decide +kernel

private def old155 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,3,4,6,1,5,2,8]
  invFun := ![0,5,7,2,3,6,4,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state155 (i : State) : State := Fin.ofNat 32 (entry 5 0xb6e99d5f159fa3cfcbb03248b515070b86c689e0 i.val)
private def core155 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9825164370 0xfedcba9814632750 (by decide +kernel) (by decide +kernel)
  old := old155
  slot := fun u=>Fin.ofNat 8 (entry 3 0x54e8f8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state155
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state155 x) (old155 y)) i v).trans
      (readValues (state155 i) (old155 v)).symm)
  phase := by decide +kernel

private def old156 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,4,3,1,6,5,2,8]
  invFun := ![0,4,7,3,2,6,5,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state156 (i : State) : State := Fin.ofNat 32 (entry 5 0xfefb99de35d7b1cb4a907a5ab194274394c208c0 i.val)
private def core156 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9825613470 0xfedcba9815623740 (by decide +kernel) (by decide +kernel)
  old := old156
  slot := fun u=>Fin.ofNat 8 (entry 3 0x571738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state156
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state156 x) (old156 y)) i v).trans
      (readValues (state156 i) (old156 v)).symm)
  phase := by decide +kernel

private def old157 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,4,3,2,5,6,1,8]
  invFun := ![0,7,4,3,2,5,6,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state157 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcb5e95d6f199ca307b9ac214c74254b18820 i.val)
private def core157 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9816523470 0xfedcba9816523470 (by decide +kernel) (by decide +kernel)
  old := old157
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3aa738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state157
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state157 x) (old157 y)) i v).trans
      (readValues (state157 i) (old157 v)).symm)
  phase := by decide +kernel

private def old158 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,4,3,5,2,1,6,8]
  invFun := ![0,6,5,3,2,4,7,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state158 (i : State) : State := Fin.ofNat 32 (entry 5 0xd7b1c9de35fefb9b4a904394c194277a5ab208c0 i.val)
private def core158 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9861253470 0xfedcba9817423560 (by decide +kernel) (by decide +kernel)
  old := old158
  slot := fun u=>Fin.ofNat 8 (entry 3 0xc55738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state158
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state158 x) (old158 y)) i v).trans
      (readValues (state158 i) (old158 v)).symm)
  phase := by decide +kernel

private def old159 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,4,3,6,1,2,5,8]
  invFun := ![0,5,6,3,2,7,4,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state159 (i : State) : State := Fin.ofNat 32 (entry 5 0xd6f19b5e95ffbbc9ca304254b214c77b9ac18820 i.val)
private def core159 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9852163470 0xfedcba9814723650 (by decide +kernel) (by decide +kernel)
  old := old159
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa8e738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state159
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state159 x) (old159 y)) i v).trans
      (readValues (state159 i) (old159 v)).symm)
  phase := by decide +kernel

private def old160 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,5,2,1,6,4,3,8]
  invFun := ![0,4,3,7,6,2,5,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state160 (i : State) : State := Fin.ofNat 32 (entry 5 0x9de35fefb9d7b1cb4a9009c656ade94394c208c0 i.val)
private def core160 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9834612570 0xfedcba9815267340 (by decide +kernel) (by decide +kernel)
  old := old160
  slot := fun u=>Fin.ofNat 8 (entry 3 0x731578 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state160
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state160 x) (old160 y)) i v).trans
      (readValues (state160 i) (old160 v)).symm)
  phase := by decide +kernel

private def old161 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,5,2,3,4,6,1,8]
  invFun := ![0,7,3,4,5,2,6,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state161 (i : State) : State := Fin.ofNat 32 (entry 5 0x9fa3cb6e99d5f15fcbb00b86c22cc941d45689e0 i.val)
private def core161 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9816432570 0xfedcba9816254370 (by decide +kernel) (by decide +kernel)
  old := old161
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3a3578 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state161
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state161 x) (old161 y)) i v).trans
      (readValues (state161 i) (old161 v)).symm)
  phase := by decide +kernel

private def old162 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,5,2,4,3,1,6,8]
  invFun := ![0,6,3,5,4,2,7,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state162 (i : State) : State := Fin.ofNat 32 (entry 5 0xd7b1cfefb99de35b4a904394c6ade909c65208c0 i.val)
private def core162 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9861342570 0xfedcba9817245360 (by decide +kernel) (by decide +kernel)
  old := old162
  slot := fun u=>Fin.ofNat 8 (entry 3 0xc5c578 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state162
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state162 x) (old162 y)) i v).trans
      (readValues (state162 i) (old162 v)).symm)
  phase := by decide +kernel

private def old163 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,5,2,6,1,3,4,8]
  invFun := ![0,5,3,6,7,2,4,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state163 (i : State) : State := Fin.ofNat 32 (entry 5 0xd5f15b6e999fa3cfcbb041d4522cc90b86c689e0 i.val)
private def core163 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9843162570 0xfedcba9814276350 (by decide +kernel) (by decide +kernel)
  old := old163
  slot := fun u=>Fin.ofNat 8 (entry 3 0x8ce578 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state163
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state163 x) (old163 y)) i v).trans
      (readValues (state163 i) (old163 v)).symm)
  phase := by decide +kernel

private def old164 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,6,1,2,5,4,3,8]
  invFun := ![0,3,4,7,6,5,2,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state164 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95ffbbcd6f199ca3031c856b1ee4254b18820 i.val)
private def core164 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9834521670 0xfedcba9812567430 (by decide +kernel) (by decide +kernel)
  old := old164
  slot := fun u=>Fin.ofNat 8 (entry 3 0x72a3b8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state164
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state164 x) (old164 y)) i v).trans
      (readValues (state164 i) (old164 v)).symm)
  phase := by decide +kernel

private def old165 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,6,1,3,4,5,2,8]
  invFun := ![0,3,7,4,5,6,2,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state165 (i : State) : State := Fin.ofNat 32 (entry 5 0xb6e999fa3cd5f15fcbb03248b1b02e41d45689e0 i.val)
private def core165 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9825431670 0xfedcba9812654730 (by decide +kernel) (by decide +kernel)
  old := old165
  slot := fun u=>Fin.ofNat 8 (entry 3 0x5633b8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state165
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state165 x) (old165 y)) i v).trans
      (readValues (state165 i) (old165 v)).symm)
  phase := by decide +kernel

private def old166 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,6,1,4,3,2,5,8]
  invFun := ![0,3,6,5,4,7,2,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state166 (i : State) : State := Fin.ofNat 32 (entry 5 0xd6f19ffbbcb5e959ca304254b6b1ee31c8518820 i.val)
private def core166 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9852341670 0xfedcba9812745630 (by decide +kernel) (by decide +kernel)
  old := old166
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa9c3b8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state166
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state166 x) (old166 y)) i v).trans
      (readValues (state166 i) (old166 v)).symm)
  phase := by decide +kernel

private def old167 : Fin 9 ≃ Fin 9 where
  toFun := ![0,7,6,1,5,2,3,4,8]
  invFun := ![0,3,5,6,7,4,2,1,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state167 (i : State) : State := Fin.ofNat 32 (entry 5 0xd5f159fa3cb6e99fcbb041d451b02e3248b689e0 i.val)
private def core167 : Motion (catalogue 8131) where
  hats := hatPermutation 0xfedcba9843251670 0xfedcba9812476530 (by decide +kernel) (by decide +kernel)
  old := old167
  slot := fun u=>Fin.ofNat 8 (entry 3 0x8d53b8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state167
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state167 x) (old167 y)) i v).trans
      (readValues (state167 i) (old167 v)).symm)
  phase := by decide +kernel

private def move0 := core0.fresh (hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move1 := core24.fresh (hatPermutation 0xfedcba9875643120 0xfedcba9875643120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move2 := core28.fresh (hatPermutation 0xfedcba9857641320 0xfedcba9865742130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move3 := core32.fresh (hatPermutation 0xfedcba9875316420 0xfedcba9873625140 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move4 := core33.fresh (hatPermutation 0xfedcba9857136420 0xfedcba9863724150 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move5 := core34.fresh (hatPermutation 0xfedcba9831756420 0xfedcba9853427160 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move6 := core35.fresh (hatPermutation 0xfedcba9813576420 0xfedcba9843526170 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move7 := core4.fresh (hatPermutation 0xfedcba9867542310 0xfedcba9867542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move8 := core8.fresh (hatPermutation 0xfedcba9876325410 0xfedcba9876325410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move9 := core9.fresh (hatPermutation 0xfedcba9867235410 0xfedcba9867324510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move10 := core10.fresh (hatPermutation 0xfedcba9832765410 0xfedcba9854327610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move11 := core11.fresh (hatPermutation 0xfedcba9823675410 0xfedcba9845326710 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move12 := core48.fresh (hatPermutation 0xfedcba9865742130 0xfedcba9857641320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move13 := core72.fresh (hatPermutation 0xfedcba9873625140 0xfedcba9875316420 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move14 := core74.fresh (hatPermutation 0xfedcba9837265140 0xfedcba9864317520 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move15 := core73.fresh (hatPermutation 0xfedcba9862735140 0xfedcba9857314620 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move16 := core75.fresh (hatPermutation 0xfedcba9826375140 0xfedcba9846315720 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move17 := core52.fresh (hatPermutation 0xfedcba9856741230 0xfedcba9856741230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move18 := core84.fresh (hatPermutation 0xfedcba9837621540 0xfedcba9865217430 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move19 := core86.fresh (hatPermutation 0xfedcba9873261540 0xfedcba9874216530 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move20 := core87.fresh (hatPermutation 0xfedcba9862371540 0xfedcba9847215630 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move21 := core85.fresh (hatPermutation 0xfedcba9826731540 0xfedcba9856214730 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move22 := core76.fresh (hatPermutation 0xfedcba9873516240 0xfedcba9873516240 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move23 := core88.fresh (hatPermutation 0xfedcba9837512640 0xfedcba9862517340 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move24 := core56.fresh (hatPermutation 0xfedcba9865217430 0xfedcba9837621540 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move25 := core80.fresh (hatPermutation 0xfedcba9862517340 0xfedcba9837512640 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move26 := core92.fresh (hatPermutation 0xfedcba9826513740 0xfedcba9826513740 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move27 := core78.fresh (hatPermutation 0xfedcba9837156240 0xfedcba9863417250 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move28 := core90.fresh (hatPermutation 0xfedcba9873152640 0xfedcba9872416350 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move29 := core57.fresh (hatPermutation 0xfedcba9856127430 0xfedcba9836721450 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move30 := core94.fresh (hatPermutation 0xfedcba9862153740 0xfedcba9827413650 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move31 := core82.fresh (hatPermutation 0xfedcba9826157340 0xfedcba9836412750 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move32 := core77.fresh (hatPermutation 0xfedcba9851736240 0xfedcba9853714260 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move33 := core91.fresh (hatPermutation 0xfedcba9851372640 0xfedcba9842715360 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move34 := core81.fresh (hatPermutation 0xfedcba9851627340 0xfedcba9835712460 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move35 := core95.fresh (hatPermutation 0xfedcba9851263740 0xfedcba9824713560 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move36 := core58.fresh (hatPermutation 0xfedcba9821657430 0xfedcba9835421760 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move37 := core79.fresh (hatPermutation 0xfedcba9815376240 0xfedcba9843615270 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move38 := core89.fresh (hatPermutation 0xfedcba9815732640 0xfedcba9852614370 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move39 := core93.fresh (hatPermutation 0xfedcba9815623740 0xfedcba9825613470 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move40 := core83.fresh (hatPermutation 0xfedcba9815267340 0xfedcba9834612570 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move41 := core59.fresh (hatPermutation 0xfedcba9812567430 0xfedcba9834521670 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move42 := core1.fresh (hatPermutation 0xfedcba9867453210 0xfedcba9867453210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move43 := core2.fresh (hatPermutation 0xfedcba9854763210 0xfedcba9854763210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move44 := core3.fresh (hatPermutation 0xfedcba9845673210 0xfedcba9845673210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move45 := core5.fresh (hatPermutation 0xfedcba9876452310 0xfedcba9876452310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move46 := core7.fresh (hatPermutation 0xfedcba9854672310 0xfedcba9845762310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move47 := core6.fresh (hatPermutation 0xfedcba9845762310 0xfedcba9854672310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move48 := core12.fresh (hatPermutation 0xfedcba9867324510 0xfedcba9867235410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move49 := core16.fresh (hatPermutation 0xfedcba9854327610 0xfedcba9832765410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move50 := core20.fresh (hatPermutation 0xfedcba9845326710 0xfedcba9823675410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move51 := core13.fresh (hatPermutation 0xfedcba9876234510 0xfedcba9876234510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move52 := core21.fresh (hatPermutation 0xfedcba9854236710 0xfedcba9823764510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move53 := core17.fresh (hatPermutation 0xfedcba9845237610 0xfedcba9832674510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move54 := core15.fresh (hatPermutation 0xfedcba9832674510 0xfedcba9845237610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move55 := core18.fresh (hatPermutation 0xfedcba9832547610 0xfedcba9832547610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move56 := core23.fresh (hatPermutation 0xfedcba9832456710 0xfedcba9823457610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move57 := core14.fresh (hatPermutation 0xfedcba9823764510 0xfedcba9854236710 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move58 := core22.fresh (hatPermutation 0xfedcba9823546710 0xfedcba9823546710 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move59 := core19.fresh (hatPermutation 0xfedcba9823457610 0xfedcba9832456710 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move60 := core26.fresh (hatPermutation 0xfedcba9857463120 0xfedcba9864753120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move61 := core25.fresh (hatPermutation 0xfedcba9864753120 0xfedcba9857463120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move62 := core27.fresh (hatPermutation 0xfedcba9846573120 0xfedcba9846573120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move63 := core51.fresh (hatPermutation 0xfedcba9856472130 0xfedcba9846751320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move64 := core49.fresh (hatPermutation 0xfedcba9874652130 0xfedcba9875461320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move65 := core50.fresh (hatPermutation 0xfedcba9847562130 0xfedcba9864571320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move66 := core96.fresh (hatPermutation 0xfedcba9863724150 0xfedcba9857136420 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move67 := core120.fresh (hatPermutation 0xfedcba9853427160 0xfedcba9831756420 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move68 := core144.fresh (hatPermutation 0xfedcba9843526170 0xfedcba9813576420 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move69 := core99.fresh (hatPermutation 0xfedcba9836274150 0xfedcba9846137520 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move70 := core122.fresh (hatPermutation 0xfedcba9835247160 0xfedcba9831647520 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move71 := core147.fresh (hatPermutation 0xfedcba9834256170 0xfedcba9813467520 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move72 := core97.fresh (hatPermutation 0xfedcba9872634150 0xfedcba9875134620 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move73 := core145.fresh (hatPermutation 0xfedcba9852436170 0xfedcba9813754620 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move74 := core121.fresh (hatPermutation 0xfedcba9842537160 0xfedcba9831574620 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move75 := core98.fresh (hatPermutation 0xfedcba9827364150 0xfedcba9864135720 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move76 := core146.fresh (hatPermutation 0xfedcba9825346170 0xfedcba9813645720 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move77 := core123.fresh (hatPermutation 0xfedcba9824357160 0xfedcba9831465720 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move78 := core30.fresh (hatPermutation 0xfedcba9875461320 0xfedcba9874652130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move79 := core31.fresh (hatPermutation 0xfedcba9864571320 0xfedcba9847562130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move80 := core29.fresh (hatPermutation 0xfedcba9846751320 0xfedcba9856472130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move81 := core55.fresh (hatPermutation 0xfedcba9865471230 0xfedcba9847651230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move82 := core54.fresh (hatPermutation 0xfedcba9874561230 0xfedcba9874561230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move83 := core53.fresh (hatPermutation 0xfedcba9847651230 0xfedcba9865471230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move84 := core108.fresh (hatPermutation 0xfedcba9836721450 0xfedcba9856127430 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move85 := core140.fresh (hatPermutation 0xfedcba9835421760 0xfedcba9821657430 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move86 := core164.fresh (hatPermutation 0xfedcba9834521670 0xfedcba9812567430 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move87 := core111.fresh (hatPermutation 0xfedcba9863271450 0xfedcba9847126530 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move88 := core142.fresh (hatPermutation 0xfedcba9853241760 0xfedcba9821746530 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move89 := core167.fresh (hatPermutation 0xfedcba9843251670 0xfedcba9812476530 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move90 := core110.fresh (hatPermutation 0xfedcba9872361450 0xfedcba9874125630 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move91 := core166.fresh (hatPermutation 0xfedcba9852341670 0xfedcba9812745630 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move92 := core143.fresh (hatPermutation 0xfedcba9842351760 0xfedcba9821475630 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move93 := core109.fresh (hatPermutation 0xfedcba9827631450 0xfedcba9865124730 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move94 := core165.fresh (hatPermutation 0xfedcba9825431670 0xfedcba9812654730 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move95 := core141.fresh (hatPermutation 0xfedcba9824531760 0xfedcba9821564730 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move96 := core40.fresh (hatPermutation 0xfedcba9857314620 0xfedcba9862735140 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move97 := core36.fresh (hatPermutation 0xfedcba9864317520 0xfedcba9837265140 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move98 := core44.fresh (hatPermutation 0xfedcba9846315720 0xfedcba9826375140 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move99 := core124.fresh (hatPermutation 0xfedcba9853714260 0xfedcba9851736240 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move100 := core100.fresh (hatPermutation 0xfedcba9863417250 0xfedcba9837156240 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move101 := core148.fresh (hatPermutation 0xfedcba9843615270 0xfedcba9815376240 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move102 := core132.fresh (hatPermutation 0xfedcba9835712460 0xfedcba9851627340 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move103 := core116.fresh (hatPermutation 0xfedcba9836412750 0xfedcba9826157340 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move104 := core160.fresh (hatPermutation 0xfedcba9834612570 0xfedcba9815267340 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move105 := core68.fresh (hatPermutation 0xfedcba9856214730 0xfedcba9826731540 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move106 := core60.fresh (hatPermutation 0xfedcba9874216530 0xfedcba9873261540 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move107 := core64.fresh (hatPermutation 0xfedcba9847215630 0xfedcba9862371540 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move108 := core152.fresh (hatPermutation 0xfedcba9852614370 0xfedcba9815732640 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move109 := core104.fresh (hatPermutation 0xfedcba9872416350 0xfedcba9873152640 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move110 := core128.fresh (hatPermutation 0xfedcba9842715360 0xfedcba9851372640 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move111 := core156.fresh (hatPermutation 0xfedcba9825613470 0xfedcba9815623740 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move112 := core112.fresh (hatPermutation 0xfedcba9827413650 0xfedcba9862153740 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move113 := core136.fresh (hatPermutation 0xfedcba9824713560 0xfedcba9851263740 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move114 := core41.fresh (hatPermutation 0xfedcba9875134620 0xfedcba9872634150 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move115 := core45.fresh (hatPermutation 0xfedcba9864135720 0xfedcba9827364150 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move116 := core37.fresh (hatPermutation 0xfedcba9846137520 0xfedcba9836274150 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move117 := core127.fresh (hatPermutation 0xfedcba9835174260 0xfedcba9841637250 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move118 := core102.fresh (hatPermutation 0xfedcba9836147250 0xfedcba9836147250 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move119 := core151.fresh (hatPermutation 0xfedcba9834165270 0xfedcba9814367250 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move120 := core135.fresh (hatPermutation 0xfedcba9853172460 0xfedcba9841726350 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move121 := core118.fresh (hatPermutation 0xfedcba9863142750 0xfedcba9827146350 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move122 := core163.fresh (hatPermutation 0xfedcba9843162570 0xfedcba9814276350 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move123 := core69.fresh (hatPermutation 0xfedcba9865124730 0xfedcba9827631450 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move124 := core65.fresh (hatPermutation 0xfedcba9874125630 0xfedcba9872361450 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move125 := core61.fresh (hatPermutation 0xfedcba9847126530 0xfedcba9863271450 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move126 := core159.fresh (hatPermutation 0xfedcba9852163470 0xfedcba9814723650 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move127 := core114.fresh (hatPermutation 0xfedcba9872143650 0xfedcba9872143650 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move128 := core139.fresh (hatPermutation 0xfedcba9842173560 0xfedcba9841273650 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move129 := core155.fresh (hatPermutation 0xfedcba9825164370 0xfedcba9814632750 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move130 := core106.fresh (hatPermutation 0xfedcba9827146350 0xfedcba9863142750 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move131 := core131.fresh (hatPermutation 0xfedcba9824175360 0xfedcba9841362750 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move132 := core43.fresh (hatPermutation 0xfedcba9831574620 0xfedcba9842537160 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move133 := core38.fresh (hatPermutation 0xfedcba9831647520 0xfedcba9835247160 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move134 := core47.fresh (hatPermutation 0xfedcba9831465720 0xfedcba9824357160 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move135 := core125.fresh (hatPermutation 0xfedcba9871534260 0xfedcba9871534260 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move136 := core149.fresh (hatPermutation 0xfedcba9861435270 0xfedcba9817354260 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move137 := core101.fresh (hatPermutation 0xfedcba9841637250 0xfedcba9835174260 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move138 := core134.fresh (hatPermutation 0xfedcba9871352460 0xfedcba9871425360 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move139 := core162.fresh (hatPermutation 0xfedcba9861342570 0xfedcba9817245360 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move140 := core119.fresh (hatPermutation 0xfedcba9841362750 0xfedcba9824175360 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move141 := core153.fresh (hatPermutation 0xfedcba9861524370 0xfedcba9817532460 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move142 := core129.fresh (hatPermutation 0xfedcba9871425360 0xfedcba9871352460 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move143 := core105.fresh (hatPermutation 0xfedcba9841726350 0xfedcba9853172460 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move144 := core158.fresh (hatPermutation 0xfedcba9861253470 0xfedcba9817423560 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move145 := core138.fresh (hatPermutation 0xfedcba9871243560 0xfedcba9871243560 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move146 := core115.fresh (hatPermutation 0xfedcba9841273650 0xfedcba9842173560 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move147 := core71.fresh (hatPermutation 0xfedcba9821564730 0xfedcba9824531760 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move148 := core62.fresh (hatPermutation 0xfedcba9821746530 0xfedcba9853241760 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move149 := core67.fresh (hatPermutation 0xfedcba9821475630 0xfedcba9842351760 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move150 := core42.fresh (hatPermutation 0xfedcba9813754620 0xfedcba9852436170 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move151 := core46.fresh (hatPermutation 0xfedcba9813645720 0xfedcba9825346170 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move152 := core39.fresh (hatPermutation 0xfedcba9813467520 0xfedcba9834256170 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move153 := core126.fresh (hatPermutation 0xfedcba9817354260 0xfedcba9861435270 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move154 := core150.fresh (hatPermutation 0xfedcba9816345270 0xfedcba9816345270 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move155 := core103.fresh (hatPermutation 0xfedcba9814367250 0xfedcba9834165270 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move156 := core133.fresh (hatPermutation 0xfedcba9817532460 0xfedcba9861524370 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move157 := core161.fresh (hatPermutation 0xfedcba9816432570 0xfedcba9816254370 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move158 := core117.fresh (hatPermutation 0xfedcba9814632750 0xfedcba9825164370 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move159 := core157.fresh (hatPermutation 0xfedcba9816523470 0xfedcba9816523470 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move160 := core137.fresh (hatPermutation 0xfedcba9817423560 0xfedcba9861253470 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move161 := core113.fresh (hatPermutation 0xfedcba9814723650 0xfedcba9852163470 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move162 := core154.fresh (hatPermutation 0xfedcba9816254370 0xfedcba9816432570 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move163 := core130.fresh (hatPermutation 0xfedcba9817245360 0xfedcba9861342570 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move164 := core107.fresh (hatPermutation 0xfedcba9814276350 0xfedcba9843162570 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move165 := core70.fresh (hatPermutation 0xfedcba9812654730 0xfedcba9825431670 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move166 := core66.fresh (hatPermutation 0xfedcba9812745630 0xfedcba9852341670 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move167 := core63.fresh (hatPermutation 0xfedcba9812476530 0xfedcba9843251670 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move168 := core24.fresh (hatPermutation 0xfedcb9a875643120 0xfedcb9a875643120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move169 := core26.fresh (hatPermutation 0xfedcb9a857463120 0xfedcb9a864753120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move170 := core25.fresh (hatPermutation 0xfedcb9a864753120 0xfedcb9a857463120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move171 := core27.fresh (hatPermutation 0xfedcb9a846573120 0xfedcb9a846573120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move172 := core24.fresh (hatPermutation 0xfedca9b875643120 0xfedc9ba875643120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move173 := core24.fresh (hatPermutation 0xfedc9ba875643120 0xfedca9b875643120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move174 := core26.fresh (hatPermutation 0xfedca9b857463120 0xfedc9ba864753120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move175 := core25.fresh (hatPermutation 0xfedca9b864753120 0xfedc9ba857463120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move176 := core27.fresh (hatPermutation 0xfedca9b846573120 0xfedc9ba846573120 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move177 := core28.fresh (hatPermutation 0xfedcb9a857641320 0xfedcb9a865742130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move178 := core30.fresh (hatPermutation 0xfedcb9a875461320 0xfedcb9a874652130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move179 := core31.fresh (hatPermutation 0xfedcb9a864571320 0xfedcb9a847562130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move180 := core29.fresh (hatPermutation 0xfedcb9a846751320 0xfedcb9a856472130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move181 := core52.fresh (hatPermutation 0xfedcb9a856741230 0xfedcb9a856741230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move182 := core4.fresh (hatPermutation 0xfedcb9a867542310 0xfedcb9a867542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move183 := core5.fresh (hatPermutation 0xfedcb9a876452310 0xfedcb9a876452310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move184 := core7.fresh (hatPermutation 0xfedcb9a854672310 0xfedcb9a845762310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move185 := core6.fresh (hatPermutation 0xfedcb9a845762310 0xfedcb9a854672310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move186 := core48.fresh (hatPermutation 0xfedcb9a865742130 0xfedcb9a857641320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move187 := core51.fresh (hatPermutation 0xfedcb9a856472130 0xfedcb9a846751320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move188 := core49.fresh (hatPermutation 0xfedcb9a874652130 0xfedcb9a875461320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move189 := core50.fresh (hatPermutation 0xfedcb9a847562130 0xfedcb9a864571320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move190 := core55.fresh (hatPermutation 0xfedcb9a865471230 0xfedcb9a847651230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move191 := core54.fresh (hatPermutation 0xfedcb9a874561230 0xfedcb9a874561230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move192 := core53.fresh (hatPermutation 0xfedcb9a847651230 0xfedcb9a865471230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move193 := core28.fresh (hatPermutation 0xfedc9ba857641320 0xfedca9b865742130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move194 := core4.fresh (hatPermutation 0xfedcab9867542310 0xfedcab9867542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move195 := core48.fresh (hatPermutation 0xfedca9b865742130 0xfedc9ba857641320 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move196 := core52.fresh (hatPermutation 0xfedc9ba856741230 0xfedca9b856741230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move197 := core52.fresh (hatPermutation 0xfedc9ab856741230 0xfedc9ab856741230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move198 := core30.fresh (hatPermutation 0xfedc9ba875461320 0xfedca9b874652130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move199 := core31.fresh (hatPermutation 0xfedc9ba864571320 0xfedca9b847562130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move200 := core29.fresh (hatPermutation 0xfedc9ba846751320 0xfedca9b856472130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move201 := core52.fresh (hatPermutation 0xfedcab9856741230 0xfedcab9856741230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move202 := core28.fresh (hatPermutation 0xfedca9b857641320 0xfedc9ba865742130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move203 := core30.fresh (hatPermutation 0xfedca9b875461320 0xfedc9ba874652130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move204 := core31.fresh (hatPermutation 0xfedca9b864571320 0xfedc9ba847562130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move205 := core29.fresh (hatPermutation 0xfedca9b846751320 0xfedc9ba856472130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move206 := core52.fresh (hatPermutation 0xfedca9b856741230 0xfedc9ba856741230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move207 := core55.fresh (hatPermutation 0xfedca9b865471230 0xfedc9ba847651230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move208 := core54.fresh (hatPermutation 0xfedca9b874561230 0xfedc9ba874561230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move209 := core53.fresh (hatPermutation 0xfedca9b847651230 0xfedc9ba865471230 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move210 := core28.fresh (hatPermutation 0xfedc9ab857641320 0xfedc9ab865742130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move211 := core28.fresh (hatPermutation 0xfeda9cb857641320 0xfeda9cb865742130 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move212 := core8.fresh (hatPermutation 0xfedcb9a876325410 0xfedcb9a876325410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move213 := core12.fresh (hatPermutation 0xfedcb9a867324510 0xfedcb9a867235410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move214 := core9.fresh (hatPermutation 0xfedcb9a867235410 0xfedcb9a867324510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move215 := core13.fresh (hatPermutation 0xfedcb9a876234510 0xfedcb9a876234510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move216 := core1.fresh (hatPermutation 0xfedcb9a867453210 0xfedcb9a867453210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move217 := core9.fresh (hatPermutation 0xfedcab9867235410 0xfedcab9867324510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move218 := core8.fresh (hatPermutation 0xfedcab9876325410 0xfedcab9876325410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move219 := core13.fresh (hatPermutation 0xfedcab9876234510 0xfedcab9876234510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move220 := core12.fresh (hatPermutation 0xfedcab9867324510 0xfedcab9867235410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move221 := core8.fresh (hatPermutation 0xfedca9b876325410 0xfedc9ba876325410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move222 := core12.fresh (hatPermutation 0xfedca9b867324510 0xfedc9ba867235410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move223 := core13.fresh (hatPermutation 0xfedc9ab876234510 0xfedc9ab876234510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move224 := core9.fresh (hatPermutation 0xfedc9ab867235410 0xfedc9ab867324510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move225 := core8.fresh (hatPermutation 0xfedc9ba876325410 0xfedca9b876325410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move226 := core12.fresh (hatPermutation 0xfedbac9867324510 0xfedacb9867235410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move227 := core8.fresh (hatPermutation 0xfedbac9876325410 0xfedacb9876325410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move228 := core13.fresh (hatPermutation 0xfedca9b876234510 0xfedc9ba876234510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move229 := core9.fresh (hatPermutation 0xfedca9b867235410 0xfedc9ba867324510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move230 := core1.fresh (hatPermutation 0xfedca9b867453210 0xfedc9ba867453210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move231 := core9.fresh (hatPermutation 0xfedc9ba867235410 0xfedca9b867324510 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move232 := core1.fresh (hatPermutation 0xfedcab9867453210 0xfedcab9867453210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move233 := core97.fresh (hatPermutation 0xfedcb9a872634150 0xfedcb9a875134620 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move234 := core110.fresh (hatPermutation 0xfedcb9a872361450 0xfedcb9a874125630 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move235 := core114.fresh (hatPermutation 0xfedcb9a872143650 0xfedcb9a872143650 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move236 := core90.fresh (hatPermutation 0xfedcb9a873152640 0xfedcb9a872416350 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move237 := core86.fresh (hatPermutation 0xfedcb9a873261540 0xfedcb9a874216530 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move238 := core104.fresh (hatPermutation 0xfedcb9a872416350 0xfedcb9a873152640 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move239 := core60.fresh (hatPermutation 0xfedcb9a874216530 0xfedcb9a873261540 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move240 := core65.fresh (hatPermutation 0xfedcb9a874125630 0xfedcb9a872361450 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move241 := core72.fresh (hatPermutation 0xfedcb9a873625140 0xfedcb9a875316420 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move242 := core129.fresh (hatPermutation 0xfedcb9a871425360 0xfedcb9a871352460 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move243 := core138.fresh (hatPermutation 0xfedcb9a871243560 0xfedcb9a871243560 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move244 := core72.fresh (hatPermutation 0xfedcab9873625140 0xfedcab9875316420 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move245 := core134.fresh (hatPermutation 0xfedcb9a871352460 0xfedcb9a871425360 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move246 := core125.fresh (hatPermutation 0xfedcb9a871534260 0xfedcb9a871534260 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move247 := core86.fresh (hatPermutation 0xfedca9b873261540 0xfedc9ba874216530 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move248 := core76.fresh (hatPermutation 0xfedcb9a873516240 0xfedcb9a873516240 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move249 := core90.fresh (hatPermutation 0xfedc9ba873152640 0xfedca9b872416350 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move250 := core32.fresh (hatPermutation 0xfedcb9a875316420 0xfedcb9a873625140 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move251 := core41.fresh (hatPermutation 0xfedcb9a875134620 0xfedcb9a872634150 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move252 := core134.fresh (hatPermutation 0xfedc9ba871352460 0xfedca9b871425360 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move253 := core125.fresh (hatPermutation 0xfedc9ba871534260 0xfedca9b871534260 (by decide +kernel) (by decide +kernel)) (by decide +kernel)

private def moves : Array (Motion (catalogue 8131)) := #[move0,move1,move2,move3,move4,move5,move6,move7,move8,move9,move10,move11,move12,move13,move14,move15,move16,move17,move18,move19,move20,move21,move22,move23,move24,move25,move26,move27,move28,move29,move30,move31,move32,move33,move34,move35,move36,move37,move38,move39,move40,move41,move42,move43,move44,move45,move46,move47,move48,move49,move50,move51,move52,move53,move54,move55,move56,move57,move58,move59,move60,move61,move62,move63,move64,move65,move66,move67,move68,move69,move70,move71,move72,move73,move74,move75,move76,move77,move78,move79,move80,move81,move82,move83,move84,move85,move86,move87,move88,move89,move90,move91,move92,move93,move94,move95,move96,move97,move98,move99,move100,move101,move102,move103,move104,move105,move106,move107,move108,move109,move110,move111,move112,move113,move114,move115,move116,move117,move118,move119,move120,move121,move122,move123,move124,move125,move126,move127,move128,move129,move130,move131,move132,move133,move134,move135,move136,move137,move138,move139,move140,move141,move142,move143,move144,move145,move146,move147,move148,move149,move150,move151,move152,move153,move154,move155,move156,move157,move158,move159,move160,move161,move162,move163,move164,move165,move166,move167,move168,move169,move170,move171,move172,move173,move174,move175,move176,move177,move178,move179,move180,move181,move182,move183,move184,move185,move186,move187,move188,move189,move190,move191,move192,move193,move194,move195,move196,move197,move198,move199,move200,move201,move202,move203,move204,move205,move206,move207,move208,move209,move210,move211,move212,move213,move214,move215,move216,move217,move218,move219,move220,move221,move222,move223,move224,move225,move226,move227,move228,move229,move230,move231,move232,move233,move234,move235,move236,move237,move238,move239,move240,move241,move242,move243,move244,move245,move246,move247,move248,move249,move250,move251,move252,move253]
private def pick (i : Fin 254) : Motion (catalogue 8131) := moves[i.val]?.getD core0
def motion (i : Nat) := pick (Fin.ofNat 254 i)
theorem agreement (i : Nat) : Agree (motion i) (rawMotion i) := by
  let k := Fin.ofNat 254 i
  exact ⟨(by decide +kernel : ∀ (j : Fin 254) (v : Hat),((pick j).hats v).val=(rawPick j).hat v.val) k,
    (by decide +kernel : ∀ (j : Fin 254) (u : Fin 8),(pick j).slot u=(rawPick j).slot u) k,
    (by decide +kernel : ∀ (j : Fin 254) (u : Fin 8),(pick j).reverse u=(rawPick j).reverse.testBit u.val) k⟩

end Levine.BookPair.Verified.Orbit8131
