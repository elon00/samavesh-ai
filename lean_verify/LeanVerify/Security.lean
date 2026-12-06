import LeanVerify.Invariants
namespace LeanVerify
theorem samavesh_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : samavesh_aiExecute st n c sig = none := by
  simp [samavesh_aiExecute, hP]

theorem samavesh_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    samavesh_aiExecute st n c false = none := by
  simp [samavesh_aiExecute]

theorem samavesh_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : samavesh_aiExecute st n c sig = none := by
  unfold samavesh_aiExecute
  rw [hSeen]
  simp
end LeanVerify
