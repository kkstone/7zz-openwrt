include $(TOPDIR)/rules.mk

PKG_NAME:=7zz
PKG_VERSION:=26.00
PKG_RELEASE:=1

ifeq ($(ARCH),aarch64)
  PKG_ARCH:=7z_arm64
  PKG_HASH:=dfbfa2424a81c6e7dbe8786abfa4a3ca038c65ff94dad5709da09c4aed4c672d
else ifeq ($(ARCH),arm)
  PKG_ARCH:=7z_arm
  PKG_HASH:=67621791ab3a3c6a62b57732c59e147d8dd20d0f04b58d5c95b6918f78b24eb7
else ifeq ($(ARCH),i386)
  PKG_ARCH:=7z_i386
  PKG_HASH:=8280d26144ca4d332d83768bc2113386d3b2a65c6b316e8d9c2b405c2637b185
else ifeq ($(ARCH),x86_64)
  PKG_ARCH:=7z_amd64
  PKG_HASH:=4836193a032a410c3e0f3c177705ed4da51d4bfb396263add6b2d68d79cd518a
else
  PKG_HASH:=dummy
endif

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION)-$(ARCH_PACKAGES)
PKG_SOURCE_URL:=https://github.com/kkstone/7zz-openwrt/releases/download/V$(PKG_VERSION)/$(PKG_ARCH)?
UNPACK_CMD=$(CP) $(DL_DIR)/$(PKG_SOURCE) $(PKG_BUILD_DIR)/$(PKG_NAME)

PKG_LICENSE:=AGPL-3.0-only
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=kkstone <kkstone@isakura.top>

include $(INCLUDE_DIR)/package.mk

define Package/$(PKG_NAME)
  SECTION:=utils
  CATEGORY:=Utilities
  SUBMENU:=Compression
  TITLE:=File archiver with a high compression ratio
  URL:=https://7-zip.org/
  DEPENDS:=@(aarch64||arm||i386||x86_64)
endef

define Build/Compile
endef

define Package/$(PKG_NAME)/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/$(PKG_NAME) $(1)/usr/bin
	$(LN) 7zz $(1)/usr/bin/7z
endef

$(eval $(call BuildPackage,$(PKG_NAME)))
