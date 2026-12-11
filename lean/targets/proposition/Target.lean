import Mathlib

private abbrev PanchromaticPairingHypergraph (V : Type) [DecidableEq V] := Finset (Finset V)

private def Panchromatic {V : Type} [Fintype V] [DecidableEq V]
    (H : PanchromaticPairingHypergraph V) (k : Nat) (c : V -> Fin k) : Prop :=
  ∀ e ∈ H, e.image c = Finset.univ

private def Bipanchromatic {V : Type} [Fintype V] [DecidableEq V]
    (H : PanchromaticPairingHypergraph V) (k : Nat) (c : V -> Fin k) : Prop :=
  Panchromatic H k c ∧
    ∀ color : Fin k, 2 <= (Finset.univ.filter fun v => c v = color).card

private def singletonCount {V : Type} [Fintype V] [DecidableEq V]
    {k : Nat} (c : V -> Fin k) : Nat :=
  (Finset.univ.filter fun color =>
    (Finset.univ.filter fun v => c v = color).card = 1).card

private def IsPanchromaticMaximum {V : Type} [Fintype V] [DecidableEq V]
    (H : PanchromaticPairingHypergraph V) (p : Nat) : Prop :=
  (Exists fun c : V -> Fin p => Panchromatic H p c) ∧
    ∀ k : Nat, (Exists fun c : V -> Fin k => Panchromatic H k c) -> k <= p

private def IsBipanchromaticMaximum {V : Type} [Fintype V] [DecidableEq V]
    (H : PanchromaticPairingHypergraph V) (b : Nat) : Prop :=
  (Exists fun c : V -> Fin b => Bipanchromatic H b c) ∧
    ∀ k : Nat, (Exists fun c : V -> Fin k => Bipanchromatic H k c) -> k <= b

private def IsSingletonMinimum {V : Type} [Fintype V] [DecidableEq V]
    (H : PanchromaticPairingHypergraph V) (p a : Nat) : Prop :=
  (Exists fun c : V -> Fin p => Panchromatic H p c ∧ singletonCount c = a) ∧
    ∀ c : V -> Fin p, Panchromatic H p c -> a <= singletonCount c

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (H : PanchromaticPairingHypergraph V) (p b a : Nat),
    IsPanchromaticMaximum H p ->
    IsBipanchromaticMaximum H b ->
    IsSingletonMinimum H p a ->
    b = p - a ⌈/⌉ 2
