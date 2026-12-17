#!/usr/bin/env bash

set -euo pipefail

# ILBA - Node configuration

INFRA_NODES=(
    infra01.ilba.cat
    infra02.ilba.cat
)

STORAGE_NODES=(
    storage01.ilba.cat
    storage02.ilba.cat
    storage03.ilba.cat
)

WORKER_NODES=(
    worker01.ilba.cat
    worker02.ilba.cat
    worker03.ilba.cat
    worker04.ilba.cat
)

case "${1:---check}" in

    --check)
        echo "ILBA - Current node configuration"
        ;;

    --apply)
        echo "ILBA - Checking nodes"

        oc get nodes \
            "${INFRA_NODES[@]}" \
            "${STORAGE_NODES[@]}" \
            "${WORKER_NODES[@]}" -o name

        echo "ILBA - Configuring infrastructure nodes"

        oc label nodes "${INFRA_NODES[@]}" \
            node-role.kubernetes.io/infra= \
            --overwrite

        echo "ILBA - Configuring storage nodes"

        oc label nodes "${STORAGE_NODES[@]}" \
            node-role.kubernetes.io/storage= \
            --overwrite

        echo "ILBA - Configuring worker nodes"

        oc label nodes "${WORKER_NODES[@]}" \
            node-role.kubernetes.io/worker= \
            --overwrite
        ;;

    *)
        echo "Usage: $0 [--check|--apply]"
        exit 1
        ;;

esac

echo
echo "ILBA - Node roles"

oc get nodes

echo
echo "ILBA - Node taints"

oc get nodes \
    -o custom-columns='NAME:.metadata.name,TAINTS:.spec.taints'
