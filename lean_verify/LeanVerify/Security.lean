import LeanVerify.Invariants
namespace LeanVerify
theorem malaysia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : malaysia_sovereign_aiExecute st n c sig = none := by
  simp [malaysia_sovereign_aiExecute, hP]

theorem malaysia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    malaysia_sovereign_aiExecute st n c false = none := by
  simp [malaysia_sovereign_aiExecute]

theorem malaysia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : malaysia_sovereign_aiExecute st n c sig = none := by
  unfold malaysia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
