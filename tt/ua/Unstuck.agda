{-# OPTIONS --cubical #-}
module Unstuck where

open import Agda.Primitive.Cubical
  renaming (primIMax to _∨_; primIMin to _∧_; primINeg to ~_; primTransp to transp)
open import Agda.Builtin.Cubical.Path using (_≡_)
open import Agda.Builtin.Cubical.Glue
open Helpers using (fiber)
open import Agda.Builtin.Bool
open import Agda.Builtin.Nat
open import Agda.Builtin.Sigma

refl : {A : Set} {x : A} → x ≡ x
refl {x = x} = λ i → x

transport : {A B : Set} → A ≡ B → A → B
transport p a = transp (λ i → p i) i0 a

idEquiv : (B : Set) → B ≃ B
idEquiv B .fst b = b
idEquiv B .snd .equiv-proof y .fst = y , refl
idEquiv B .snd .equiv-proof y .snd (x , p) i = p (~ i) , λ j → p (~ i ∨ j)

ua : {A B : Set} → A ≃ B → A ≡ B
ua {A} {B} e i = primGlue B {φ = i ∨ ~ i}
  (λ { (i = i0) → A ; (i = i1) → B })
  (λ { (i = i0) → e ; (i = i1) → idEquiv B })

not : Bool → Bool
not true  = false
not false = true

notnot : (b : Bool) → not (not b) ≡ b
notnot true  = refl
notnot false = refl

contract : (x : Bool) {y : Bool} (p : not x ≡ y) →
           _≡_ {A = fiber not y} (not y , notnot y) (x , p)
contract x p = transp (λ i → _≡_ {A = fiber not (p i)}
                        (not (p i) , notnot (p i)) (x , λ j → p (i ∧ j))) i0 (base x)
  where
  base : (x : Bool) → _≡_ {A = fiber not (not x)}
           (not (not x) , notnot (not x)) (x , refl)
  base true  = refl
  base false = refl

notE : Bool ≃ Bool
notE .fst = not
notE .snd .equiv-proof y .fst = not y , notnot y
notE .snd .equiv-proof y .snd (x , p) = contract x p

t : Bool
t = transport (ua notE) true

t-is-false : t ≡ false
t-is-false = refl

if_then_else_ : {A : Set} → Bool → A → A → A
if true  then x else y = x
if false then x else y = y

n : Nat
n = if t then 0 else 1

n-is-one : n ≡ 1
n-is-one = refl
