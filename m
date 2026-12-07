Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137EB606A321
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ABn8PBVt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8B5710F175;
	Mon,  7 Dec 2026 10:20:54 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012035.outbound.protection.outlook.com [52.101.43.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A204A10F185
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:20:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G7cvODz+quoVQ+7BunGQ5llnMBu+xlqqLuJMoIJwj/16zK+PPHJAcZ8eMvCROCdRoCxY4/G9u0sZtRvqFrn5BUnROTetwlHNFTPC5yCxblFscT8XtRdchk/8wtTyxrcVPB9QoXpOpwbnKS8vm0WbJWLtyZpgTcT6hzv5pLa5zulFbsrf1rrqMldwvRAHOEXjfAyhn0jqnHfbaiZ1mEb8/wsXEqBP/iEak0X3oySnPp179eyRF5s28By5rRGNEBOanV1LcDHObwcizvYIOlOkwjb4JwFUomuaqTsNCDObWOG7Is6KiGjDcnJVNIIQrBWICmvkdzC2gl2Yd0kazz/QRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2CQb3aKZoz8y0UYQjkgIrDSvzJOvc00G185MDuT7wPQ=;
 b=O8ogNyofzlW1vAEQBZSAdUbVnDe4IyVxwwNnmfSYEluqAj5OW1oX52NUrTpkPx3llN+qioyUdzhcfUMsNZPT6KN9V1BIzYvfk7/ksx244Qaf3UETHshfWA6FaKE99qb9TyQKZWQ8Y6kKaN9Nbscb6hM2SeijDujv6YCw81uOoVCVf/4uznrtPsSHbhX3MlXFcdrQR+CQZlAlXsDiJxKFDVTvJ4Igc0Ze+U/KQXQheHg1ZjrRcwu7swfq/gJw7p/xokC0wwF5SEhTSGonjl5JRUIeq4IrJHjk0/LoPVjfZ9GaWN8CbBuMGo8denhMmh1AySaKm7+gZBnAOSFx4aoeag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2CQb3aKZoz8y0UYQjkgIrDSvzJOvc00G185MDuT7wPQ=;
 b=ABn8PBVtfvLmMUWRdnLkJd5awCR+4ariT9xt5C7+F1fadobbIORPahB28k/fBS5++OvYiAPqfm2G2J8lJp6nt0kguPmPuDNUaaMIHnv3VqR8tDLmJPOOoJApdBx97GWbb1J+f2k+sB/WESGVakaAT4XngZuBbJQkF+RZY9k739Q=
Received: from DS2PEPF0000455B.namprd21.prod.outlook.com
 (2603:10b6:f:fc00::518) by PH8PR12MB7301.namprd12.prod.outlook.com
 (2603:10b6:510:222::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:20:36 +0000
Received: from DS1PEPF0005344F.namprd04.prod.outlook.com
 (2603:10b6:f:fc00::2f7) by DS2PEPF0000455B.outlook.office365.com
 (2603:10b6:f:fc00::518) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Mon, 7
 Dec 2026 10:20:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344F.mail.protection.outlook.com (10.167.23.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:20:35 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:35 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:34 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:20:33 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 29/69] drm/amd/sriov: split mailbox valid and
 ack interrupt handling
Date: Mon, 7 Dec 2026 18:20:33 +0800
Message-ID: <8f764b22bc6686cf8e7974b1083884e67fb15a79.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344F:EE_|PH8PR12MB7301:EE_
X-MS-Office365-Filtering-Correlation-Id: 10999430-3cb8-4e18-8a73-08df544bbba0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0w6Fvi7v09ADnJbPgqKeo1E4aNo4oKD0fhRniLRvDhx+i6koPz7iSCGxy5Ox7SUOSJUi0X7uin2XvJBlBaM95hTCLbFStDFKYc6oEP46y4DwyliluMHkWVBJUQZAPF/fedpa0xwYxtPpkjwapfbD1MQkMoCidgvaG9jwXdS+0wBSqc7X7el5TUFSJQQ0YXSsRtiTl9Aj1if7wG6TPFfe7G7tFk4aR3BUSRQWPzGnWCtSZm7+LA+HA2TbAhTEMOCsd3S55rGe0VePSneaiD1Woja+hqn34yq7CDK3EZK3EykoXWtUSXqCjxJ3zcfUevL9akueC0CJbYwA/KhuNV9v1Lg3tlIsw1kFB2mNx6OBEceI4bbaocgMRgyi+IcGB1WymsH3cR0fx6ldqNQpaFmtAd9NeILi+Ee4R0/lvw3utjAusA27ramjTO/C9QiM9pWEW+j/PKPaAC7nrkYG1rR+p8XeCj2ZUAdn0Yr1R8+QjeCIeqgfmFIZY8AnFNO5eGBJas6GJ1Vfjs1fqwnW5lDRLgNaEO7edDhU27HmZGkKhm2zud7cqwWArCKmIkVCqqHkBAnMplwfTS0ijH8l28Tedn2RVfHahfHuA4W5sn1MnYzDIx2pJWtZAccaVY6UzRGBSV61KMNV3miZoeeq9y5LebVROzyBsl0sICvTeZOo4n7Q/OwR+LsBp7TuNAG4EOutmUuN98KcXK5diOQNFizf0g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iR90fT8KFanUyktsnBYT7Zc8yd5RZZUHZnSkeZoP3yYvtKWwFNKrSQ3ZgfvWI5Q6AgHGg3qSzW/KUmeKgyrx/GQryvC1H6JKrBeRwNNowqG5o8qD6sRvGNUnY2nxTu4FJLFYcUl0egiXo2d7Tk6Mqi04FUlsWcfxSAn45OlUIcSGztRtAkmoyXyvytRo02AH13iTq5ZizAkEVWkUx5Crs7XRu56tmpndROXrwfWY4u8RIgc3SXDUpo/+ohCFMo5yjtDWQlZ4axhAwJjImk3xmzBLo2qMzeYpoDp+zv5y/exjgRt2JaiiHGRssnuRmBCfaY2+wsuoDjy5b/TdeXEO0ycgvwWKf+r09L4g7EgiQAGXbcxMWMWVG0UKoVHIAttvQUyUg+latOPH49Nxl3SRvwYR0e8tmRE1yYNIFYT0zdzR7jtVp7ej8Mc2TZ077UV7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:20:35.6217 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 10999430-3cb8-4e18-8a73-08df544bbba0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7301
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mailbox valid and ack interrupts share one set callback and one
process callback, which checks the source ID on every interrupt and
caches both enable bits on the mailbox. Register separate
amdgpu_irq_src objects for the two sources, each with its own set and
process handler that only accepts its own source ID.

On the nbio side, split mailbox_irq_enable() into mailbox_set_valid_irq()
and mailbox_set_ack_irq(). Both go through one helper that keeps the
existing PF INT_CNTL, per-VF VMHV mailbox and GPUIOV INTR_ENABLE writes.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h            |   4 +-
 drivers/gpu/drm/amd/sriov/sriov_mailbox.c    | 122 +++++++++++--------
 drivers/gpu/drm/amd/sriov/sriov_mailbox.h    |   2 -
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c |  41 ++++---
 4 files changed, 98 insertions(+), 71 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index cff2ed375120..1b19839aa16d 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -88,8 +88,8 @@ struct sriov_nbio_funcs {
 	void (*enable_vf_reg_write_access)(struct amdgpu_device *adev,
 					   unsigned int vf_idx);
 	void (*disable_vf_flr)(struct amdgpu_device *adev);
-	int (*mailbox_irq_enable)(struct amdgpu_device *adev,
-				  bool valid_enable, bool ack_enable);
+	int (*mailbox_set_valid_irq)(struct amdgpu_device *adev, bool enable);
+	int (*mailbox_set_ack_irq)(struct amdgpu_device *adev, bool enable);
 	int (*mailbox_get_index)(struct amdgpu_device *adev,
 				 unsigned int *vf_idx);
 	int (*mailbox_update_index)(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
index ea3e4bf2f5c1..ab9ece765103 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
@@ -69,17 +69,6 @@ static int sriov_mailbox_clear_trn_msg_locked(struct amdgpu_device *adev,
 	return 0;
 }
 
-static bool sriov_mailbox_is_valid_src(u32 src_id)
-{
-	switch (src_id) {
-	case SRIOV_MAILBOX_SRCID_VF_PF_VALID:
-	case SRIOV_MAILBOX_SRCID_PF_VF_ACK:
-		return true;
-	default:
-		return false;
-	}
-}
-
 enum sriov_sched_event_id
 sriov_mailbox_get_valid_vf_event(struct amdgpu_device *adev, u32 event)
 {
@@ -206,28 +195,30 @@ static void sriov_mailbox_handle_pf2vf_ack(struct amdgpu_device *adev,
 			 vf_idx, r);
 }
 
-static int sriov_mailbox_irq_set(struct amdgpu_device *adev,
-				 struct amdgpu_irq_src *source,
-				 unsigned int type,
-				 enum amdgpu_interrupt_state state)
+static int sriov_mailbox_set_rcv_irq(struct amdgpu_device *adev,
+				     struct amdgpu_irq_src *source,
+				     unsigned int type,
+				     enum amdgpu_interrupt_state state)
 {
-	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
-	bool enable = state == AMDGPU_IRQ_STATE_ENABLE;
+	if (!adev->sriov->nbio_funcs ||
+	    !adev->sriov->nbio_funcs->mailbox_set_valid_irq)
+		return -EOPNOTSUPP;
 
-	if (source == &mailbox->rcv_irq)
-		mailbox->rcv_irq_enabled = enable;
-	else if (source == &mailbox->ack_irq)
-		mailbox->ack_irq_enabled = enable;
-	else
-		return -EINVAL;
+	return adev->sriov->nbio_funcs->mailbox_set_valid_irq(
+		adev, state == AMDGPU_IRQ_STATE_ENABLE);
+}
 
+static int sriov_mailbox_set_ack_irq(struct amdgpu_device *adev,
+				     struct amdgpu_irq_src *source,
+				     unsigned int type,
+				     enum amdgpu_interrupt_state state)
+{
 	if (!adev->sriov->nbio_funcs ||
-	    !adev->sriov->nbio_funcs->mailbox_irq_enable)
+	    !adev->sriov->nbio_funcs->mailbox_set_ack_irq)
 		return -EOPNOTSUPP;
 
-	return adev->sriov->nbio_funcs->mailbox_irq_enable(adev,
-							   mailbox->rcv_irq_enabled,
-							   mailbox->ack_irq_enabled);
+	return adev->sriov->nbio_funcs->mailbox_set_ack_irq(
+		adev, state == AMDGPU_IRQ_STATE_ENABLE);
 }
 
 static int sriov_mailbox_select_vf(struct amdgpu_device *adev,
@@ -242,16 +233,16 @@ static int sriov_mailbox_select_vf(struct amdgpu_device *adev,
 	return adev->sriov->nbio_funcs->mailbox_update_index(adev, vf_idx);
 }
 
-static int sriov_mailbox_irq_process(struct amdgpu_device *adev,
-				     struct amdgpu_irq_src *source,
-				     struct amdgpu_iv_entry *entry)
+static int sriov_mailbox_rcv_irq(struct amdgpu_device *adev,
+				 struct amdgpu_irq_src *source,
+				 struct amdgpu_iv_entry *entry)
 {
 	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
 	u32 src_id = entry->src_id;
 	unsigned long flags;
 	unsigned int vf_idx;
 
-	if (!sriov_mailbox_is_valid_src(src_id)) {
+	if (src_id != SRIOV_MAILBOX_SRCID_VF_PF_VALID) {
 		mailbox->dropped_invalid_src_cnt++;
 		dev_warn(adev->dev,
 			 "SR-IOV mailbox: dropped invalid src=0x%x dropped_src=%llu\n",
@@ -272,23 +263,60 @@ static int sriov_mailbox_irq_process(struct amdgpu_device *adev,
 	mailbox->last_vf_idx = vf_idx;
 
 	spin_lock_irqsave(&mailbox->lock, flags);
-	if (src_id == SRIOV_MAILBOX_SRCID_VF_PF_VALID)
-		mailbox->vf2pf_valid_cnt++;
-	else
-		mailbox->pf2vf_ack_cnt++;
+	mailbox->vf2pf_valid_cnt++;
 	spin_unlock_irqrestore(&mailbox->lock, flags);
 
-	if (src_id == SRIOV_MAILBOX_SRCID_VF_PF_VALID)
-		sriov_mailbox_handle_vf2pf_valid(adev, vf_idx, src_id);
-	else
-		sriov_mailbox_handle_pf2vf_ack(adev, vf_idx, src_id);
+	sriov_mailbox_handle_vf2pf_valid(adev, vf_idx, src_id);
 
 	return 1;
 }
 
-static const struct amdgpu_irq_src_funcs sriov_mailbox_irq_funcs = {
-	.set = sriov_mailbox_irq_set,
-	.process = sriov_mailbox_irq_process,
+static int sriov_mailbox_ack_irq(struct amdgpu_device *adev,
+				 struct amdgpu_irq_src *source,
+				 struct amdgpu_iv_entry *entry)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	u32 src_id = entry->src_id;
+	unsigned long flags;
+	unsigned int vf_idx;
+
+	if (src_id != SRIOV_MAILBOX_SRCID_PF_VF_ACK) {
+		mailbox->dropped_invalid_src_cnt++;
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: dropped invalid src=0x%x dropped_src=%llu\n",
+			 src_id, mailbox->dropped_invalid_src_cnt);
+		return 0;
+	}
+
+	vf_idx = entry->src_data[0];
+	if (vf_idx >= adev->num_vfs) {
+		mailbox->dropped_invalid_vf_cnt++;
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: dropped invalid vf_idx=%u num_vfs=%u dropped_vf=%llu\n",
+			 vf_idx, adev->num_vfs, mailbox->dropped_invalid_vf_cnt);
+		return 0;
+	}
+
+	mailbox->last_src_id = src_id;
+	mailbox->last_vf_idx = vf_idx;
+
+	spin_lock_irqsave(&mailbox->lock, flags);
+	mailbox->pf2vf_ack_cnt++;
+	spin_unlock_irqrestore(&mailbox->lock, flags);
+
+	sriov_mailbox_handle_pf2vf_ack(adev, vf_idx, src_id);
+
+	return 1;
+}
+
+static const struct amdgpu_irq_src_funcs sriov_mailbox_rcv_irq_funcs = {
+	.set = sriov_mailbox_set_rcv_irq,
+	.process = sriov_mailbox_rcv_irq,
+};
+
+static const struct amdgpu_irq_src_funcs sriov_mailbox_ack_irq_funcs = {
+	.set = sriov_mailbox_set_ack_irq,
+	.process = sriov_mailbox_ack_irq,
 };
 
 static int sriov_mailbox_sw_init(struct amdgpu_device *adev)
@@ -300,8 +328,6 @@ static int sriov_mailbox_sw_init(struct amdgpu_device *adev)
 	mailbox->hw_init = false;
 	mailbox->irq_registered = false;
 	mailbox->irq_enabled = false;
-	mailbox->rcv_irq_enabled = false;
-	mailbox->ack_irq_enabled = false;
 	mailbox->last_src_id = 0;
 	mailbox->last_vf_idx = 0;
 	mailbox->vf2pf_valid_cnt = 0;
@@ -315,10 +341,10 @@ static int sriov_mailbox_sw_init(struct amdgpu_device *adev)
 		return -ENOMEM;
 
 	mailbox->ack_irq.num_types = 1;
-	mailbox->ack_irq.funcs = &sriov_mailbox_irq_funcs;
+	mailbox->ack_irq.funcs = &sriov_mailbox_ack_irq_funcs;
 	mailbox->ack_irq.enabled_types = NULL;
 	mailbox->rcv_irq.num_types = 1;
-	mailbox->rcv_irq.funcs = &sriov_mailbox_irq_funcs;
+	mailbox->rcv_irq.funcs = &sriov_mailbox_rcv_irq_funcs;
 	mailbox->rcv_irq.enabled_types = NULL;
 
 	r = amdgpu_irq_add_id(adev, SOC15_IH_CLIENTID_BIF,
@@ -357,8 +383,6 @@ static int sriov_mailbox_sw_fini(struct amdgpu_device *adev)
 	mailbox->sw_init = false;
 	mailbox->irq_registered = false;
 	mailbox->irq_enabled = false;
-	mailbox->rcv_irq_enabled = false;
-	mailbox->ack_irq_enabled = false;
 	mailbox->last_src_id = 0;
 	mailbox->last_vf_idx = 0;
 	mailbox->vf2pf_valid_cnt = 0;
@@ -576,8 +600,6 @@ static int sriov_mailbox_hw_fini(struct amdgpu_device *adev)
 	}
 
 	mailbox->hw_init = false;
-	mailbox->rcv_irq_enabled = false;
-	mailbox->ack_irq_enabled = false;
 	mailbox->last_src_id = 0;
 	mailbox->last_vf_idx = 0;
 
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
index 05d1ca96f8dc..7a45b4e69939 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
@@ -60,8 +60,6 @@ struct sriov_mailbox {
 	bool hw_init;
 	bool irq_registered;
 	bool irq_enabled;
-	bool rcv_irq_enabled;
-	bool ack_irq_enabled;
 	u32 last_src_id;
 	u32 last_vf_idx;
 	u64 vf2pf_valid_cnt;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
index c108d81947f3..37e2be81b9b8 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
@@ -149,23 +149,19 @@ static void sriov_nbif_v7_10_disable_vf_flr(struct amdgpu_device *adev)
 				regRCC_STRAP0_RCC_DEV0_EPF0_STRAP4), val);
 }
 
-static int sriov_nbif_v7_10_mailbox_irq_enable(struct amdgpu_device *adev,
-					       bool valid_enable,
-					       bool ack_enable)
+static int sriov_nbif_v7_10_mailbox_set_irq(struct amdgpu_device *adev,
+					    u32 pf_mask, u32 gpuiov_mask,
+					    bool enable)
 {
 	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
 	u32 gpuiov_enable;
-	u32 gpuiov_mailbox_mask = 0;
 	u32 tmp;
 	unsigned int idx_vf;
 	unsigned int num_vfs = min_t(unsigned int, adev->num_vfs, 8);
 	int r;
 
 	tmp = RREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_INT_CNTL));
-	tmp = REG_SET_FIELD(tmp, BIF_BX_PF0_MAILBOX_INT_CNTL,
-			    VALID_INT_EN, valid_enable ? 1 : 0);
-	tmp = REG_SET_FIELD(tmp, BIF_BX_PF0_MAILBOX_INT_CNTL,
-			    ACK_INT_EN, ack_enable ? 1 : 0);
+	tmp = enable ? (tmp | pf_mask) : (tmp & ~pf_mask);
 	WREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_INT_CNTL), tmp);
 
 	tmp = RREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_INT_CNTL));
@@ -182,14 +178,8 @@ static int sriov_nbif_v7_10_mailbox_irq_enable(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
-	if (valid_enable)
-		gpuiov_mailbox_mask |= SRIOV_PCI_GPUIOV_INTR_MAILBOX_VALID;
-	if (ack_enable)
-		gpuiov_mailbox_mask |= SRIOV_PCI_GPUIOV_INTR_MAILBOX_ACK;
-
-	gpuiov_enable &= ~(SRIOV_PCI_GPUIOV_INTR_MAILBOX_ACK |
-			   SRIOV_PCI_GPUIOV_INTR_MAILBOX_VALID);
-	gpuiov_enable |= gpuiov_mailbox_mask;
+	gpuiov_enable = enable ? (gpuiov_enable | gpuiov_mask) :
+				 (gpuiov_enable & ~gpuiov_mask);
 
 	r = pci_write_config_dword(adev->pdev,
 				   gpuiov->vsec_pos + SRIOV_PCI_GPUIOV_INTR_ENABLE,
@@ -200,6 +190,22 @@ static int sriov_nbif_v7_10_mailbox_irq_enable(struct amdgpu_device *adev,
 	return 0;
 }
 
+static int sriov_nbif_v7_10_mailbox_set_valid_irq(struct amdgpu_device *adev,
+						  bool enable)
+{
+	return sriov_nbif_v7_10_mailbox_set_irq(adev,
+			BIF_BX_PF0_MAILBOX_INT_CNTL__VALID_INT_EN_MASK,
+			SRIOV_PCI_GPUIOV_INTR_MAILBOX_VALID, enable);
+}
+
+static int sriov_nbif_v7_10_mailbox_set_ack_irq(struct amdgpu_device *adev,
+						bool enable)
+{
+	return sriov_nbif_v7_10_mailbox_set_irq(adev,
+			BIF_BX_PF0_MAILBOX_INT_CNTL__ACK_INT_EN_MASK,
+			SRIOV_PCI_GPUIOV_INTR_MAILBOX_ACK, enable);
+}
+
 static int sriov_nbif_v7_10_mailbox_get_index(struct amdgpu_device *adev,
 					      unsigned int *vf_idx)
 {
@@ -370,7 +376,8 @@ const struct sriov_nbio_funcs sriov_nbif_v7_10_nbio_funcs = {
 	.enable_vf_reg_write_access =
 		sriov_nbif_v7_10_enable_vf_reg_write_access,
 	.disable_vf_flr = sriov_nbif_v7_10_disable_vf_flr,
-	.mailbox_irq_enable = sriov_nbif_v7_10_mailbox_irq_enable,
+	.mailbox_set_valid_irq = sriov_nbif_v7_10_mailbox_set_valid_irq,
+	.mailbox_set_ack_irq = sriov_nbif_v7_10_mailbox_set_ack_irq,
 	.mailbox_get_index = sriov_nbif_v7_10_mailbox_get_index,
 	.mailbox_update_index = sriov_nbif_v7_10_mailbox_update_index,
 	.mailbox_rcv_msg = sriov_nbif_v7_10_mailbox_rcv_msg,
-- 
2.34.1

