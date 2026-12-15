Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA36606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y1Hi4dbo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C51E311266D;
	Wed, 16 Dec 2026 09:39:29 +0000 (UTC)
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com
 [209.85.210.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8AA3112335
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:54:14 +0000 (UTC)
Received: by mail-ot1-f71.google.com with SMTP id
 46e09a7af769-863a494dddaso2218414a34.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 13:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797371654; x=1797976454;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
 b=Y1Hi4dbojmOk2+3qLFFD5d39jGcLJ1XHX+E9ZfwTl4+SSdudAmagr+gDCfo6zbq3Yd
 V9u8OmnW0oRy2xNWLXHCfpVyWWhoI6EBBBIHTyYPsad84QFFrHE7rLvv8gtDTYb09Run
 tbRFhEfVWgnr8OkxCXIQTjMD/7e5H5i5wN9atkQmZjpyCzev8ZkcuoyDjGoFmOYOq98g
 /V+tTSXXYwcx41wc9cCdWmZajCnMTqKPTeevzfd5PYXciSmLpeo/SD2sEuAATeA3Mmjc
 e1gtc07Crkunx9sRQwbj5dptCQ2zkTeCjqAgw5UBq6Lz+0ewRnV3p5QFtmo00GVlR16A
 +jYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797371654; x=1797976454;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
 b=CPnvBu4BM0v0jYhzb+dm8ul3uKIIS1UyF7WHslijXgrrx3/G7CytCKDLO1M55ybdgR
 p5dSfNMWD+h/T/MpU5I/yNENSAxP00Bx+iKdJf/lpu8K21ma+JrPt0cw4v2jKswZ9ZOW
 UsrXqbLi7Pu2JmxbJXflrWmUw0xWtsA6qeeL4meRUbIeSdk6uAQz9poVnjBka3cL2hHt
 UpBzbr8ndPuwVJuIXPNjXYeC9GIySOeB7fEzWLQk+RsN+8fRfW9cfVFsgoZDHZbVmHYf
 xDXpsyt6poXx5MWvOPcGEe2NKGpCy/IfpksGrkbub/wuyKdKmuY/25j4PpT3XdVb34dT
 MmcQ==
X-Gm-Message-State: AB4q+uHh0hyKJgY92WB+p85JWhQ46xBCYC4ml6qjwAhIVQIu4ltFE26C
 T9EOelvrnS+jxVua8rAwibK5mO7F9FAih7MwpOkxs/EmUzQZhseeVg2GlaAQoJG70At8NpmrqD/
 J+F0PaDpXIoHeyjiNqLkl4Iqe8zFUNpddZdg4uwRGw6mSgZdRE33dmR+yDKP6YCHB0T2Qw4FJMx
 QA+nsSUl+sLZ0G/o4qX+Aj8CfQdOFaxcPHHbIVzwEs3qzsp/HW26IXE0sT
X-Received: from ioit2-n2.prod.google.com
 ([2002:a05:6602:89c2:20b0:9c7:75ad:5e7b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:603:b0:71b:7a73:de5d with SMTP id
 006d021491bc7-71ffc569c50mr35825eaf.17.1797371653657; 
 Tue, 15 Dec 2026 13:54:13 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:50 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-5-dmatlack@google.com>
Subject: [PATCH v3 04/20] PCI: Move the saved config space header into struct
 pci_saved_config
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

Add struct pci_saved_config, embedded in struct pci_dev as saved_config,
and move the saved configuration space header from
pci_dev.saved_config_space[] into its header[] array. Convert
pci_save_state(), pci_restore_config_space_range(),
pci_store_saved_state(), pci_load_saved_state() and the saved
configuration space accessors to it.

struct pci_saved_config will hold everything the PCI core saves from a
device's configuration space, starting with the header. The header stays
embedded in struct pci_dev, as before, so that saving it cannot fail.

No code outside the PCI core accesses saved_config_space[] directly any
more, so nothing else needs to change.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c          | 10 +++++-----
 drivers/pci/saved-config.c |  4 ++--
 include/linux/pci.h        | 14 +++++++++++++-
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index f3d58b5e7a5d..2b685df92a89 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1968,9 +1968,9 @@ int pci_save_state(struct pci_dev *dev)
 	int i;
 	/* XXX: 100% dword access ok here? */
 	for (i = 0; i < 16; i++) {
-		pci_read_config_dword(dev, i * 4, &dev->saved_config_space[i]);
+		pci_read_config_dword(dev, i * 4, &dev->saved_config.header[i]);
 		pci_dbg(dev, "save config %#04x: %#010x\n",
-			i * 4, dev->saved_config_space[i]);
+			i * 4, dev->saved_config.header[i]);
 	}
 	dev->state_saved = true;
 
@@ -2013,7 +2013,7 @@ static void pci_restore_config_space_range(struct pci_dev *pdev,
 
 	for (index = end; index >= start; index--)
 		pci_restore_config_dword(pdev, 4 * index,
-					 pdev->saved_config_space[index],
+					 pdev->saved_config.header[index],
 					 force);
 }
 
@@ -2102,7 +2102,7 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	if (!state)
 		return NULL;
 
-	memcpy(state->config_space, dev->saved_config_space,
+	memcpy(state->config_space, dev->saved_config.header,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
@@ -2132,7 +2132,7 @@ int pci_load_saved_state(struct pci_dev *dev,
 	if (!state)
 		return 0;
 
-	memcpy(dev->saved_config_space, state->config_space,
+	memcpy(dev->saved_config.header, state->config_space,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
index 8c0addc496c4..26ffba2c7980 100644
--- a/drivers/pci/saved-config.c
+++ b/drivers/pci/saved-config.c
@@ -34,7 +34,7 @@ u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
 	if (!pci_saved_config_valid_off(off))
 		return 0;
 
-	return dev->saved_config_space[off / sizeof(u32)];
+	return dev->saved_config.header[off / sizeof(u32)];
 }
 EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
 
@@ -52,5 +52,5 @@ void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
 	if (!pci_saved_config_valid_off(off))
 		return;
 
-	dev->saved_config_space[off / sizeof(u32)] = val;
+	dev->saved_config.header[off / sizeof(u32)] = val;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index a8075a246b18..1385ac94845c 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -334,6 +334,18 @@ struct pci_vpd {
 	u8		cap;
 };
 
+/**
+ * struct pci_saved_config - a device's saved configuration space
+ * @header: the configuration space header
+ *
+ * Private to the PCI core, defined here only so that it can be embedded in
+ * struct pci_dev. The header is embedded so that saving it cannot fail. Use
+ * pci_saved_config_get_dword() to read a saved value.
+ */
+struct pci_saved_config {
+	u32		header[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
+};
+
 struct irq_affinity;
 struct pcie_bwctrl_data;
 struct pcie_link_state;
@@ -522,7 +534,7 @@ struct pci_dev {
 	atomic_t	enable_cnt;	/* pci_enable_device has been called */
 
 	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
-	u32		saved_config_space[16]; /* Config space saved at suspend time */
+	struct pci_saved_config saved_config; /* Saved config space */
 	struct hlist_head saved_cap_space;
 
 #ifdef CONFIG_HOTPLUG_PCI_PCIE
-- 
2.98.0.rc1.299.g237ac43ce3-goog

