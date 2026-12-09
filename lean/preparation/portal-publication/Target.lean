import Mathlib

open Matrix
open scoped BigOperators

abbrev DescampsQubitMatrix := Matrix (Fin 2) (Fin 2) ℂ
abbrev DescampsQubitState (N : ℕ) := (Fin N → Fin 2) → ℂ

def descampsQubitX : DescampsQubitMatrix := !![0, 1; 1, 0]

def descampsQubitZ : DescampsQubitMatrix := !![1, 0; 0, -1]

noncomputable def descampsQubitY : DescampsQubitMatrix :=
  Complex.I • (descampsQubitX * descampsQubitZ)

/-- The binary observable on the Bloch sphere with angles θ and φ. -/
noncomputable def descampsBinaryOp (θ φ : ℝ) : DescampsQubitMatrix :=
  (Real.cos θ : ℂ) • descampsQubitZ +
    (Real.sin θ : ℂ) • ((Real.cos φ : ℂ) • descampsQubitX + (Real.sin φ : ℂ) • descampsQubitY)

noncomputable def descampsBinarySet : Set DescampsQubitMatrix :=
  {A | (∃ θ φ, A = descampsBinaryOp θ φ) ∨ A = 1}

/-- The identity and the three Pauli matrices with phases in {1, -1, i, -i}. -/
noncomputable def descampsPauliSet : Set DescampsQubitMatrix :=
  {A | ∃ c ∈ ({1, -1, Complex.I, -Complex.I} : Set ℂ),
    A = c • (1 : DescampsQubitMatrix) ∨ A = c • descampsQubitX ∨
      A = c • descampsQubitY ∨ A = c • descampsQubitZ}

/-- The tensor product in the computational basis. -/
def descampsTensorOp {N : ℕ} (M : Fin N → DescampsQubitMatrix) :
    Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ :=
  Matrix.of fun x y => ∏ i, M i (x i) (y i)

/-- The common +1 eigenspace of the chosen tensor products is the line spanned by ψ. -/
def DescampsStabilizedBy {N : ℕ} (S : Set DescampsQubitMatrix) (ψ : DescampsQubitState N) :
    Prop :=
  ψ ≠ 0 ∧ ∃ (k : ℕ) (O : Fin k → Fin N → DescampsQubitMatrix), (∀ a i, O a i ∈ S) ∧
    ∀ w, (∀ a, descampsTensorOp (O a) *ᵥ w = w) ↔ ∃ c : ℂ, w = c • ψ

/-- A tensor product of single-qubit unitaries maps φ to ψ. -/
def DescampsLocallyEquivalent {N : ℕ} (ψ φ : DescampsQubitState N) : Prop :=
  ∃ U : Fin N → DescampsQubitMatrix, (∀ i, U i ∈ Matrix.unitaryGroup (Fin 2) ℂ) ∧
    ψ = descampsTensorOp U *ᵥ φ

/-- Descamps and Dakić, arXiv:2309.09815v1, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (ψ : DescampsQubitState N), DescampsStabilizedBy descampsBinarySet ψ →
    ∃ φ, DescampsStabilizedBy descampsPauliSet φ ∧ DescampsLocallyEquivalent ψ φ
