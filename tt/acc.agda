open import Agda.Primitive renaming (Set to Type)

-- O : intro
data O : Type where
  𝟎     : O
  ω^_+_ : O → O → O

-- O : elim + ι
O-elim : (P : O → Type) → P 𝟎
       → ((a b : O) → P a → P b → P (ω^ a + b))
       → (t : O) → P t
O-elim P z s 𝟎          = z
O-elim P z s (ω^ a + b) = s a b (O-elim P z s a) (O-elim P z s b)

-- _<_ : intro
data _<_ : O → O → Type where
  <-𝟎  : (a b : O)                     → 𝟎 < ω^ a + b
  <-tl : (a b₁ b₂ : O)     → b₁ < b₂   → (ω^ a  + b₁) < (ω^ a  + b₂)
  <-hd : (a₁ b₁ a₂ b₂ : O) → a₁ < a₂   → (ω^ a₁ + b₁) < (ω^ a₂ + b₂)

-- _<_ : elim + ι
<-elim : (P : (x y : O) → x < y → Type)
       → ((a b : O) → P 𝟎 (ω^ a + b) (<-𝟎 a b))
       → ((a b₁ b₂ : O)(p : b₁ < b₂) → P b₁ b₂ p
            → P (ω^ a + b₁) (ω^ a + b₂) (<-tl a b₁ b₂ p))
       → ((a₁ b₁ a₂ b₂ : O)(p : a₁ < a₂) → P a₁ a₂ p
            → P (ω^ a₁ + b₁) (ω^ a₂ + b₂) (<-hd a₁ b₁ a₂ b₂ p))
       → (x y : O)(r : x < y) → P x y r
<-elim P m₀ mₜ mₕ .𝟎 .(ω^ a + b)   (<-𝟎 a b)         = m₀ a b
<-elim P m₀ mₜ mₕ .(ω^ a + b₁) .(ω^ a + b₂) (<-tl a b₁ b₂ p) =
  mₜ a b₁ b₂ p (<-elim P m₀ mₜ mₕ b₁ b₂ p)
<-elim P m₀ mₜ mₕ .(ω^ a₁ + b₁) .(ω^ a₂ + b₂) (<-hd a₁ b₁ a₂ b₂ p) =
  mₕ a₁ b₁ a₂ b₂ p (<-elim P m₀ mₜ mₕ a₁ a₂ p)

-- Acc : intro
data Acc (x : O) : Type where
  acc : ((y : O) → y < x → Acc y) → Acc x

-- Acc : elim + ι
Acc-elim : (P : O → Type)
         → ((x : O) → ((y : O) → y < x → P y) → P x)
         → (x : O) → Acc x → P x
Acc-elim P φ x (acc h) = φ x (λ y p → Acc-elim P φ y (h y p))