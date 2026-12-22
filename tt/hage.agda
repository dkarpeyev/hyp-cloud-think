{-# OPTIONS --no-import-sorts #-}
module hage where


open import Agda.Primitive renaming (Set to Type)
open import Data.Nat using (ℕ)


data V̇ar : Type where
   var : ℕ -> V̇ar


varidx : V̇ar -> ℕ
varidx (var n) = n


data Ṫerm : Type where
   zero : Ṫerm
   var :  V̇ar -> Ṫerm
   succ : Ṫerm -> Ṫerm
   _+_ : Ṫerm -> Ṫerm -> Ṫerm
   _·_ : Ṫerm -> Ṫerm -> Ṫerm


data Ḟormula : Type where
   _⩧_ : Ṫerm -> Ṫerm -> Ḟormula            -- ctrl+. e
   ⊥̇ : Ḟormula                              -- ctrl+. f   (or \bot \^.)
   _→̇_ : Ḟormula -> Ḟormula -> Ḟormula      -- ctrl+. i   (or \to \^.)
   _⩑_ : Ḟormula -> Ḟormula -> Ḟormula      -- ctrl+. a
   _⩒_ : Ḟormula -> Ḟormula -> Ḟormula      -- ctrl+. o
   Π̇ : Ḟormula -> Ḟormula                   -- ctrl+. p   (or \Pi \^.)
   Σ̇ : Ḟormula -> Ḟormula                   -- ctrl+. s   (or \Sigma \^.)


-- Contexts: the hypotheses of an entailment. The newest formula is on the right,
-- so Γ , A is Γ with A added, as in the textbook rule  Γ, A ⊢ B / Γ ⊢ A → B.
data Ċxt : Type where
   ∅ : Ċxt                                  -- empty context rendered as \emptyset
   _,_ : Ċxt -> Ḟormula -> Ċxt


-- A i̇sin Γ: the formula A occurs in Γ. A proof says where:
-- tail = the newest hypothesis, inside p = skip the newest and look further back (p).
data _i̇sin_ : Ḟormula -> Ċxt -> Type where
   tail   : {Γ : Ċxt} {A : Ḟormula} -> A i̇sin (Γ , A)
   inside : {Γ : Ċxt} {A B : Ḟormula} -> A i̇sin Γ -> A i̇sin (Γ , B)

data Ėntailment : Type where
   _⊢̇_ : Ċxt -> Ḟormula -> Ėntailment            -- ctrl+. t   (or \|- \^.)


data Ḋerivation : Ėntailment -> Type where

   hypothesis : {Γ : Ċxt} {A : Ḟormula}   -> A i̇sin Γ -> Ḋerivation (Γ ⊢̇ A)
   →-intro    : {Γ : Ċxt} {A B : Ḟormula} -> Ḋerivation ((Γ , A) ⊢̇ B) -> Ḋerivation (Γ ⊢̇ (A →̇ B))
   →-elim     : {Γ : Ċxt} {A B : Ḟormula} -> Ḋerivation (Γ ⊢̇ (A →̇ B)) -> Ḋerivation (Γ ⊢̇ A) -> Ḋerivation (Γ ⊢̇ B)


infixl 6 _+_
infixl 7 _·_
infix  4 _⩧_
infixr 3 _⩑_
infixr 2 _⩒_
infixr 1 _→̇_
infixl 0 _,_
infix -1 _⊢̇_






