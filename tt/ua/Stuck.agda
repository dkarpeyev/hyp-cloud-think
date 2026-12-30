{-# OPTIONS --without-K #-}
module Stuck where

open import Agda.Primitive using (Level; _⊔_; lsuc)

data Bool : Set where
  true false : Bool

data Nat : Set where
  zero : Nat
  suc  : Nat → Nat

data _≡_ {l : Level} {A : Set l} (x : A) : A → Set l where
  refl : x ≡ x

-- J: its only computation rule is the clause for refl
J : {l m : Level} {A : Set l} {x : A}
    (C : (y : A) → x ≡ y → Set m) →
    C x refl → (y : A) (p : x ≡ y) → C y p
J C c _ refl = c

transport : {l m : Level} {A : Set l} (P : A → Set m)
            {x y : A} → x ≡ y → P x → P y
transport P {x} {y} p = J (λ z _ → P x → P z) (λ u → u) y p

record _≃_ (A B : Set) : Set where
  constructor equiv
  field
    to      : A → B
    from    : B → A
    from-to : (a : A) → from (to a) ≡ a
    to-from : (b : B) → to (from b) ≡ b
open _≃_

-- The two consequences of univalence that we need
postulate
  ua  : {A B : Set} → A ≃ B → A ≡ B
  uaβ : {A B : Set} (e : A ≃ B) (a : A) →
        transport (λ X → X) (ua e) a ≡ to e a

not : Bool → Bool
not true  = false
not false = true

notnot : (b : Bool) → not (not b) ≡ b
notnot true  = refl
notnot false = refl

notE : Bool ≃ Bool
notE = equiv not not notnot notnot

t : Bool
t = transport (λ X → X) (ua notE) true

t-is-false : t ≡ false
t-is-false = uaβ notE true

if_then_else_ : {A : Set} → Bool → A → A → A
if true  then x else y = x
if false then x else y = y

n : Nat
n = if t then zero else suc zero

_+_ : Nat → Nat → Nat
zero  + m = m
suc k + m = suc (k + m)

ap : {A B : Set} (f : A → B) {x y : A} → x ≡ y → f x ≡ f y
ap f refl = refl

n-is-one : n ≡ suc zero
n-is-one = ap (λ b → if b then zero else suc zero) t-is-false
