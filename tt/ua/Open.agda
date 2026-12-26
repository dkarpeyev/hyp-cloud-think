{-# OPTIONS --without-K #-}
module Open where
open import Stuck

apJ : {A B : Set} (f : A → B) {x y : A} → x ≡ y → f x ≡ f y
apJ f {x} {y} p = J (λ z _ → f x ≡ f z) refl y p

zero+ : (n : Nat) → (zero + n) ≡ n
zero+ n = refl

+zero : (n : Nat) → (n + zero) ≡ n
+zero zero    = refl
+zero (suc k) = apJ suc (+zero k)

two : Nat
two = suc (suc zero)

move : (P : Bool → Set) (b : Bool) → P (not (not b)) → P b
move P b u = transport P (notnot b) u

data _⊎_ (A B : Set) : Set where
  inl : A → A ⊎ B
  inr : B → A ⊎ B

split : (b : Bool) → (b ≡ true) ⊎ (b ≡ false)
split true  = inl refl
split false = inr refl

record Σ (A : Set) (B : A → Set) : Set where
  constructor _,_
  field fst : A
        snd : B fst
open Σ

preimage : (b : Bool) → Σ Bool (λ c → not c ≡ b)
preimage b = not b , notnot b
