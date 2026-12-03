import Levine.LowSignedUniform

/-! A row verifies the signed uniform price simultaneously for the
1,024 normalized orientations of one ordered-endpoint layout. -/
namespace Levine.LowSigned
open Anchor CutSpace FiniteGame

structure UniformRow (bank : ℕ → Profile) where
  stars : List ℕ
  layout : Layout
  tags : Array ℕ
  shape : layout.Reads stars
  checked : layout.uniformOK bank tags 0=true

theorem UniformRow.rejects {bank : ℕ → Profile} (s : UniformRow bank) (z : Fin 1024)
    {n : ℕ} {i j : Point → Fin n} (real : (Terminal.Signature.mk z.val s.stars).Realizes i j) (f : Word n → Four →ₗ[Bit] Bit) :
    ¬GraphRelabel.High i j f := s.layout.rejects_signature (fun _ => 1) z ⟨0,by decide⟩
      (s.layout.uniform_paid bank s.tags 0 s.checked z (by simp)) s.stars s.shape real f

end Levine.LowSigned
