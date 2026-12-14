import Mathlib.Data.Int.Basic

def toppGridPoint := Fin 3 → ℤ

def toppStep (p q : toppGridPoint) : Prop :=
  ∃ a : Fin 3, (p a + 1 = q a ∨ q a + 1 = p a) ∧
    ∀ b : Fin 3, b ≠ a → p b = q b

def toppBend (p : ℕ → toppGridPoint) (i : ℕ) : Prop :=
  ∃ a : Fin 3, p i a ≠ p (i + 1) a ∧ p (i + 1) a = p (i + 2) a

def toppRoute (p : ℕ → toppGridPoint) (m : ℕ) (s t : toppGridPoint) : Prop :=
  0 < m ∧ p 0 = s ∧ p m = t ∧
  (∀ i : ℕ, i < m → toppStep (p i) (p (i + 1))) ∧
  (∀ i j : ℕ, i < j → j ≤ m → p i ≠ p j) ∧
  (∀ i j k : ℕ, i < j → j < k → k + 2 ≤ m →
    ¬ (toppBend p i ∧ toppBend p j ∧ toppBend p k))

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (adj : Fin n → Fin n → Prop),
    (∀ u, ¬ adj u u) →
    (∀ u v, adj u v → adj v u) →
    (∀ u, ∃ slot : Fin n → Fin 6,
      ∀ v w, adj u v → adj u w → slot v = slot w → v = w) →
    ∃ (pos : Fin n → toppGridPoint) (len : Fin n → Fin n → ℕ)
      (path : Fin n → Fin n → ℕ → toppGridPoint),
      (∀ u v, pos u = pos v → u = v) ∧
      (∀ u v, u < v → adj u v →
        toppRoute (path u v) (len u v) (pos u) (pos v)) ∧
      (∀ u v w i, u < v → adj u v → i ≤ len u v →
        path u v i = pos w → w = u ∨ w = v) ∧
      (∀ u v x y i j, u < v → adj u v → x < y → adj x y →
        (u ≠ x ∨ v ≠ y) → i ≤ len u v → j ≤ len x y →
        path u v i = path x y j →
        ∃ w, (w = u ∨ w = v) ∧ (w = x ∨ w = y) ∧ path u v i = pos w)
