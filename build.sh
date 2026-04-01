#!/bin/bash
cd "$(dirname "$0")"

if [ "$1" = "3D" ]; then

    FlexSDK/bin/mxmlc src/Scratch.as \
      -load-config+=config-11.6.xml \
      -output=bin/Scratch.swf \
      -target-player=11.6 \
      -swf-version=19 \
      -static-link-runtime-shared-libraries=true \
      -default-size=800,600

else

    FlexSDK/bin/mxmlc src/Scratch.as \
      -load-config+=config-10.2.xml \
      -output=bin/ScratchFor10.2.swf \
      -target-player=10.2 \
      -swf-version=11 \
      -static-link-runtime-shared-libraries=true \
      -default-size=800,600

fi