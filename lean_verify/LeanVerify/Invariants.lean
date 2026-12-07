import LeanVerify.Transitions
namespace LeanVerify
def malaysia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= malaysia_sovereign_aiQuotaCap
end LeanVerify
