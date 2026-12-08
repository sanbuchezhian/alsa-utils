# ALSA Utilities for QNX Sound

This repository contains QNX-specific adaptations of selected
utilities from the Advanced Linux Sound Architecture (ALSA)
project.

The implementation is based on ALSA utilities version 1.2.9.

## Upstream Project

Original repository:
https://github.com/alsa-project/alsa-utils


## Version Information

- QNX Sound Version: 1.1.0
- Upstream ALSA Version: 1.2.9

## Supported Utilities

The following ALSA utilities have been adapted for QNX:

### aplay
### amixer
### speaker-test

## QNX Adaptations

The original ALSA utilities have been modified to support
the QNX operating system.

The adaptations include:

- QNX-specific source code modifications.
- QNX-specific build configuration.
- Removal of utilities not included in this port.

## Building

The utilities are built using QNX-specific Makefiles.

Each utility contains its own build configuration,
including common.mk.

Refer to the individual utility directories for
the corresponding build files.

## License

This project is derived from the ALSA utilities project.

## Notes

This repository contains QNX-specific adaptations of
ALSA utilities v1.2.9.

It is maintained separately from the upstream ALSA
utilities project.
