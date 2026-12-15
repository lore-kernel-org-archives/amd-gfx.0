Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0FB606A327
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pRgyqYPr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE20311265A;
	Wed, 16 Dec 2026 09:39:09 +0000 (UTC)
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com
 [209.85.161.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 483D0112319
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:54:28 +0000 (UTC)
Received: by mail-oo1-f70.google.com with SMTP id
 006d021491bc7-7170f8d912aso1458946eaf.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 13:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797371667; x=1797976467;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
 b=pRgyqYPrlRhSr4nIA5umD7DSxzS+bQvH3ZVpPW45ptT7Quv3TZsH7IggyHY76xDdme
 +7fUyjT2RvAZGopJOk5wbktyMijWr/GpRi6PtFLwQPFikX9aGZxhCIobIXL+LpnF8k3p
 oTMo/we5+h5nofojioJftzj5hRv8ZhWl10T69iOtW2d7sDt2lHRNIyfNKZh6tGCQtGlk
 EzM7caTNOhXN8/s8DTWYFLeEpUPf5hFJ1YsqAO3osKeBZSPqmWN1frrV+o5MuJNhs/5f
 LWkpnd/Gbgj1gYxW7yn3+R7JKdWDqkXMvJ4WqFwVu+vHdLNZsAxK6fnghtkPcmE56Fuo
 xRBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797371667; x=1797976467;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KFnduYhjFK72EHmWwde6SEkmbepZqd9D+wBHrbBaKHE=;
 b=dUCTFGuFSZKcsIWKfjjNWH8epZ6Ins/qX41TsofxtypKA3znYdkGU9QURfmTW8ViZv
 PjJe2W7ulSsBYHSGmt/h14K26Nv2jlixizRI/JX8+qVnHj4D6rLw3h4YcqjJExQHJCQb
 qw8PblkH1TGVAZeEQx+0333pYGtvMnDe/P25SgBE5BmycHzuCdWsiBtUsL/D4N3zbATy
 S4zPSDYwd3wEIQRSPDaDpsRf5jeaYoIFc4Sn8fnnkOSAbXOmTSO1nngNx8bHenbLn9w8
 586RiRE0Vy2F2zvpjpSAVB5E+BdBW0aerI/yawtXLghbx7szgSXV4lr1UGLso240mx6u
 gtlg==
X-Gm-Message-State: AB4q+uEQXIjB7tQZMjm/d8FyBVPHlb8t4MGoxs9patB3HEh76/HbDjUZ
 QF58S9hgwxXbZxpj7uL2ozZt1JXtgX0TEK1kb4QGTfSv2Nniv1cYPQj1a3etRqaMN4xqYgn6WCy
 f7tEdQgprXuVSe+t5lbqqjwTWlp80+x/oXDdgNdmxWZacTKAb9cQ60mKv/LNoZnI6pvulHH179K
 rv64TK2Nc9UfIAXN+4r0DSXpmlq6zgCMpztqUjRq+GxgpaHcEXvo66y5go
X-Received: from iobgr5.prod.google.com ([2002:a05:6602:4f85:b0:9c7:85f4:7637])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:83d4:20b0:71a:e0e8:bbeb with SMTP id
 006d021491bc7-71ff7ec53d8mr47730eaf.88.1797371667171; 
 Tue, 15 Dec 2026 13:54:27 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:02 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-17-dmatlack@google.com>
Subject: [PATCH v3 16/20] PCI/VC: Split the VC Resource Control restore into a
 helper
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

Move the restore of the VC Resource Control register out of
pci_vc_do_save_buffer() and into pci_vc_restore_res_ctrl().

Restoring this register is more involved than the rest of the walk: the
enable bit has to be preserved across the write, the port arbitration
table may have to be reloaded, and the VC may have to be re-enabled
afterwards. Inlined in the middle of a loop that is already sizing,
saving and restoring three kinds of register, it is hard to see where
that sequence begins and ends.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/vc.c | 51 ++++++++++++++++++++++++++++++++----------------
 1 file changed, 34 insertions(+), 17 deletions(-)

diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index a4ff7f5f66dd..5b507207d56d 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -168,6 +168,37 @@ static void pci_vc_enable(struct pci_dev *dev, int pos, int res)
 		pci_err(link, "VC%d negotiation stuck pending\n", id);
 }
 
+/**
+ * pci_vc_restore_res_ctrl - Restore a VC Resource Control Register
+ * @dev: device
+ * @pos: starting position of VC capability (VC/VC9/MFVC)
+ * @res: VC resource number, ie. VCn (0-7)
+ * @ctrl: saved VC Resource Control Register
+ */
+static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res,
+				    u32 ctrl)
+{
+	int ctrl_pos = pos + PCI_VC_RES_CTRL + (res * PCI_CAP_VC_PER_VC_SIZEOF);
+	u32 tmp;
+
+	/*
+	 * For an FLR case, the VC config may remain.  Preserve enable bit,
+	 * restore the rest.
+	 */
+	pci_read_config_dword(dev, ctrl_pos, &tmp);
+	tmp &= PCI_VC_RES_CTRL_ENABLE;
+	tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
+	pci_write_config_dword(dev, ctrl_pos, tmp);
+
+	/* Load port arbitration table if used */
+	if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
+		pci_vc_load_port_arb_table(dev, pos, res);
+
+	/* Re-enable if needed */
+	if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
+		pci_vc_enable(dev, pos, res);
+}
+
 /**
  * pci_vc_do_save_buffer - Size, save, or restore VC state
  * @dev: device
@@ -311,23 +342,9 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
 			if (save)
 				pci_read_config_dword(dev, ctrl_pos,
 						      (u32 *)buf);
-			else {
-				u32 tmp, ctrl = *(u32 *)buf;
-				/*
-				 * For an FLR case, the VC config may remain.
-				 * Preserve enable bit, restore the rest.
-				 */
-				pci_read_config_dword(dev, ctrl_pos, &tmp);
-				tmp &= PCI_VC_RES_CTRL_ENABLE;
-				tmp |= ctrl & ~PCI_VC_RES_CTRL_ENABLE;
-				pci_write_config_dword(dev, ctrl_pos, tmp);
-				/* Load port arbitration table if used */
-				if (ctrl & PCI_VC_RES_CTRL_ARB_SELECT)
-					pci_vc_load_port_arb_table(dev, pos, i);
-				/* Re-enable if needed */
-				if ((ctrl ^ tmp) & PCI_VC_RES_CTRL_ENABLE)
-					pci_vc_enable(dev, pos, i);
-			}
+			else
+				pci_vc_restore_res_ctrl(dev, pos, i,
+							*(u32 *)buf);
 			buf += 4;
 		}
 		len += 4;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

