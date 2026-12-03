import Levine.BookPairCatalogue
import Levine.BookPairProgress.Orbits.Row2922.References
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit2922
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def values : State → Fin 10 → Int := ![![336,336,-84,-84,-84,-84,-84,-84,-84,-84],![0,0,-84,-84,-84,-84,84,84,84,84],![-336,336,0,0,-84,84,0,0,0,0],![0,0,0,0,-84,84,0,0,0,0],![84,-84,0,0,84,-84,0,0,0,0],![84,-84,0,0,84,-84,0,0,0,0],![-84,-84,84,-84,84,84,-84,84,-84,84],![-84,-84,84,-84,84,84,84,-84,84,-84],![-84,-84,-84,84,84,84,-84,-84,84,84],![-84,-84,-84,84,84,84,84,84,-84,-84],![84,-84,0,0,84,-84,0,0,0,0],![84,-84,0,0,84,-84,0,0,0,0],![0,0,0,0,-84,84,0,0,0,0],![0,0,0,0,-84,84,0,0,0,0],![0,0,84,84,-84,-84,-84,84,84,-84],![0,0,84,84,-84,-84,84,-84,-84,84],![168,168,-84,-84,-84,-84,0,0,0,0],![168,168,-84,-84,-84,-84,0,0,0,0],![-168,168,0,0,-84,84,0,0,0,0],![-168,168,0,0,-84,84,0,0,0,0],![84,-84,0,0,84,-84,0,0,0,0],![84,-84,0,0,84,-84,0,0,0,0],![-84,-84,84,-84,84,84,0,0,0,0],![-84,-84,84,-84,84,84,0,0,0,0],![-84,-84,-84,84,84,84,0,0,0,0],![-84,-84,-84,84,84,84,0,0,0,0],![84,-84,0,0,84,-84,0,0,0,0],![84,-84,0,0,84,-84,0,0,0,0],![0,0,0,0,-84,84,0,0,0,0],![0,0,0,0,-84,84,0,0,0,0],![0,0,84,84,-84,-84,0,0,0,0],![0,0,84,84,-84,-84,0,0,0,0]]
private theorem readValues (i : State) (v : Fin (catalogue 2922).count) : (catalogue 2922).coefficient i v=values i v :=
  (by decide +kernel : ∀ (s : State) (t : Fin (catalogue 2922).count),(catalogue 2922).coefficient s t=values s t) i v

private def old0 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,3,4,5,6,7,8,9]
  invFun := ![0,1,2,3,4,5,6,7,8,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state0 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca307b9ac5a928398a418820 i.val)
private def core0 : Motion (catalogue 2922) where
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
  toFun := ![0,1,2,3,4,5,7,6,9,8]
  invFun := ![0,1,2,3,4,5,7,6,9,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state1 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca3073dac5a92831ca418820 i.val)
private def core1 : Motion (catalogue 2922) where
  hats := hatPermutation 0xfedcba8967543210 0xfedcba8967543210 (by decide +kernel) (by decide +kernel)
  old := old1
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state1
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state1 x) (old1 y)) i v).trans
      (readValues (state1 i) (old1 v)).symm)
  phase := by decide +kernel

private def old2 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,3,4,5,8,9,6,7]
  invFun := ![0,1,2,3,4,5,8,9,6,7]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state2 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca3073dac5a909398a418820 i.val)
private def core2 : Motion (catalogue 2922) where
  hats := hatPermutation 0xfedcba7698543210 0xfedcba7698543210 (by decide +kernel) (by decide +kernel)
  old := old2
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state2
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state2 x) (old2 y)) i v).trans
      (readValues (state2 i) (old2 v)).symm)
  phase := by decide +kernel

private def old3 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,2,3,4,5,9,8,7,6]
  invFun := ![0,1,2,3,4,5,9,8,7,6]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state3 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcdeb38bdab49ca307b9ac5a90931ca418820 i.val)
private def core3 : Motion (catalogue 2922) where
  hats := hatPermutation 0xfedcba6789543210 0xfedcba6789543210 (by decide +kernel) (by decide +kernel)
  old := old3
  slot := fun u=>Fin.ofNat 8 (entry 3 0xfac688 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state3
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state3 x) (old3 y)) i v).trans
      (readValues (state3 i) (old3 v)).symm)
  phase := by decide +kernel

private def old4 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,3,2,4,5,6,8,7,9]
  invFun := ![0,1,3,2,4,5,6,8,7,9]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state4 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcad2f6ce37a9ca307b9ac290e64a16a18820 i.val)
private def core4 : Motion (catalogue 2922) where
  hats := hatPermutation 0xfedcba9786542310 0xfedcba9786542310 (by decide +kernel) (by decide +kernel)
  old := old4
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3aa738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state4
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state4 x) (old4 y)) i v).trans
      (readValues (state4 i) (old4 v)).symm)
  phase := by decide +kernel

private def old5 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,3,2,4,5,7,9,6,8]
  invFun := ![0,1,3,2,4,5,8,6,9,7]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state5 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcad2f6ce37a9ca3073dac290c74a16a18820 i.val)
private def core5 : Motion (catalogue 2922) where
  hats := hatPermutation 0xfedcba8697542310 0xfedcba7968542310 (by decide +kernel) (by decide +kernel)
  old := old5
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3aa738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state5
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state5 x) (old5 y)) i v).trans
      (readValues (state5 i) (old5 v)).symm)
  phase := by decide +kernel

private def old6 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,3,2,4,5,8,6,9,7]
  invFun := ![0,1,3,2,4,5,7,9,6,8]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state6 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcad2f6ce37a9ca3073dac290e64256a18820 i.val)
private def core6 : Motion (catalogue 2922) where
  hats := hatPermutation 0xfedcba7968542310 0xfedcba8697542310 (by decide +kernel) (by decide +kernel)
  old := old6
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3aa738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state6
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state6 x) (old6 y)) i v).trans
      (readValues (state6 i) (old6 v)).symm)
  phase := by decide +kernel

private def old7 : Fin 10 ≃ Fin 10 where
  toFun := ![0,1,3,2,4,5,9,7,8,6]
  invFun := ![0,1,3,2,4,5,9,7,8,6]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state7 (i : State) : State := Fin.ofNat 32 (entry 5 0xffbbcad2f6ce37a9ca307b9ac290c74256a18820 i.val)
private def core7 : Motion (catalogue 2922) where
  hats := hatPermutation 0xfedcba6879542310 0xfedcba6879542310 (by decide +kernel) (by decide +kernel)
  old := old7
  slot := fun u=>Fin.ofNat 8 (entry 3 0x3aa738 u.val)
  reverse := fun u=>(0:Nat).testBit u.val
  frequency := state7
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin 10),values x y=values (state7 x) (old7 y)) i v).trans
      (readValues (state7 i) (old7 v)).symm)
  phase := by decide +kernel

private def move0 := core0.fresh (hatPermutation 0xfedcba9876543210 0xfedcba9876543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move1 := core4.fresh (hatPermutation 0xfedcba9786542310 0xfedcba9786542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move2 := core1.fresh (hatPermutation 0xfedcba8967543210 0xfedcba8967543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move3 := core2.fresh (hatPermutation 0xfedcba7698543210 0xfedcba7698543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move4 := core3.fresh (hatPermutation 0xfedcba6789543210 0xfedcba6789543210 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move5 := core6.fresh (hatPermutation 0xfedcba7968542310 0xfedcba8697542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move6 := core5.fresh (hatPermutation 0xfedcba8697542310 0xfedcba7968542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move7 := core7.fresh (hatPermutation 0xfedcba6879542310 0xfedcba6879542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)
private def move8 := core4.fresh (hatPermutation 0xfedcab9786542310 0xfedcab9786542310 (by decide +kernel) (by decide +kernel)) (by decide +kernel)

private def moves : Array (Motion (catalogue 2922)) := #[move0,move1,move2,move3,move4,move5,move6,move7,move8]
private def pick (i : Fin 9) : Motion (catalogue 2922) := moves[i.val]?.getD core0
def motion (i : Nat) := pick (Fin.ofNat 9 i)
theorem agreement (i : Nat) : Agree (motion i) (rawMotion i) := by
  let k := Fin.ofNat 9 i
  exact ⟨(by decide +kernel : ∀ (j : Fin 9) (v : Hat),((pick j).hats v).val=(rawPick j).hat v.val) k,
    (by decide +kernel : ∀ (j : Fin 9) (u : Fin 8),(pick j).slot u=(rawPick j).slot u) k,
    (by decide +kernel : ∀ (j : Fin 9) (u : Fin 8),(pick j).reverse u=(rawPick j).reverse.testBit u.val) k⟩

end Levine.BookPair.Verified.Orbit2922
