-- trureturing-ref: d3d64fcabef9ec7557ee5adaadd879db909158e6
import Target
import D5.S3.Combinatorics.ArithmeticRamsey.GaiserZavhorodkoFour

theorem wishpool_solution : wishpool_target_prop := by
  intro k hk
  exact GaiserZavhorodko.exactEndpointFour hk
