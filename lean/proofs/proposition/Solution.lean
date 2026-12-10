-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S0.Certificates.OeisA380680BilateralModFourRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, hannaA380680Coefficient,
    D5.S0.Certificates.OeisA380680BilateralModFourRefutation.claim, D5.S0.Certificates.OeisA380680BilateralModFourRefutation.a] using
    D5.S0.Certificates.OeisA380680BilateralModFourRefutation.result
