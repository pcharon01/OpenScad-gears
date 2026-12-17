#!/bin/bash
# OPENSCAD_LIBRARY_PATH="$HOME/.local/share/OpenSCAD/libraries/";

if [[ -z "${OPENSCAD_LIBRARY_PATH}" ]]; then
    OPENSCAD_LIBRARY_PATH="$HOME/.local/share/OpenSCAD/libraries/";
fi;

case $1 in
  uninstall)
    rm -rv $OPENSCAD_LIBRARY_PATH/openscad_gears;
    ;;

  *)
    mkdir -pv $OPENSCAD_LIBRARY_PATH/openscad_gears;

    cp -v src/*.scad $OPENSCAD_LIBRARY_PATH/openscad_gears;
    ;;
esac;