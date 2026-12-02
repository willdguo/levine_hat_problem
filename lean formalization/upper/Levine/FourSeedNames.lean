import Levine.FourSeedMachine
import Levine.GraphReduction

namespace Levine.FourSeed
open Anchor CutSpace

set_option maxHeartbeats 1400000

private theorem read_digit (low digit high weight base : Nat) (small : low<weight)
    (bounded : digit<base) (eight : digit<8) :
    (((low+weight*(digit+base*high))/weight)%base)%8=digit := by
  rw [Nat.add_mul_div_left _ _ (by omega),Nat.div_eq_of_lt small,Nat.zero_add,
    Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt bounded,Nat.mod_eq_of_lt eight]

theorem encode_spec (p : Name → Name) (hb : ∀ a,(p a).val ≤ a.val) :
    encode p < 40320 ∧ ∀ a,nameAt (encode p) a=p a := by
  have b0 : (p 0).val ≤ 0 := hb 0
  have b1 : (p 1).val ≤ 1 := hb 1
  have b2 : (p 2).val ≤ 2 := hb 2
  have b3 : (p 3).val ≤ 3 := hb 3
  have b4 : (p 4).val ≤ 4 := hb 4
  have b5 : (p 5).val ≤ 5 := hb 5
  have b6 : (p 6).val ≤ 6 := hb 6
  have b7 : (p 7).val ≤ 7 := hb 7
  constructor
  · unfold encode
    omega
  · intro a
    apply Fin.ext
    fin_cases a
    · change ((encode p/1)%1)%8=(p 0).val
      have eq : encode p=(0)+1*((p 0).val+1*(((p 1).val) + (2*(p 2).val) + (6*(p 3).val) + (24*(p 4).val) + (120*(p 5).val) + (720*(p 6).val) + (5040*(p 7).val))) := by unfold encode; omega
      rw [eq]
      exact read_digit _ _ _ _ _ (by omega) (by omega) (p 0).isLt
    · change ((encode p/1)%2)%8=(p 1).val
      have eq : encode p=(((p 0).val))+1*((p 1).val+2*(((p 2).val) + (3*(p 3).val) + (12*(p 4).val) + (60*(p 5).val) + (360*(p 6).val) + (2520*(p 7).val))) := by unfold encode; omega
      rw [eq]
      exact read_digit _ _ _ _ _ (by omega) (by omega) (p 1).isLt
    · change ((encode p/2)%3)%8=(p 2).val
      have eq : encode p=(((p 0).val) + ((p 1).val))+2*((p 2).val+3*(((p 3).val) + (4*(p 4).val) + (20*(p 5).val) + (120*(p 6).val) + (840*(p 7).val))) := by unfold encode; omega
      rw [eq]
      exact read_digit _ _ _ _ _ (by omega) (by omega) (p 2).isLt
    · change ((encode p/6)%4)%8=(p 3).val
      have eq : encode p=(((p 0).val) + ((p 1).val) + (2*(p 2).val))+6*((p 3).val+4*(((p 4).val) + (5*(p 5).val) + (30*(p 6).val) + (210*(p 7).val))) := by unfold encode; omega
      rw [eq]
      exact read_digit _ _ _ _ _ (by omega) (by omega) (p 3).isLt
    · change ((encode p/24)%5)%8=(p 4).val
      have eq : encode p=(((p 0).val) + ((p 1).val) + (2*(p 2).val) + (6*(p 3).val))+24*((p 4).val+5*(((p 5).val) + (6*(p 6).val) + (42*(p 7).val))) := by unfold encode; omega
      rw [eq]
      exact read_digit _ _ _ _ _ (by omega) (by omega) (p 4).isLt
    · change ((encode p/120)%6)%8=(p 5).val
      have eq : encode p=(((p 0).val) + ((p 1).val) + (2*(p 2).val) + (6*(p 3).val) + (24*(p 4).val))+120*((p 5).val+6*(((p 6).val) + (7*(p 7).val))) := by unfold encode; omega
      rw [eq]
      exact read_digit _ _ _ _ _ (by omega) (by omega) (p 5).isLt
    · change ((encode p/720)%7)%8=(p 6).val
      have eq : encode p=(((p 0).val) + ((p 1).val) + (2*(p 2).val) + (6*(p 3).val) + (24*(p 4).val) + (120*(p 5).val))+720*((p 6).val+7*(((p 7).val))) := by unfold encode; omega
      rw [eq]
      exact read_digit _ _ _ _ _ (by omega) (by omega) (p 6).isLt
    · change ((encode p/5040)%8)%8=(p 7).val
      have eq : encode p=(((p 0).val) + ((p 1).val) + (2*(p 2).val) + (6*(p 3).val) + (24*(p 4).val) + (120*(p 5).val) + (720*(p 6).val))+5040*((p 7).val+8*(0)) := by unfold encode; omega
      rw [eq]
      exact read_digit _ _ _ _ _ (by omega) (by omega) (p 7).isLt

/-- The eight positions list actual hats. Several positions may name the same hat. -/
def hats {n : ℕ} (i j : Point → Fin n) (seed : Seed → Point) : Name → Fin n :=
  ![i (seed 0),j (seed 0),i (seed 1),j (seed 1),i (seed 2),j (seed 2),i (seed 3),j (seed 3)]

@[simp] theorem hats_left {n : ℕ} (i j : Point → Fin n) (seed : Seed → Point) (a : Seed) :
    hats i j seed (left a)=i (seed a) := by fin_cases a <;> rfl

@[simp] theorem hats_right {n : ℕ} (i j : Point → Fin n) (seed : Seed → Point) (a : Seed) :
    hats i j seed (right a)=j (seed a) := by fin_cases a <;> rfl

private def positions {n : ℕ} (p : Name → Fin n) (k : Fin n) := Finset.univ.filter (fun a => p a=k)

/-- A hat occurring at a seed endpoint is named by the position of its first occurrence. -/
noncomputable def index {n : ℕ} (p : Name → Fin n) (k : Fin n) : Name :=
  if h : (positions p k).Nonempty then (positions p k).min' h else 0

@[simp] theorem back {n : ℕ} (p : Name → Fin n) (a : Name) : p (index p (p a))=p a := by
  have ha : a∈positions p (p a) := by simp [positions]
  rw [index,dif_pos ⟨a,ha⟩]
  exact (Finset.mem_filter.mp (Finset.min'_mem (positions p (p a)) ⟨a,ha⟩)).2

theorem index_le {n : ℕ} (p : Name → Fin n) (a : Name) : (index p (p a)).val≤a.val := by
  have ha : a∈positions p (p a) := by simp [positions]
  rw [index,dif_pos ⟨a,ha⟩]
  exact Finset.min'_le _ _ ha

theorem back_of_mem {n : ℕ} (p : Name → Fin n) {k : Fin n} (h : k∈Set.range p) :
    p (index p k)=k := by obtain ⟨a,rfl⟩ := h; exact back p a

noncomputable def normalized {n : ℕ} (p : Name → Fin n) := encode (fun a => index p (p a))

theorem normalized_lt {n : ℕ} (p : Name → Fin n) : normalized p<40320 :=
  (encode_spec _ (index_le p)).1

@[simp] theorem normalized_name {n : ℕ} (p : Name → Fin n) (a : Name) :
    nameAt (normalized p) a=index p (p a) := (encode_spec _ (index_le p)).2 a

theorem normalized_valid {n : ℕ} (i j : Point → Fin n) (nonloop : ∀ v,i v≠j v)
    (seed : Seed → Point) : valid (normalized (hats i j seed))=true := by
  unfold valid
  apply Bool.and_eq_true_iff.mpr
  constructor
  · apply List.all_eq_true.mpr
    intro a _
    simp
  · apply List.all_eq_true.mpr
    intro a _
    simp only [normalized_name,hats_left,hats_right,bne_iff_ne]
    intro eq
    have e := congrArg (hats i j seed) eq
    have hi := back (hats i j seed) (left a)
    have hj := back (hats i j seed) (right a)
    rw [hats_left] at hi
    rw [hats_right] at hj
    exact nonloop _ (hi.symm.trans (e.trans hj))

end Levine.FourSeed
