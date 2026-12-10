-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Topology.Separation.CameronVinodKumar

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  obtain ⟨t, _, _, _, hIso, _⟩ :=
    D5.S3.Topology.Separation.CameronVinodKumar.remark_10_9
  exact ⟨t, hIso⟩
