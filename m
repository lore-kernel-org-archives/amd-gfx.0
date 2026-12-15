Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DF4606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OYI8gwNQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 123E211265B;
	Wed, 16 Dec 2026 09:39:15 +0000 (UTC)
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com
 [209.85.161.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0518F11232B
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:54:24 +0000 (UTC)
Received: by mail-oo1-f71.google.com with SMTP id
 006d021491bc7-71f0c240aeeso249357eaf.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 13:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797371663; x=1797976463;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
 b=OYI8gwNQCtoOE52VUGeestALVBg++FF1R0V7YKNcd4q5N4Lub8arlQFCIrnaE+jPvf
 Anv9I+LVZ5DiShYlhYnzVPKQHRlHywWm9FcX3hsa0mH/jmheW4qSbhE9jPoVSCoEI08p
 j0N6GZVqEh+YCkTUQ8YxW/7KWF9D9fWlj5gUft0QRmKbClQfvCwatmdAE+1/9GHoT7wp
 K3QGkgbxXHZtNwjNJZ+bcMVLJbjyZX1xHtovDg0kUXz3TTVxPo9kwZivOv9tOG6qlism
 OQ23sLPB5prxT7sxEqDj21+Ld7DDe0/uTaNVvd2s6UvzMS2iBR1H2fHbH4YhGJmHDFUH
 Atww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797371663; x=1797976463;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
 b=RqPYf818v7y97JJzc7z4ZfkR28bSsi2JYD+7Awla+plpJQK2xuBESPAOeUAP2hIi4G
 NovceIfj57YQlAUw1zBt5gzm95WqqJugy1YDUbt7Ry4vYlwCmOIGgaDMukXaUDlvgplZ
 87tBtZJ7+2Q/5IhS+2i4ikpJ9O1nQJAJGxjHoLqsdYX0NvpsA2fRshcLWNhOxOyU5cSj
 7+Xp1eptza+bz7rKILohANyyey0NgG8cTnGQnK7l524PsGH9KeR4cm0Izy/nM5kco5F+
 kI8zLC+6hfCVVziC51a1+4tVtOojK86wW1eSI6xMnFJQsnEOXPGMZSezxDeIBn1JVA8W
 4sUg==
X-Gm-Message-State: AB4q+uEw7tx2Qx6MlxOXG6UL5ElLEnHFvo0MIOCAvRYbflktYSjorPn3
 2rjaqtA+B5ksgagWheY9GKdksSrkXdH/XQNZB8zwV2i7uNX73pvlgFvtH3ih4fvILQMOArNRFVa
 cndT5PDy0Ue73bPmkr7JDhr8GW+OU9nMWIEkmIJ0OqaYo3Xy8h99HvWg+H4zHE77XTSv0dSmDwR
 yGtEaZ72sgTdHxSKNZNH5nzCdk8OFr01yxJOpt9GwuTBpGB7f34RSCWRUR
X-Received: from iovs22.prod.google.com ([2002:a05:6602:2bd6:b0:9e9:e318:2af9])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:e18:b0:71a:fb85:d073 with SMTP id
 006d021491bc7-71ff902cf91mr46795eaf.85.1797371662743; 
 Tue, 15 Dec 2026 13:54:22 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:58 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-13-dmatlack@google.com>
Subject: [PATCH v3 12/20] PCI/PTM: Save PTM state in the saved config store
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

Save and restore the PTM Control register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register in pci_reserve_ptm_state(), called from
pci_ptm_init(). pci_ptm_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pcie/ptm.c | 33 ++++++++++-----------------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/drivers/pci/pcie/ptm.c b/drivers/pci/pcie/ptm.c
index bd3bd39f6372..b932d0b40b04 100644
--- a/drivers/pci/pcie/ptm.c
+++ b/drivers/pci/pcie/ptm.c
@@ -34,6 +34,11 @@ static struct pci_dev *pci_upstream_ptm(struct pci_dev *dev)
 	return NULL;
 }
 
+static void pci_reserve_ptm_state(struct pci_dev *dev)
+{
+	pci_saved_config_reserve(dev, dev->ptm_cap + PCI_PTM_CTRL, sizeof(u32));
+}
+
 /*
  * Find the PTM Capability (if present) and extract the information we need
  * to use it.
@@ -53,7 +58,7 @@ void pci_ptm_init(struct pci_dev *dev)
 
 	dev->ptm_cap = ptm;
 	atomic_set(&dev->ptm_enable_cnt, 0);
-	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_PTM, sizeof(u32));
+	pci_reserve_ptm_state(dev);
 
 	pci_read_config_dword(dev, ptm + PCI_PTM_CAP, &cap);
 	dev->ptm_granularity = FIELD_GET(PCI_PTM_GRANULARITY_MASK, cap);
@@ -90,36 +95,18 @@ void pci_ptm_init(struct pci_dev *dev)
 
 void pci_save_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
+	if (!dev->ptm_cap)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
-		return;
-
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_read_config_dword(dev, ptm + PCI_PTM_CTRL, cap);
+	pci_saved_config_save_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 void pci_restore_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
+	if (!dev->ptm_cap)
 		return;
 
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_write_config_dword(dev, ptm + PCI_PTM_CTRL, *cap);
+	pci_saved_config_restore_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 /* Enable PTM in the Control register if possible */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

