-- trureturing-ref: 28ebd83de70cc263bb273b1f5140cffafc25301c
import Target
import D5.S0.Certificates.Hypergraphs.OrientationEntropyBalance

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S0.Certificates.Hypergraphs.OrientationEntropyBalance.result
  intro n m r hnm hrn hr E hE hmax v₁ v₂
  exact (abs_le.mp (h n m r hnm hrn hr E hE hmax v₁ v₂)).2
