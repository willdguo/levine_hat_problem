import Levine.BookPairPriceProgram
import Mathlib.Data.Fin.Basic

/-! Each edge uses three bits for its slot and four for each endpoint.
The terminal digit distinguishes every allowed length, including zero. -/

namespace Levine.BookPair.PriceSearch
open Program
open private unpack from Levine.BookPairNumericTicket

private theorem positive_tag (ts : List Edge) : 0<tag ts := by
  induction ts with
  | nil => decide
  | cons t ts ih => simp only [tag];omega

private theorem lower_fields (k : Nat) (u : Fin 8) (a b : Nat) (ha : a<16) (hb : b<16) (pos : 0<k) :
    let z := 2048*k+256*u.val+16*a+b
    z≠1 ∧ (z >>> 8)%8=u.val ∧ (z >>> 4)%16=a ∧ z%16=b ∧ (z >>> 11)=k := by
  dsimp only
  have bounds := u.isLt
  simp only [Nat.shiftRight_eq_div_pow]
  change 2048*k+256*u.val+16*a+b≠1 ∧
    (2048*k+256*u.val+16*a+b)/256%8=u.val ∧
    (2048*k+256*u.val+16*a+b)/16%16=a ∧
    (2048*k+256*u.val+16*a+b)%16=b ∧
    (2048*k+256*u.val+16*a+b)/2048=k
  omega

private theorem unpack_tag (fuel : Nat) (ts : List Edge) (len : ts.length≤fuel)
    (small : ∀ t ∈ts,t.2.1<16 ∧ t.2.2<16) : unpack fuel (tag ts)=ts := by
  induction fuel generalizing ts with
  | zero =>
    cases ts with
    | nil => rfl
    | cons t ts => simp at len
  | succ fuel ih =>
    cases ts with
    | nil => simp [tag,unpack]
    | cons t ts =>
      obtain ⟨u,a,b⟩ := t
      obtain ⟨ha,hb⟩ := small (u,a,b) List.mem_cons_self
      have fields := lower_fields (tag ts) u a b ha hb (positive_tag ts)
      dsimp only at fields
      have enough : ts.length≤fuel := Nat.le_of_succ_le_succ len
      have tail := ih ts enough (fun t mem => small t (List.mem_cons_of_mem _ mem))
      simp only [tag,unpack,fields.1,if_false,fields.2.1,fields.2.2.1,fields.2.2.2.1,fields.2.2.2.2,tail]
      have eu : Fin.ofNat 8 u.val=u := Fin.ext (Nat.mod_eq_of_lt u.isLt)
      rw [eu]

private theorem bounded_sound (fuel : Nat) (ts : List Edge) (h : bounded fuel ts=true) :
    ts.length≤fuel ∧ ∀ t∈ts,t.2.1<16 ∧ t.2.2<16 := by
  induction fuel generalizing ts with
  | zero => cases ts with
    | nil => simp
    | cons t ts => contradiction
  | succ fuel ih => cases ts with
    | nil => simp
    | cons t ts =>
      obtain ⟨small,tail⟩ := Bool.and_eq_true_iff.mp h
      obtain ⟨len,all⟩ := ih ts tail
      refine ⟨Nat.succ_le_succ len,?_⟩
      intro a mem
      rcases List.mem_cons.mp mem with rfl | later
      · exact of_decide_eq_true small
      · exact all _ later

/-- A matching packed key recovers every slot and both endpoints of each arrow. -/
theorem PriceLedger.rawTermsAgree_sound (L : PriceLedger) (j : Nat) (ts : List Edge)
    (ok : L.rawTermsAgree j ts=true) : (L.numericTicket j).terms=ts := by
  by_cases single : j<8*L.singleWidth
  · exact beq_iff_eq.mp (by simpa only [rawTermsAgree,single,if_true] using ok)
  · simp only [rawTermsAgree,single,if_false,Bool.and_eq_true_iff] at ok
    obtain ⟨len,small⟩ := bounded_sound _ _ ok.1
    simp only [numericTicket,single,if_false,beq_iff_eq.mp ok.2]
    exact unpack_tag 8 ts len small

end Levine.BookPair.PriceSearch
