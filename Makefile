include $(TOPDIR)/rules.mk

PKG_NAME:=7zz
PKG_VERSION:=25.00
PKG_RELEASE:=1

ifeq ($(ARCH),aarch64)
  PKG_ARCH:=7z_arm64
  PKG_HASH:=0f0f6b3cc2a8eca6365afd8284f2983480e6418b3252f9b397909ef77a00d117
else ifeq ($(ARCH),arm)
  PKG_ARCH:=7z_arm
  PKG_HASH:=4fc2d57e9db7b8b42fb2209d43cace40e940e898c2edfce86b95a05df10b19bb
else ifeq ($(ARCH),i386)
  PKG_ARCH:=7z_i386
  PKG_HASH:=450e8329550bf9b5796d5d61af32a7667117e22f44709ed71669c1200fd8251c
else ifeq ($(ARCH),x86_64)
  PKG_ARCH:=7z_amd64
  PKG_HASH:=885f5da6c5c8bfaf1feaca963eef0ff04e406d287371e8ead0debd315defe40b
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
