Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B49606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X7UOK/9W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C02811266F;
	Wed, 16 Dec 2026 09:39:30 +0000 (UTC)
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com
 [209.85.161.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 820D6112338
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:54:20 +0000 (UTC)
Received: by mail-oo1-f70.google.com with SMTP id
 006d021491bc7-71be335b7dfso1524623eaf.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 13:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797371660; x=1797976460;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
 b=X7UOK/9WDqq49WemLBIO34Nau6FTQl34OQNMSIaxxVkIM+/Rzmz9GyYF0l0O1LhI+e
 U66K3eU4GZD6E77MhW94kjXTh5FtdbDDgFY4A8Et1m9p1054GC6vUc+zdkVY6OzCpB81
 BHOOzYJs3qmfJXHB6KPzw2sef23SqGFU2MtB1v0sYULw9f+5oU1Z2aXPF9vNzKWBAnUB
 Td6naJyb0zAwAa9mnqPmIIQHBMdsy1Qsz0mN/qEJsXIpKdEqa4B/gsjSC+L3ISqvSjGI
 N3VVivkaJ7UAc1n0ufFFaha1YMF/Ss7qwkjc4+WjkFEoFxbTbboBnjtmXKLuwgcsLUY4
 4guw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797371660; x=1797976460;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
 b=EbdQbF/FBZgUL+vG495X30JFZ3RZlNTW7e39E3Mbf5LvQ0SgFsqbPSHz3GxvaAGRMS
 CE1QLLZBtRH4yI5qLuRvcptbSn5FehGlc+fVh7IAeR5PEq9vEqo9meDTORy/oV2WSBJz
 iqSZ7kpiReuze3H1AkYuJ+POAyimdR9KExjmds9cwXyhyvbmxJKM9dq/C4goYfuYgpnk
 0ELHHtMbDgpNrGhGT8RMAu5ssj1fh1bqcYuY2ika4t/dpKk+ne7nfi/JgO/l+Xp0IbjW
 VFGSxmvBT/PiKjWWzowSqS7/PZztl2kODikrB3igt+T84fbw3uOBoegOnsvwmeI04wE2
 Ur5Q==
X-Gm-Message-State: AB4q+uHcBJSa8F/Wkz29IdUikvNsVR8zkB71QIAux9KGQfTjwGlnpRtm
 x36FXeSmwZ/Ng1h7MM6GXQ+PG9p04tWa1QSBQ6pxFd0gEpJuoSSELtma3Rka4629hosysh+r9l4
 pmsQhbyexOwK8Uk9hPBRUA7+nwbWLG5Uovq1cTAM9VZtq8c/Q8un1yEJkCkvfz5LBekYnJ8rYVp
 GjQyGwj9WXOwr7q+o7FjqI2jW4ZjdBxyZ0oh+3XYBsNyT4RWXwKg1DcGHK
X-Received: from iocou32-n2.prod.google.com
 ([2002:a05:6602:c320:20b0:9e0:f302:3530])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4207:b0:71b:2e57:16ee with SMTP id
 006d021491bc7-71f6d180e11mr404002eaf.64.1797371659346; 
 Tue, 15 Dec 2026 13:54:19 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:55 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-10-dmatlack@google.com>
Subject: [PATCH v3 09/20] PCI/ASPM: Save LTR state in the saved config store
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

Save and restore the LTR maximum latency registers through the per-device
saved config store instead of a private pci_cap_saved_state buffer.

Reserve the DWORD by its configuration space offset during device setup,
in pci_reserve_ltr_state(), and keep accessing the registers a DWORD at
a time because some devices only support DWORD access to them.

No functional change intended, other than dropping the per-capability
error messages.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c       |  8 +-------
 drivers/pci/pci.h       |  1 +
 drivers/pci/pcie/aspm.c | 28 +++++++++++++---------------
 3 files changed, 15 insertions(+), 22 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index c8884ce2d2f6..555f6fb9ffb2 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3779,15 +3779,9 @@ int pci_add_ext_cap_save_buffer(struct pci_dev *dev, u16 cap, unsigned int size)
  */
 void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 {
-	int error;
-
 	pci_reserve_pcie_state(dev);
 	pci_reserve_pcix_state(dev);
-
-	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
-					    2 * sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to allocate suspend buffer for LTR\n");
+	pci_reserve_ltr_state(dev);
 
 	pci_allocate_acs_save_buffer(dev);
 	pci_allocate_vc_save_buffers(dev);
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index ad0ae5fd0f14..df3ff5ea6e7d 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1163,6 +1163,7 @@ int pcie_retrain_link(struct pci_dev *pdev, bool use_lt);
 
 /* ASPM-related functionality we need even without CONFIG_PCIEASPM */
 void pci_save_ltr_state(struct pci_dev *dev);
+void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
 void pci_save_aspm_l1ss_state(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index ba096fb4d5a6..02185642b1fc 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -30,8 +30,6 @@
 void pci_save_ltr_state(struct pci_dev *dev)
 {
 	int ltr;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
 
 	if (!pci_is_pcie(dev))
 		return;
@@ -40,31 +38,31 @@ void pci_save_ltr_state(struct pci_dev *dev)
 	if (!ltr)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state) {
-		pci_err(dev, "no suspend buffer for LTR; ASPM issues possible after resume\n");
+	/* Some broken devices only support dword access to LTR */
+	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
+}
+
+void pci_reserve_ltr_state(struct pci_dev *dev)
+{
+	int ltr;
+
+	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
+	if (!ltr)
 		return;
-	}
 
-	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, cap);
+	pci_saved_config_reserve(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, sizeof(u32));
 }
 
 void pci_restore_ltr_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
 	int ltr;
-	u32 *cap;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
 	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state || !ltr)
+	if (!ltr)
 		return;
 
 	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, *cap);
+	pci_saved_config_restore_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
 }
 
 void pci_configure_aspm_l1ss(struct pci_dev *pdev)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

