Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9533C606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EMbB9Jqq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95D97112651;
	Wed, 16 Dec 2026 09:39:09 +0000 (UTC)
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com
 [209.85.161.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9664411232B
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:54:12 +0000 (UTC)
Received: by mail-oo1-f70.google.com with SMTP id
 006d021491bc7-71e03f31ff9so578982eaf.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 13:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797371652; x=1797976452;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zbMW+n5kyV12zr4TtTy7hxMLixvPStLS4MYB5Q1mJpY=;
 b=EMbB9JqqBZKSeNXN5clyfMvM0xstX4CMjk1a2cdCxG8hh97pBHIhWZkOBtv7cdVSnc
 VuXoKCVNrSJMjPW0uDiA86lopXl3wIzirO0FB2m3ja/dIwjbLhCNUr6FpelvV6eHrfvx
 Z/T35vV/O0qJ3ve61qo/0B+jFqokjwPSOJMPhWL1e6gvdI2Wm4ZZmXOF1eooTlv9EyU4
 XDb8a6Sqne89PUdekj5QRs1egy13657pxg/8TxIg4haId8o7CvrfzV5ICGS30q2PlUin
 YNF+pq47WFkVR42dtTTM6s9ohlo1rgxN8aNotllhyHE9+dXySZZU6+hZRgo5McmXsFZU
 i5GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797371652; x=1797976452;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zbMW+n5kyV12zr4TtTy7hxMLixvPStLS4MYB5Q1mJpY=;
 b=1/tj8HE5iiFFPzxAkW4ad0UPSSENYxIPjItItdRBbPv5W/HvNHYG6oOg7P6I/G8WOV
 rojecXyrGmFRQ1KWlEmVYqtHMzjxbRfA2QRPHH+LF0ms48/Ce8UVU8wv67Tpg/ZkfLfJ
 JsZWj7/UnmURxE+KZSlsuY1xESTuKmU2aQhvZy6N7Lzgd6vKG5YI+WkYyB68fIQM135O
 8iqYvgpigFcxSnfLdRmds9uiHBtV8sDIi4t9WSEZvN2P2BmMgH/kqOU3JiCZ82z6DheT
 mW6An4Upgzrqwi7dTpWuHWRbZjA0z/qeZUOiTSUWlxczbOd5rjFJ6nJU3fIRVuGm71mT
 V1Jg==
X-Gm-Message-State: AB4q+uHA4/J1oTxLiFjX8Iyu5b1ref9nyPM39QdoSNC8rbD69TMLyPEe
 +259qUzzGSPuJSVX70hNqZkZbuSXiKHhGRzWCRu1xyWznhB4Y4FCX+NJH//padWV+3XySNTfXA0
 Zk7t2LA1DVWZB1aPQ6ZfTGSkz/b7D3pSU6H+xySKSVBpN3s5laYSl58ss1Snd3HkxVqI0zMlj3H
 4/2+M9qJrniLdWG5L1pUxkaAfHdUNzy/Iig8iuOTiJTf9wAXGsv3S/jyTH
X-Received: from ilnv4.prod.google.com ([2002:a92:c804:0:b0:53c:f2dd:1e17])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:83d8:20b0:71b:bfdb:69c5 with SMTP id
 006d021491bc7-71f69c4bae6mr363579eaf.53.1797371651528; 
 Tue, 15 Dec 2026 13:54:11 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:48 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-3-dmatlack@google.com>
Subject: [PATCH v3 02/20] PCI: Add accessors for the saved configuration space
 header
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>,
 Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, David Matlack <dmatlack@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Jason Gunthorpe <jgg@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>,
 Kenneth Feng <kenneth.feng@amd.com>, 
 Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
 Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 16 Dec 2026 09:39:08 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
and change the configuration space header that pci_save_state() saved,
and use pci_saved_config_set_dword() in pci_std_update_resource() instead
of writing pci_dev.saved_config_space[] directly.

The PCI core is about to change how it stores a device's saved
configuration space, so code outside the PCI core must stop accessing
saved_config_space[] directly. Export pci_saved_config_get_dword() for
amdgpu, which writes the saved header back by hand after a reset.
pci_saved_config_set_dword() is only needed inside the PCI core.

For now, both accept only DWORD-aligned offsets within the header and
are backed by saved_config_space[].

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/Makefile       |  3 +-
 drivers/pci/pci.h          |  2 ++
 drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
 drivers/pci/setup-res.c    |  4 +--
 include/linux/pci.h        |  1 +
 5 files changed, 63 insertions(+), 3 deletions(-)
 create mode 100644 drivers/pci/saved-config.c

diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
index e8d003cb6757..55a32db2566f 100644
--- a/drivers/pci/Makefile
+++ b/drivers/pci/Makefile
@@ -5,7 +5,8 @@
 obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
 				   remove.o pci.o pci-driver.o search.o \
 				   rebar.o rom.o setup-res.o irq.o vpd.o \
-				   setup-bus.o vc.o mmap.o devres.o
+				   setup-bus.o vc.o mmap.o devres.o \
+				   saved-config.o
 
 obj-$(CONFIG_PCI)		+= msi/
 obj-$(CONFIG_PCI)		+= pcie/
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 8fc4b18738bf..f703a00a3e41 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
 struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 						   u16 cap);
 
+void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
+
 #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
 #define PCI_PM_D3HOT_WAIT       10	/* msec */
 #define PCI_PM_D3COLD_WAIT      100	/* msec */
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
new file mode 100644
index 000000000000..8c0addc496c4
--- /dev/null
+++ b/drivers/pci/saved-config.c
@@ -0,0 +1,56 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Saved configuration space.
+ *
+ * pci_save_state() saves a device's configuration space header, and
+ * pci_restore_state() writes it back. Code that needs to read or change the
+ * saved values in between uses the accessors below, so that it does not
+ * depend on how the PCI core stores them.
+ */
+
+#include <linux/pci.h>
+
+#include "pci.h"
+
+static bool pci_saved_config_valid_off(unsigned int off)
+{
+	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
+			     !IS_ALIGNED(off, sizeof(u32)));
+}
+
+/**
+ * pci_saved_config_get_dword - get the saved value of a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ *
+ * Only the configuration space header can be read with this, i.e. @off must
+ * be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ *
+ * Return: the value of the register saved by pci_save_state(), or 0 if @off
+ * is not valid.
+ */
+u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
+{
+	if (!pci_saved_config_valid_off(off))
+		return 0;
+
+	return dev->saved_config_space[off / sizeof(u32)];
+}
+EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
+
+/**
+ * pci_saved_config_set_dword - change the saved value of a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ * @val: value to save
+ *
+ * Only the configuration space header can be changed with this, i.e. @off
+ * must be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ */
+void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
+{
+	if (!pci_saved_config_valid_off(off))
+		return;
+
+	dev->saved_config_space[off / sizeof(u32)] = val;
+}
diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 376f09630a4a..539d276c1248 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -102,7 +102,7 @@ static void pci_std_update_resource(struct pci_dev *dev, int resno)
 	}
 
 	pci_write_config_dword(dev, reg, new);
-	dev->saved_config_space[reg / 4] = new;
+	pci_saved_config_set_dword(dev, reg, new);
 	pci_read_config_dword(dev, reg, &check);
 
 	if ((new ^ check) & mask) {
@@ -113,7 +113,7 @@ static void pci_std_update_resource(struct pci_dev *dev, int resno)
 	if (res->flags & IORESOURCE_MEM_64) {
 		new = region.start >> 16 >> 16;
 		pci_write_config_dword(dev, reg + 4, new);
-		dev->saved_config_space[(reg + 4) / 4] = new;
+		pci_saved_config_set_dword(dev, reg + 4, new);
 		pci_read_config_dword(dev, reg + 4, &check);
 		if (check != new) {
 			pci_err(dev, "%s: error updating (high %#010x != %#010x)\n",
diff --git a/include/linux/pci.h b/include/linux/pci.h
index c77bfcc1d759..a8075a246b18 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1541,6 +1541,7 @@ int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state);
 int pci_load_and_free_saved_state(struct pci_dev *dev,
 				  struct pci_saved_state **state);
+u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off);
 int pci_platform_power_transition(struct pci_dev *dev, pci_power_t state);
 int pci_set_power_state(struct pci_dev *dev, pci_power_t state);
 int pci_set_power_state_locked(struct pci_dev *dev, pci_power_t state);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

