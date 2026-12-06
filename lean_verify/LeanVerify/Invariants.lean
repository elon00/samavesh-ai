import LeanVerify.Transitions
namespace LeanVerify
def samavesh_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= samavesh_aiQuotaCap
end LeanVerify
