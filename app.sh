# FIXED: dedupe on the stable event id
handle() {
  case " $SEEN " in *" $1 "*) return ;; esac
  SEEN="$SEEN $1"
  CHARGES=$((CHARGES + 1))
}
