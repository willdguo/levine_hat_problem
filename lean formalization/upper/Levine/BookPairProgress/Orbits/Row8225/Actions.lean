import Levine.BookPairCatalogue
import Levine.BookPairProgress.Orbits.Row8225.References
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit8225
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def values : State → Fin 9 → Int := ![![336,336,-96,-96,-96,-96,-96,-96,-96],![-48,-48,96,-96,96,-96,96,-96,96],![-336,336,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0],![-48,-48,-96,96,96,-96,-96,96,96],![-48,-48,96,96,-96,-96,96,96,-96],![-48,-48,-96,-96,-96,96,96,96,96],![-48,-48,96,-96,96,96,-96,96,-96],![48,-48,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0],![-48,-48,-96,96,96,96,96,-96,-96],![-48,-48,96,96,-96,96,-96,-96,96],![192,144,-48,-48,-48,-48,-48,-48,-48],![-192,144,48,-48,48,-48,48,-48,48],![-192,144,48,-48,48,-48,48,-48,48],![192,144,-48,-48,-48,-48,-48,-48,-48],![0,-48,48,48,-48,-48,48,48,-48],![0,-48,-48,48,48,-48,-48,48,48],![0,-48,-48,48,48,-48,-48,48,48],![0,-48,48,48,-48,-48,48,48,-48],![0,-48,-48,-48,-48,48,48,48,48],![0,-48,48,-48,48,48,-48,48,-48],![0,-48,48,-48,48,48,-48,48,-48],![0,-48,-48,-48,-48,48,48,48,48],![0,-48,48,48,-48,48,-48,-48,48],![0,-48,-48,48,48,48,48,-48,-48],![0,-48,-48,48,48,48,48,-48,-48],![0,-48,48,48,-48,48,-48,-48,48]]
private theorem readValues (i : State) (v : Fin (catalogue 8225).count) : (catalogue 8225).coefficient i v=values i v :=
  (by decide +kernel : ∀ (s : State) (t : Fin (catalogue 8225).count),(catalogue 8225).coefficient s t=values s t) i v

private def old0 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,3,4,5,6,7,8]
  invFun := ![0,1,2,3,4,5,6,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state0 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca307b9ac5a928398a418820 i.val)
private def core0 : Motion (catalogue 8225) where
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
  toFun := ![0,1,2,3,4,7,8,5,6]
  invFun := ![0,1,2,3,4,7,8,5,6]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state1 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4deb38ffbbc9ca30398a45a9287b9ac18820 i.val)
private def core1 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9658743210 0xfedcba9658743210 (by decide +kernel) (by decide +kernel)
  old := old1
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb3e688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state1
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state1 x) (old1 y)) i v).trans
      (readValues (state1 i) (old1 v)).symm)
  phase := by decide +kernel

private def old2 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,8,5,4,3,6,7,2]
  invFun := ![0,1,8,5,4,3,6,7,2]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state2 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcbdab4deb389ca307b9ac214c74254b18820 i.val)
private def core2 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9276345810 0xfedcba9276345810 (by decide +kernel) (by decide +kernel)
  old := old2
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf9ab08 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state2
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state2 x) (old2 y)) i v).trans
      (readValues (state2 i) (old2 v)).symm)
  phase := by decide +kernel

private def old3 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,8,5,4,7,2,3,6]
  invFun := ![0,1,6,7,4,3,8,5,2]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state3 (i : State) : State := Fin.ofNat 32 (entry 5 0xdeb38bdab4ffbbc9ca304254b214c77b9ac18820 i.val)
private def core3 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9632745810 0xfedcba9258347610 (by decide +kernel) (by decide +kernel)
  old := old3
  slot := fun u=>Fin.ofNat 8 (entry 3 0x6beb08 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state3
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state3 x) (old3 y)) i v).trans
      (readValues (state3 i) (old3 v)).symm)
  phase := by decide +kernel

private def old4 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,7,4,3,8,5,2]
  invFun := ![0,1,8,5,4,7,2,3,6]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state4 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4ffbbcdeb389ca30398a4635cf4254b18820 i.val)
private def core4 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9258347610 0xfedcba9632745810 (by decide +kernel) (by decide +kernel)
  old := old4
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb1af88 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state4
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state4 x) (old4 y)) i v).trans
      (readValues (state4 i) (old4 v)).symm)
  phase := by decide +kernel

private def old5 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,7,4,5,2,3,8]
  invFun := ![0,1,6,7,4,5,2,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state5 (i : State) : State := Fin.ofNat 32 (entry 5 0xdeb38ffbbcbdab49ca304254b635cf398a418820 i.val)
private def core5 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9832547610 0xfedcba9832547610 (by decide +kernel) (by decide +kernel)
  old := old5
  slot := fun u=>Fin.ofNat 8 (entry 3 0x6acf88 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state5
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state5 x) (old5 y)) i v).trans
      (readValues (state5 i) (old5 v)).symm)
  phase := by decide +kernel

private def old6 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,3,2,5,8,7,6]
  invFun := ![0,1,4,3,2,5,8,7,6]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state6 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9ddeb38b5e959ca3073d8d5a92831c8518820 i.val)
private def core6 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9678523410 0xfedcba9678523410 (by decide +kernel) (by decide +kernel)
  old := old6
  slot := fun u=>Fin.ofNat 8 (entry 3 0xbbc298 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state6
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state6 x) (old6 y)) i v).trans
      (readValues (state6 i) (old6 v)).symm)
  phase := by decide +kernel

private def old7 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,3,2,7,6,5,8]
  invFun := ![0,1,4,3,2,7,6,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state7 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95deb38f7f9d9ca3031c855a92873d8d18820 i.val)
private def core7 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9856723410 0xfedcba9856723410 (by decide +kernel) (by decide +kernel)
  old := old7
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf2e298 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state7
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state7 x) (old7 y)) i v).trans
      (readValues (state7 i) (old7 v)).symm)
  phase := by decide +kernel

private def old8 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,5,2,3,8,7,4]
  invFun := ![0,1,4,5,8,3,2,7,6]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state8 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9db5e95deb389ca3073d8d290e64254b18820 i.val)
private def core8 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9478325610 0xfedcba9672385410 (by decide +kernel) (by decide +kernel)
  old := old8
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb8af18 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state8
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state8 x) (old8 y)) i v).trans
      (readValues (state8 i) (old8 v)).symm)
  phase := by decide +kernel

private def old9 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,5,2,7,4,3,8]
  invFun := ![0,1,4,7,6,3,2,5,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state9 (i : State) : State := Fin.ofNat 32 (entry 5 0xdeb38b5e95f7f9d9ca304254b290e673d8d18820 i.val)
private def core9 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9834725610 0xfedcba9852367410 (by decide +kernel) (by decide +kernel)
  old := old9
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2aef18 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state9
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state9 x) (old9 y)) i v).trans
      (readValues (state9 i) (old9 v)).symm)
  phase := by decide +kernel

private def old10 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,8,7,2,3,6,5,4]
  invFun := ![0,1,4,5,8,7,6,3,2]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state10 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95f7f9ddeb389ca3031c856b1ee4254b18820 i.val)
private def core10 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9456327810 0xfedcba9236785410 (by decide +kernel) (by decide +kernel)
  old := old10
  slot := fun u=>Fin.ofNat 8 (entry 3 0xf0ab98 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state10
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state10 x) (old10 y)) i v).trans
      (readValues (state10 i) (old10 v)).symm)
  phase := by decide +kernel

private def old11 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,8,7,2,5,4,3,6]
  invFun := ![0,1,4,7,6,5,8,3,2]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state11 (i : State) : State := Fin.ofNat 32 (entry 5 0xdeb38f7f9db5e959ca304254b6b1ee31c8518820 i.val)
private def core11 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9634527810 0xfedcba9238567410 (by decide +kernel) (by decide +kernel)
  old := old11
  slot := fun u=>Fin.ofNat 8 (entry 3 0x2bcb98 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state11
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state11 x) (old11 y)) i v).trans
      (readValues (state11 i) (old11 v)).symm)
  phase := by decide +kernel

private def old12 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,3,8,5,2,7,4]
  invFun := ![0,1,6,3,8,5,2,7,4]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state12 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9dd6f19bdab49ca3073d8d52d09398a418820 i.val)
private def core12 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9472583610 0xfedcba9472583610 (by decide +kernel) (by decide +kernel)
  old := old12
  slot := fun u=>Fin.ofNat 8 (entry 3 0x78cea8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state12
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state12 x) (old12 y)) i v).trans
      (readValues (state12 i) (old12 v)).symm)
  phase := by decide +kernel

private def old13 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,6,3,8,7,4,5,2]
  invFun := ![0,1,8,3,6,7,2,5,4]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state13 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4d6f19f7f9d9ca30398a452d0973d8d18820 i.val)
private def core13 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9254783610 0xfedcba9452763810 (by decide +kernel) (by decide +kernel)
  old := old13
  slot := fun u=>Fin.ofNat 8 (entry 3 0x31eea8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state13
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state13 x) (old13 y)) i v).trans
      (readValues (state13 i) (old13 v)).symm)
  phase := by decide +kernel

private def old14 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,5,8,3,2,7,6]
  invFun := ![0,1,6,5,2,3,8,7,4]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state14 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7f9dbdab4d6f199ca3073d8d214c74a16a18820 i.val)
private def core14 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9672385410 0xfedcba9478325610 (by decide +kernel) (by decide +kernel)
  old := old14
  slot := fun u=>Fin.ofNat 8 (entry 3 0x7ba328 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state14
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state14 x) (old14 y)) i v).trans
      (readValues (state14 i) (old14 v)).symm)
  phase := by decide +kernel

private def old15 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,5,8,7,6,3,2]
  invFun := ![0,1,8,7,2,3,6,5,4]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state15 (i : State) : State := Fin.ofNat 32 (entry 5 0xd6f19bdab4f7f9d9ca304a16a214c773d8d18820 i.val)
private def core15 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9236785410 0xfedcba9456327810 (by decide +kernel) (by decide +kernel)
  old := old15
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe9e328 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state15
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state15 x) (old15 y)) i v).trans
      (readValues (state15 i) (old15 v)).symm)
  phase := by decide +kernel

private def old16 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,7,8,3,4,5,6]
  invFun := ![0,1,2,5,6,7,8,3,4]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state16 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4f7f9dd6f199ca30398a46b1ee4a16a18820 i.val)
private def core16 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9654387210 0xfedcba9438765210 (by decide +kernel) (by decide +kernel)
  old := old16
  slot := fun u=>Fin.ofNat 8 (entry 3 0x33a7a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state16
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state16 x) (old16 y)) i v).trans
      (readValues (state16 i) (old16 v)).symm)
  phase := by decide +kernel

private def old17 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,7,8,5,6,3,4]
  invFun := ![0,1,2,7,8,5,6,3,4]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state17 (i : State) : State := Fin.ofNat 32 (entry 5 0xd6f19f7f9dbdab49ca304a16a6b1ee398a418820 i.val)
private def core17 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9436587210 0xfedcba9436587210 (by decide +kernel) (by decide +kernel)
  old := old17
  slot := fun u=>Fin.ofNat 8 (entry 3 0xe8c7a8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state17
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state17 x) (old17 y)) i v).trans
      (readValues (state17 i) (old17 v)).symm)
  phase := by decide +kernel

private def old18 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,8,3,6,5,4,7,2]
  invFun := ![0,1,8,3,6,5,4,7,2]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state18 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcd6f19b5e959ca307b9ac52d0931c8518820 i.val)
private def core18 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9274563810 0xfedcba9274563810 (by decide +kernel) (by decide +kernel)
  old := old18
  slot := fun u=>Fin.ofNat 8 (entry 3 0x39cab8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state18
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state18 x) (old18 y)) i v).trans
      (readValues (state18 i) (old18 v)).symm)
  phase := by decide +kernel

private def old19 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,8,3,6,7,2,5,4]
  invFun := ![0,1,6,3,8,7,4,5,2]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state19 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95d6f19ffbbc9ca3031c8552d097b9ac18820 i.val)
private def core19 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9452763810 0xfedcba9254783610 (by decide +kernel) (by decide +kernel)
  old := old19
  slot := fun u=>Fin.ofNat 8 (entry 3 0x70eab8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state19
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state19 x) (old19 y)) i v).trans
      (readValues (state19 i) (old19 v)).symm)
  phase := by decide +kernel

private def old20 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,5,6,3,4,7,8]
  invFun := ![0,1,2,5,6,3,4,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state20 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcb5e95d6f199ca307b9ac290e64a16a18820 i.val)
private def core20 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9874365210 0xfedcba9874365210 (by decide +kernel) (by decide +kernel)
  old := old20
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3aa738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state20
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state20 x) (old20 y)) i v).trans
      (readValues (state20 i) (old20 v)).symm)
  phase := by decide +kernel

private def old21 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,2,5,6,7,8,3,4]
  invFun := ![0,1,2,7,8,3,4,5,6]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state21 (i : State) : State := Fin.ofNat 32 (entry 5 0xd6f19b5e95ffbbc9ca304a16a290e67b9ac18820 i.val)
private def core21 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9438765210 0xfedcba9654387210 (by decide +kernel) (by decide +kernel)
  old := old21
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa8e738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state21
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state21 x) (old21 y)) i v).trans
      (readValues (state21 i) (old21 v)).symm)
  phase := by decide +kernel

private def old22 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,7,6,3,2,5,8]
  invFun := ![0,1,6,5,2,7,4,3,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state22 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5e95ffbbcd6f199ca3031c85635cf4a16a18820 i.val)
private def core22 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9852367410 0xfedcba9834725610 (by decide +kernel) (by decide +kernel)
  old := old22
  slot := fun u=>Fin.ofNat 8 (entry 3 0x72a3b8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state22
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state22 x) (old22 y)) i v).trans
      (readValues (state22 i) (old22 v)).symm)
  phase := by decide +kernel

private def old23 : Fin 9 ≃ Fin 9 where
  toFun := ![0,1,4,7,6,5,8,3,2]
  invFun := ![0,1,8,7,2,5,4,3,6]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state23 (i : State) : State := Fin.ofNat 32 (entry 5 0xd6f19ffbbcb5e959ca304a16a635cf31c8518820 i.val)
private def core23 : Motion (catalogue 8225) where
  hats := hatPermutation 0xfedcba9238567410 0xfedcba9634527810 (by decide +kernel) (by decide +kernel)
  old := old23
  slot := fun u=>Fin.ofNat 8 (entry 3 0xa9c3b8 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state23
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 9),values x y=values (state23 x) (old23 y)) i v).trans
      (readValues (state23 i) (old23 v)).symm)
  phase := by decide +kernel

private def move0 := core0.fresh (hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move1 := core6.fresh (hatPermutation 0xfedcba9678523410 0xfedcba9678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move2 := core2.fresh (hatPermutation 0xfedcba9276345810 0xfedcba9276345810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move3 := core3.fresh (hatPermutation 0xfedcba9632745810 0xfedcba9258347610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move4 := core16.fresh (hatPermutation 0xfedcba9654387210 0xfedcba9438765210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move5 := core17.fresh (hatPermutation 0xfedcba9436587210 0xfedcba9436587210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move6 := core12.fresh (hatPermutation 0xfedcba9472583610 0xfedcba9472583610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move7 := core1.fresh (hatPermutation 0xfedcba9658743210 0xfedcba9658743210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move8 := core13.fresh (hatPermutation 0xfedcba9254783610 0xfedcba9452763810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move9 := core8.fresh (hatPermutation 0xfedcba9478325610 0xfedcba9672385410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move10 := core9.fresh (hatPermutation 0xfedcba9834725610 0xfedcba9852367410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move11 := core14.fresh (hatPermutation 0xfedcba9672385410 0xfedcba9478325610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move12 := core4.fresh (hatPermutation 0xfedcba9258347610 0xfedcba9632745810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move13 := core5.fresh (hatPermutation 0xfedcba9832547610 0xfedcba9832547610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move14 := core15.fresh (hatPermutation 0xfedcba9236785410 0xfedcba9456327810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move15 := core7.fresh (hatPermutation 0xfedcba9856723410 0xfedcba9856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move16 := core18.fresh (hatPermutation 0xfedcba9274563810 0xfedcba9274563810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move17 := core19.fresh (hatPermutation 0xfedcba9452763810 0xfedcba9254783610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move18 := core22.fresh (hatPermutation 0xfedcba9852367410 0xfedcba9834725610 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move19 := core23.fresh (hatPermutation 0xfedcba9238567410 0xfedcba9634527810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move20 := core20.fresh (hatPermutation 0xfedcba9874365210 0xfedcba9874365210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move21 := core10.fresh (hatPermutation 0xfedcba9456327810 0xfedcba9236785410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move22 := core21.fresh (hatPermutation 0xfedcba9438765210 0xfedcba9654387210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move23 := core11.fresh (hatPermutation 0xfedcba9634527810 0xfedcba9238567410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move24 := core6.fresh (hatPermutation 0xfedcb9a678523410 0xfedcb9a678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move25 := core7.fresh (hatPermutation 0xfedcb9a856723410 0xfedcb9a856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move26 := core6.fresh (hatPermutation 0xfedc9ab678523410 0xfedc9ab678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move27 := core6.fresh (hatPermutation 0xfedc9ba678523410 0xfedca9b678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move28 := core7.fresh (hatPermutation 0xfedc9ba856723410 0xfedca9b856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move29 := core7.fresh (hatPermutation 0xfedc9ab856723410 0xfedc9ab856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move30 := core6.fresh (hatPermutation 0xfedcab9678523410 0xfedcab9678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move31 := core6.fresh (hatPermutation 0xfedca9b678523410 0xfedc9ba678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move32 := core7.fresh (hatPermutation 0xfedca9b856723410 0xfedc9ba856723410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move33 := core6.fresh (hatPermutation 0xfeda9bc678523410 0xfed9acb678523410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move34 := core2.fresh (hatPermutation 0xfedcb9a276345810 0xfedcb9a276345810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move35 := core2.fresh (hatPermutation 0xfedcab9276345810 0xfedcab9276345810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move36 := core2.fresh (hatPermutation 0xfedca9b276345810 0xfedc9ba276345810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move37 := core2.fresh (hatPermutation 0xfedc9ba276345810 0xfedca9b276345810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move38 := core2.fresh (hatPermutation 0xfedbac9276345810 0xfedacb9276345810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move39 := core10.fresh (hatPermutation 0xfedcb9a456327810 0xfedcb9a236785410 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move40 := core15.fresh (hatPermutation 0xfedcb9a236785410 0xfedcb9a456327810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move41 := core17.fresh (hatPermutation 0xfedcb9a436587210 0xfedcb9a436587210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move42 := core15.fresh (hatPermutation 0xfedca9b236785410 0xfedc9ba456327810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move43 := core17.fresh (hatPermutation 0xfedc9ba436587210 0xfedca9b436587210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move44 := core15.fresh (hatPermutation 0xfedc9ab236785410 0xfedc9ab456327810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move45 := core15.fresh (hatPermutation 0xfedcab9236785410 0xfedcab9456327810 (by decide +kernel) (by decide +kernel)) (by decide +kernel)

private def moves : Array (Motion (catalogue 8225)) := #[move0,move1,move2,move3,move4,move5,move6,move7,move8,move9,move10,move11,move12,move13,move14,move15,move16,move17,move18,move19,move20,move21,move22,move23,move24,move25,move26,move27,move28,move29,move30,move31,move32,move33,move34,move35,move36,move37,move38,move39,move40,move41,move42,move43,move44,move45]
private def pick (i : Fin 46) : Motion (catalogue 8225) := moves[i.val]?.getD core0
def motion (i : Nat) := pick (Fin.ofNat 46 i)
theorem agreement (i : Nat) : Agree (motion i) (rawMotion i) := by
  let k := Fin.ofNat 46 i
  exact ⟨(by decide +kernel : ∀ (j : Fin 46) (v : Hat),((pick j).hats v).val=(rawPick j).hat v.val) k,
    (by decide +kernel : ∀ (j : Fin 46) (u : Fin 8),(pick j).slot u=(rawPick j).slot u) k,
    (by decide +kernel : ∀ (j : Fin 46) (u : Fin 8),(pick j).reverse u=(rawPick j).reverse.testBit u.val) k⟩

end Levine.BookPair.Verified.Orbit8225
