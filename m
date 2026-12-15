Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EB5606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BpsVzo8c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9ED86112652;
	Wed, 16 Dec 2026 09:39:09 +0000 (UTC)
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFE7D112319
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:54:22 +0000 (UTC)
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-57f046962e9so779751b6e.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 13:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797371662; x=1797976462;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
 b=BpsVzo8cXao9BbgpGDRUDKamenRxNMaL6LPO4hI8OMT5Arl+NNPWi+hRXeUl5PKIDf
 Igi9hIfjH6+fqW2UbsTXtMYM8iQQkkPaJNZJ9nZlW0ZvvI2PFstFCtSxNxHxYDYLwufE
 buIGrPSUAjXqhF6BmghkTEUgxyFTlMQw9Px/VlozoHCnEQO3mb4HyVDOS/earUmSCqfM
 5JWRwO/CBzQp2PXyyG328Z+dDoM/vvVmzuB+kTuL6/BjktJaP/HDhec1bxSO/MvjHQso
 ivD6iA72cw+n2NY4DQ0JBTLLbnEQDbnaxctdFKSdLeBgM1X541DOiBNxsrCQuCh3oUiS
 9C8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797371662; x=1797976462;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
 b=baKZMjvR9aIWJ+wvdbYiWGqMXeKhMiy7+WLwGNekxFtgckOjFYmeruGmzAsnhml1iT
 htENpEH9nELLn4xuWNSp0VI4P+d4+VNN1ZZorkqfyBwIQLqaIUrHY7y54hgIwgVs77Ks
 fj/OnIxwz0uy11H5LWKuV2saxR7IMywk3M62+ZlZY+eGwnlUZoIv66PW4NTW2FHDElRr
 4ZJXX866KFgCUzCGM7t+v0ZAKWVDicju164FSGaL+qMziDoa525Srs0yEV2qWtzyMUfQ
 y2dyvBINbf4kt4W2zKb9vgTRtSOooinsN2AGgPIA2CSRVnJUNsB+IFWy8ZIsZwpJjnCI
 aM7g==
X-Gm-Message-State: AB4q+uGrNqBIMLjiG3haQjH6v1uGYJBJDk6Dmng9Tftc0H9GKSHPF4Fm
 ff1o+zf2EHwWlVKekXx8oRsBOsO+AUDF96Zyzl6xERZXn06N+/TvyqoRJbBJ/R+2LU7EVKwhzVD
 6354BsnmDMBovbch2WcISyPkyCvldTxU6929xCNighjMSVvWzxQ22WgzZVc65zyEX2y+CQ8Y0wJ
 DVZbDevr8eeE+tV6b05OQ/9BLqneSc22R2NyKdPUMt1fGI/tlthi9ls/1P
X-Received: from iow1.prod.google.com ([2002:a05:6602:6881:b0:9c4:b80b:7605])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3386:20b0:71d:a6cf:9da8 with SMTP id
 006d021491bc7-71f6797d23amr398001eaf.36.1797371661710; 
 Tue, 15 Dec 2026 13:54:21 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:57 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-12-dmatlack@google.com>
Subject: [PATCH v3 11/20] PCI/AER: Save AER state in the saved config store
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

Save and restore the AER mask, severity, capability and root command
registers through the per-device saved config store instead of a private
pci_cap_saved_state buffer.

Describe the registers in aer_saved_regs[] and drive the reservation, save,
and restore loops from it. Previously the three had to be kept in the same
order by hand, and pci_aer_init() encoded the register count as a bare 4 or
5.

Reserve the registers in pci_reserve_aer_state(), called from
pci_aer_init(). pci_aer_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pcie/aer.c | 71 +++++++++++++++++++++---------------------
 1 file changed, 36 insertions(+), 35 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 8708ca3257bb..3d088a3ca215 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -352,54 +352,62 @@ int pci_aer_clear_status(struct pci_dev *dev)
 	return pci_aer_raw_clear_status(dev);
 }
 
+/*
+ * AER registers saved and restored by the PCI core. PCI_ERR_ROOT_COMMAND is
+ * only implemented by Root Ports and Root Complex Event Collectors (PCIe
+ * r6.0, sec 7.8.4.9) and so must come last.
+ */
+static const u16 aer_saved_regs[] = {
+	PCI_ERR_UNCOR_MASK,
+	PCI_ERR_UNCOR_SEVER,
+	PCI_ERR_COR_MASK,
+	PCI_ERR_CAP,
+	PCI_ERR_ROOT_COMMAND,
+};
+
+static unsigned int aer_nr_saved_regs(struct pci_dev *dev)
+{
+	if (pcie_cap_has_rtctl(dev))
+		return ARRAY_SIZE(aer_saved_regs);
+
+	return ARRAY_SIZE(aer_saved_regs) - 1;
+}
+
 void pci_save_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	unsigned int i;
 
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_CAP, cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_read_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, cap++);
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_save_dword(dev, aer + aer_saved_regs[i]);
 }
 
 void pci_restore_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	unsigned int i;
 
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
-		return;
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_restore_dword(dev, aer + aer_saved_regs[i]);
+}
 
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_CAP, *cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_write_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, *cap++);
+static void pci_reserve_aer_state(struct pci_dev *dev)
+{
+	unsigned int i;
+
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_reserve(dev, dev->aer_cap + aer_saved_regs[i],
+					 sizeof(u32));
 }
 
 void pci_aer_init(struct pci_dev *dev)
 {
-	int n;
-
 	dev->aer_cap = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ERR);
 	if (!dev->aer_cap)
 		return;
@@ -415,14 +423,7 @@ void pci_aer_init(struct pci_dev *dev)
 	ratelimit_state_init(&dev->aer_info->nonfatal_ratelimit,
 			     DEFAULT_RATELIMIT_INTERVAL, DEFAULT_RATELIMIT_BURST);
 
-	/*
-	 * We save/restore PCI_ERR_UNCOR_MASK, PCI_ERR_UNCOR_SEVER,
-	 * PCI_ERR_COR_MASK, and PCI_ERR_CAP.  Root and Root Complex Event
-	 * Collectors also implement PCI_ERR_ROOT_COMMAND (PCIe r6.0, sec
-	 * 7.8.4.9).
-	 */
-	n = pcie_cap_has_rtctl(dev) ? 5 : 4;
-	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_ERR, sizeof(u32) * n);
+	pci_reserve_aer_state(dev);
 
 	/*
 	 * Advisory Non-Fatal Errors are masked by default (PCIe r7.0, sec
-- 
2.98.0.rc1.299.g237ac43ce3-goog

