#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Usage: $0 [-y]"
    echo "Build kaizten/dijkstra:latest; -y also pushes it to Docker Hub."
}

publish=false
while (($#)); do
    case "$1" in
        -y) publish=true ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Unknown argument: $1" >&2; usage >&2; exit 1 ;;
    esac
    shift
done

project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
image="kaizten/dijkstra:latest"

docker build --tag "$image" "$project_dir/dijkstra"

if [[ "$publish" == true ]]; then
    docker push "$image"
fi
