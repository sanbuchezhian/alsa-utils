ifndef QCONFIG
QCONFIG=qconfig.mk
endif
include $(QCONFIG)

LIBS += m asound

#CPPFLAGS += -DSND_UTIL_VERSION_STR=""
EXTRA_INCVPATH= $(PROJECT_ROOT)/ $(PRODUCT_ROOT)/include
ifeq ($(__NTO_VERSION), )
#In versions earlier than 8.0 libasound is installed under lib/snd
#to allow co-existence with the io-audio version of libasound under /lib
EXTRA_LIBVPATH+=$(if $(USE_INSTALL_ROOT),$(INSTALL_ROOT_nto)/$(CPUVARDIR)/lib/snd)
EXTRA_LIBVPATH+=$(USE_ROOT_nto)/$(CPUVARDIR)/lib/snd
INSTALLDIR = usr/bin/snd
else
INSTALLDIR = usr/bin
endif

USEFILE=$(PROJECT_ROOT)/speaker-test.c
CONFIG_PATH=$(PROJECT_ROOT)/samples

define PINFO
PINFO DESCRIPTION=Speaker test
endef

include $(MKFILES_ROOT)/qmacros.mk
include $(MKFILES_ROOT)/qtargets.mk

ifeq ($(__NTO_VERSION), )
# In versions earlier than 8.0 the fortify level is not set in the default build environment
CPPFLAGS += -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2
endif
