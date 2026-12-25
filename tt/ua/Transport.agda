{-# OPTIONS --without-K #-}
module Transport where
open import Stuck using (_≡_; refl; J; transport)

transport-refl : {A : Set} (P : A → Set) {x : A} (u : P x) →
                 transport P refl u ≡ u
transport-refl P u = refl

_∙_ : {A : Set} {x y z : A} → x ≡ y → y ≡ z → x ≡ z
_∙_ {x = x} p q = transport (λ w → x ≡ w) q p

transport-∙ : {A : Set} (P : A → Set) {x y z : A}
              (p : x ≡ y) (q : y ≡ z) (u : P x) →
              transport P (p ∙ q) u ≡ transport P q (transport P p u)
transport-∙ P {y = y} p q u =
  J (λ z q → transport P (p ∙ q) u ≡ transport P q (transport P p u))
    refl _ q

natural : {A : Set} (P Q : A → Set) (h : (x : A) → P x → Q x)
          {x y : A} (p : x ≡ y) (u : P x) →
          transport Q p (h x u) ≡ h y (transport P p u)
natural P Q h {x} p u =
  J (λ y p → transport Q p (h x u) ≡ h y (transport P p u)) refl _ p

record Σ (A : Set) (B : A → Set) : Set where
  constructor _,_
  field fst : A
        snd : B fst
open Σ

singl : {A : Set} {x : A} (y : A) (p : x ≡ y) →
        _≡_ {A = Σ A (λ z → x ≡ z)} (x , refl) (y , p)
singl y p = J (λ y p → (_ , refl) ≡ (y , p)) refl y p

J' : {A : Set} {x : A} (C : (y : A) → x ≡ y → Set) →
     C x refl → (y : A) (p : x ≡ y) → C y p
J' C c y p = transport (λ s → C (fst s) (snd s)) (singl y p) c
