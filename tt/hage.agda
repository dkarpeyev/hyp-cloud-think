{-# OPTIONS --no-import-sorts #-}
module hage where


open import Agda.Primitive renaming (Set to Type)
open import Data.Nat using (ℕ)


data Var : Type where
   var : ℕ -> Var


varidx : Var -> ℕ
varidx (var n) = n


data Term : Type where
   zero : Term
   var :  Var -> Term
   succ : Term -> Term
   _+_ : Term -> Term -> Term
   _·_ : Term -> Term -> Term


data Formula : Type where
   _⩧_ : Term -> Term -> Formula            -- ctrl+. e
   ⊥̇ : Formula                              -- ctrl+. f   (or \bot \^.)
   _→̇_ : Formula -> Formula -> Formula      -- ctrl+. i   (or \to \^.)
   _⩑_ : Formula -> Formula -> Formula      -- ctrl+. a
   _⩒_ : Formula -> Formula -> Formula      -- ctrl+. o
   Π̇ : Formula -> Formula                   -- ctrl+. p   (or \Pi \^.)
   Σ̇ : Formula -> Formula                   -- ctrl+. s   (or \Sigma \^.)


-- Contexts: the hypotheses of an entailment. The newest formula is on the right,
-- so Γ , A is Γ with A added, as in the textbook rule  Γ, A ⊢ B / Γ ⊢ A → B.
data Cxt : Type where
   ∅ : Cxt                                  -- empty context rendered as \emptyset
   _,_ : Cxt -> Formula -> Cxt


-- A isin Γ: the formula A occurs in Γ. A proof says where:
-- here = the newest hypothesis, there p = skip the newest and look further back (p).
data _isin_ : Formula -> Cxt -> Type where
   here  : {Γ : Cxt} {A : Formula} -> A isin (Γ , A)
   there : {Γ : Cxt} {A B : Formula} -> A isin Γ -> A isin (Γ , B)

data Entailment : Type where
   _⊢̇_ : Cxt -> Formula -> Entailment            -- ctrl+. t   (or \|- \^.)


data Derivation : Entailment -> Type where

   hyp     : {Γ : Cxt} {A : Formula}   -> A isin Γ -> Derivation (Γ ⊢̇ A)
   →-intro : {Γ : Cxt} {A B : Formula} -> Derivation ((Γ , A) ⊢̇ B) -> Derivation (Γ ⊢̇ (A →̇ B))
   →-elim  : {Γ : Cxt} {A B : Formula} -> Derivation (Γ ⊢̇ (A →̇ B)) -> Derivation (Γ ⊢̇ A) -> Derivation (Γ ⊢̇ B)


infixl 6 _+_
infixl 7 _·_
infix  4 _⩧_
infixr 3 _⩑_
infixr 2 _⩒_
infixr 1 _→̇_
infixl 0 _,_
infix -1 _⊢̇_






