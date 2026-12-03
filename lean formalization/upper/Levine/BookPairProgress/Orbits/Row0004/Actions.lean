import Levine.BookPairCatalogue
import Levine.BookPairProgress.Orbits.Row0004.References
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit0004
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def values : State → Fin 11 → Int := ![![336,336,-96,-96,-96,-96,-96,-48,-48,-48,-48],![-48,-48,-96,-96,-96,96,96,48,48,48,48],![-336,336,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![-48,-48,96,-96,96,-96,96,-48,48,-48,48],![-48,-48,96,-96,96,96,-96,48,-48,48,-48],![-48,-48,-96,96,96,-96,-96,48,48,48,48],![-48,-48,-96,96,96,96,96,-48,-48,-48,-48],![48,-48,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![-48,-48,96,96,-96,-96,96,48,-48,48,-48],![-48,-48,96,96,-96,96,-96,-48,48,-48,48],![144,144,-96,-96,-96,0,0,-48,-48,48,48],![144,144,-96,-96,-96,0,0,48,48,-48,-48],![-144,144,0,0,0,0,0,0,0,0,0],![-144,144,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![-48,-48,96,-96,96,0,0,-48,48,48,-48],![-48,-48,96,-96,96,0,0,48,-48,-48,48],![-48,-48,-96,96,96,0,0,48,48,-48,-48],![-48,-48,-96,96,96,0,0,-48,-48,48,48],![48,-48,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![48,-48,0,0,0,0,0,0,0,0,0],![-48,-48,96,96,-96,0,0,48,-48,-48,48],![-48,-48,96,96,-96,0,0,-48,48,48,-48]]
private theorem readValues (i : State) (v : Fin (catalogue 4).count) : (catalogue 4).coefficient i v=values i v :=
  (by decide +kernel : ∀ (s : State) (t : Fin (catalogue 4).count),(catalogue 4).coefficient s t=values s t) i v

private def old0 : Fin 11 ≃ Fin 11 where
  toFun := ![0,1,2,3,4,5,6,7,8,9,10]
  invFun := ![0,1,2,3,4,5,6,7,8,9,10]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state0 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca307b9ac5a928398a418820 i.val)
private def core0 : Motion (catalogue 4) where
  hats := hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)
  old := old0
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state0
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 11),values x y=values (state0 x) (old0 y)) i v).trans
      (readValues (state0 i) (old0 v)).symm)
  phase := by decide +kernel

private def old1 : Fin 11 ≃ Fin 11 where
  toFun := ![0,1,2,3,4,5,6,9,10,7,8]
  invFun := ![0,1,2,3,4,5,6,9,10,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state1 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7fbcdeb19b5eb49ca117b9ac5a928398a418820 i.val)
private def core1 : Motion (catalogue 4) where
  hats := hatPermutation 0xfedcb87a96543210 0xfedcb87a96543210 (by decide +kernel) (by decide +kernel)
  old := old1
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state1
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 11),values x y=values (state1 x) (old1 y)) i v).trans
      (readValues (state1 i) (old1 v)).symm)
  phase := by decide +kernel

private def old2 : Fin 11 ≃ Fin 11 where
  toFun := ![0,1,2,3,4,6,5,8,7,10,9]
  invFun := ![0,1,2,3,4,6,5,8,7,10,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state2 (i : State) : State := Fin.ofNat 32 (entry 5 0xf7fbcdeb38b5eb49ca3073dac5a92831ca418820 i.val)
private def core2 : Motion (catalogue 4) where
  hats := hatPermutation 0xfedcb9a785643210 0xfedcb9a785643210 (by decide +kernel) (by decide +kernel)
  old := old2
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state2
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 11),values x y=values (state2 x) (old2 y)) i v).trans
      (readValues (state2 i) (old2 v)).symm)
  phase := by decide +kernel

private def old3 : Fin 11 ≃ Fin 11 where
  toFun := ![0,1,2,3,4,6,5,10,9,8,7]
  invFun := ![0,1,2,3,4,6,5,10,9,8,7]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state3 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb19bdab49ca1173dac5a92831ca418820 i.val)
private def core3 : Motion (catalogue 4) where
  hats := hatPermutation 0xfedcb789a5643210 0xfedcb789a5643210 (by decide +kernel) (by decide +kernel)
  old := old3
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state3
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 11),values x y=values (state3 x) (old3 y)) i v).trans
      (readValues (state3 i) (old3 v)).symm)
  phase := by decide +kernel

private def old4 : Fin 11 ≃ Fin 11 where
  toFun := ![0,1,2,4,3,5,6,8,7,10,9]
  invFun := ![0,1,2,4,3,5,6,8,7,10,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state4 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4deb38ffbbc9ca30398a45a9287b9ac18820 i.val)
private def core4 : Motion (catalogue 4) where
  hats := hatPermutation 0xfedcb9a786534210 0xfedcb9a786534210 (by decide +kernel) (by decide +kernel)
  old := old4
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb3e688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state4
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 11),values x y=values (state4 x) (old4 y)) i v).trans
      (readValues (state4 i) (old4 v)).symm)
  phase := by decide +kernel

private def old5 : Fin 11 ≃ Fin 11 where
  toFun := ![0,1,2,4,3,5,6,10,9,8,7]
  invFun := ![0,1,2,4,3,5,6,10,9,8,7]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state5 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5eb4deb19f7fbc9ca11398a45a9287b9ac18820 i.val)
private def core5 : Motion (catalogue 4) where
  hats := hatPermutation 0xfedcb789a6534210 0xfedcb789a6534210 (by decide +kernel) (by decide +kernel)
  old := old5
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb3e688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state5
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 11),values x y=values (state5 x) (old5 y)) i v).trans
      (readValues (state5 i) (old5 v)).symm)
  phase := by decide +kernel

private def old6 : Fin 11 ≃ Fin 11 where
  toFun := ![0,1,2,4,3,6,5,7,8,9,10]
  invFun := ![0,1,2,4,3,6,5,7,8,9,10]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state6 (i : State) : State := Fin.ofNat 32 (entry 5 0xb5eb4deb38f7fbc9ca3031ca45a92873dac18820 i.val)
private def core6 : Motion (catalogue 4) where
  hats := hatPermutation 0xfedcba9875634210 0xfedcba9875634210 (by decide +kernel) (by decide +kernel)
  old := old6
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb3e688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state6
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 11),values x y=values (state6 x) (old6 y)) i v).trans
      (readValues (state6 i) (old6 v)).symm)
  phase := by decide +kernel

private def old7 : Fin 11 ≃ Fin 11 where
  toFun := ![0,1,2,4,3,6,5,9,10,7,8]
  invFun := ![0,1,2,4,3,6,5,9,10,7,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state7 (i : State) : State := Fin.ofNat 32 (entry 5 0xbdab4deb19ffbbc9ca1131ca45a92873dac18820 i.val)
private def core7 : Motion (catalogue 4) where
  hats := hatPermutation 0xfedcb87a95634210 0xfedcb87a95634210 (by decide +kernel) (by decide +kernel)
  old := old7
  slot := fun u=>Fin.ofNat 8 (entry 3 0xb3e688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state7
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 11),values x y=values (state7 x) (old7 y)) i v).trans
      (readValues (state7 i) (old7 v)).symm)
  phase := by decide +kernel

private def move0 := core0.fresh (hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move1 := core4.fresh (hatPermutation 0xfedcb9a786534210 0xfedcb9a786534210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move2 := core2.fresh (hatPermutation 0xfedcb9a785643210 0xfedcb9a785643210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move3 := core1.fresh (hatPermutation 0xfedcb87a96543210 0xfedcb87a96543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move4 := core3.fresh (hatPermutation 0xfedcb789a5643210 0xfedcb789a5643210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move5 := core6.fresh (hatPermutation 0xfedcba9875634210 0xfedcba9875634210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move6 := core7.fresh (hatPermutation 0xfedcb87a95634210 0xfedcb87a95634210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move7 := core5.fresh (hatPermutation 0xfedcb789a6534210 0xfedcb789a6534210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move8 := core4.fresh (hatPermutation 0xfedbc9a786534210 0xfedbc9a786534210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move9 := core6.fresh (hatPermutation 0xfedbca9875634210 0xfedbca9875634210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move10 := core7.fresh (hatPermutation 0xfedbc87a95634210 0xfedbc87a95634210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move11 := core5.fresh (hatPermutation 0xfedbc789a6534210 0xfedbc789a6534210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move12 := core4.fresh (hatPermutation 0xfebcd9a786534210 0xfebcd9a786534210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)

private def moves : Array (Motion (catalogue 4)) := #[move0,move1,move2,move3,move4,move5,move6,move7,move8,move9,move10,move11,move12]
private def pick (i : Fin 13) : Motion (catalogue 4) := moves[i.val]?.getD core0
def motion (i : Nat) := pick (Fin.ofNat 13 i)
theorem agreement (i : Nat) : Agree (motion i) (rawMotion i) := by
  let k := Fin.ofNat 13 i
  exact ⟨(by decide +kernel : ∀ (j : Fin 13) (v : Hat),((pick j).hats v).val=(rawPick j).hat v.val) k,
    (by decide +kernel : ∀ (j : Fin 13) (u : Fin 8),(pick j).slot u=(rawPick j).slot u) k,
    (by decide +kernel : ∀ (j : Fin 13) (u : Fin 8),(pick j).reverse u=(rawPick j).reverse.testBit u.val) k⟩

end Levine.BookPair.Verified.Orbit0004
