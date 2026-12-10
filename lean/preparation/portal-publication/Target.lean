import Mathlib

-- Perfect two-element s-spanning set (note.tex, Section 6): the coefficient
-- map (x, y) ↦ x•a + y•b is a bijection from the Lee ball |x| + |y| ≤ s onto G.
def BBPerfectPair {G : Type} [AddCommGroup G] (s : ℕ) (a b : G) : Prop :=
  a ≠ b ∧ ∀ g : G, ∃! p : ℤ × ℤ, |p.1| + |p.2| ≤ (s : ℤ) ∧ p.1 • a + p.2 • b = g

-- Counterexample to the printed multiplier domain d ∈ ℤ_{2s+1} for s = 2:
-- {2, 10} ⊂ ℤ/13 is perfect, equals 5•{2,3} with 5 a unit mod 13, but equals
-- no d•{2,3} with 0 ≤ d ≤ 4.
def wishpool_target_prop : Prop :=
  BBPerfectPair 2 (2 : ZMod 13) 10 ∧
  ({2, 10} : Finset (ZMod 13)) = {5 * 2, 5 * 3} ∧ IsUnit (5 : ZMod 13) ∧
  ∀ d : ℕ, d ≤ 4 → ({2, 10} : Finset (ZMod 13)) ≠ {(d : ZMod 13) * 2, (d : ZMod 13) * 3}
