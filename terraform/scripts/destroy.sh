if [[ -n "$(tofu state list)" ]]; then
    for state in $(tofu state list); do
        tofu destroy
    done
else
    echo "No state files detected in $(pwd)"
fi
