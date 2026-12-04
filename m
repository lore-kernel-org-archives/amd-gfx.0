Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE3F606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 03:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MmLUQwce
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B94210E436;
	Fri,  4 Dec 2026 03:44:18 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010036.outbound.protection.outlook.com
 [52.101.193.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECBC610E09B
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 03:44:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RM0ZP003mQ5HCFJXm5x2X/w0xHeVlj4nu/HlvkSz8YgYrAa2EbKlhW5iPC2CBE2yr8RRC79kFmlMKQp9/a0HY1h3AHHqiIw551uISDH3F3GTAAB7mgzJXSO9cjxTUepkb4rVKpsxvq3GdK4MfQOuVr2ax8u4ctXanLYj/RoETCsdE4k7ZXAVZTWpBouOn2KghqtphCKysz0SoxVYRwO5ldha72isIODrHcPNsSjAkugVUFBwx/JE86h2MKDDUGYL93cR8rte0kziMMYDl7UbQflIeHm3XOj/RadllINLYVZoa6ffOo57YrpdD6ozb8uW0EXELfypPaUmWXR+ILnJWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ERSkoS9a47jdZSRtovUDA0tiBWDTvXrqYFWIxCfEAfg=;
 b=dcVPXXa3z88naSLdpqop7WsDRBoT3SHTb7XpMY+QvM2v+x6QCzoxXarOu62hzl70pbT2vmYaFw3Jcziho4BURvA0tZMTsq1P8XiCQKx1sfAjlnPe6wH+ZOqVNIPKiYOMIbG4PJZqX1hWMLgUoo8GT8IwapBEsmWpQxxpPnz/j6Z/b8/+uSaTUH2zwGx8C5zMa+1y2rXC/nDaIEZPyuQOUkO7gCXMIq9bdUos2fkfUquvTAExitaDELybVl1/EIX2EKFqy9XfooQPDvcRLekyTUypUeTE20BFtautmSA7qOEKO1Rfp2LuS0PmmGpZabJp4piSZS3KFk6Es5TWfRtEkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ERSkoS9a47jdZSRtovUDA0tiBWDTvXrqYFWIxCfEAfg=;
 b=MmLUQwce3dEplfo+zha4P9qpLx0iec8GC1py38BJoL8lf8SfnBPDA0rCY+BaxwviNjf1YRXqHxzYL1RzY2Zy/FxsTUjnAtNLkT302s+hTbsq8BE5Sj+fSoY2eHcdWKYoltzGyflabPfMumjmxYrztnd2rTETwbqJsX0bbKzbEpA=
Received: from MW4PR03CA0100.namprd03.prod.outlook.com (2603:10b6:303:b7::15)
 by BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 03:44:06 +0000
Received: from MWH0EPF000C6194.namprd02.prod.outlook.com
 (2603:10b6:303:b7:cafe::31) by MW4PR03CA0100.outlook.office365.com
 (2603:10b6:303:b7::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Fri, 4
 Dec 2026 03:44:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C6194.mail.protection.outlook.com (10.167.249.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 03:44:05 +0000
Received: from mukjoshi-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 21:44:02 -0600
From: Mukul Joshi <mukul.joshi@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Felix.Kuehling@amd.com>, <Harish.Kasiviswanathan@amd.com>,
 <philip.yang@amd.com>, Mukul Joshi <mukul.joshi@amd.com>
Subject: [PATCH] drm/amdgpu: reject UALink peers outside the vPod active set
Date: Thu, 3 Dec 2026 22:43:36 -0500
Message-ID: <20261204034336.940330-1-mukul.joshi@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6194:EE_|BL4PR12MB9505:EE_
X-MS-Office365-Filtering-Correlation-Id: e9da818d-a28d-45a4-d7d2-08df51b8d84d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|18002099003|11063799006|10067099003|56012099006|261026121527099003|261022075727099003|261022113327099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: hiDNH6U9VP+4viLjptFvfAwe6TL/t2hw2fa6psx2ohq1ptLRtynvwQNzfZf2WX8o1tGm4sFu1rcMpdQRkDrBcXo95DlvEwORuNJt72kRsUGs6mTPRCS3BWSWmSTAFR9yrdddKwKj3o711B/wdbnchHdS2Wyj+4+rJguFjV98RzRbEZUqA11At6QPreuN4ZJxTMJg+amnlMCiFQMtQ9EGJppOFJQM25ZVFO5lt6vdev8wJn9XhP1e9k7V9d25qGb2SmMaFCqyUSRq42nt/B3zWSPgDJH5Maob3qMI+dOwbRBCVwoS9AJSN1dj+5QTEZDWNfs78Vmp/gOqkyIza0S1k4J2aoUtp0zVlXVM1YN3JNSqJmnmnFFa0frnVIAFvSIR1RRpfux2GPlX/I0/cwaK+JCWLs2zNBOGcHtV9jjEQ+X6IXtrelTGgvEll/NfNYVKakjjVrm1S+9tTwuDzrWNg85CVHrD7QM6Dh6NZLjnAh9fOb7hx0j6HDKSSsJCjKJWIgpmhlfo+Vmz1rx8+9Lc7GAubsOVzKm6KK+0jiWSDjDbUvB3Gixdvyd/+jvEXJPKre3B7M0Kl40hpZYqHTUTHTJUmyO4mHRVS3zwuIrb+LbmUndu5mZiY7fN0AfsC8vsukG2RnHxVLMGnoGQyiOZQtqQk1m1ttruZQ3UaMVPvo4y2GnzsgQcrAbeG6Ykp1ltFJ3xVbhKG0g1u409Y4iK6A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(18002099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261022113327099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GppABBhoiEPyZh/ePVKT8VH5mOY6rgbXG14q2GVAI7jx6ovPScd/z/LA4OqwR+dzEes4/UH9U5+SM5CBofQOYkf3yThhT1aqx1Mfpoml9H9GKR8Z5I3ca1DwQ8oi7WIZzSiEmd9P5TJGldV4hUCHSCNnRN1XsISQsOGapcP90Ojyg8K0J3SO+o0mMjEGUK4ZfVVrGmZgZK3hKpe4qmdtzsYfgt9fQdn05VGWIvS8bmhdEcqOiRzpTPn8AebY3VQD7PvKipSgpVAei9t7V6aLrXkO51yC+7t67LgxtpD4d3TSP5FHj0Hwz9cQAdt8JK3uLxEpu3f1cphLfCP3sb3jjgptK3My1pThinbBSq51OiQjlneake76LfwWRSldHNU6Sl3EwcgeT9OPpv14BYqCJHI6ySAX8m6/bcJXd3ku3QfHX7K/Nf9urpd3xv+6D7NH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 03:44:05.3950 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9da818d-a28d-45a4-d7d2-08df51b8d84d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000C6194.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9505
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

remote->peer[] is only set up for active vPod members other than this
GPU, but the import ioctl and HELLO processing only range-check the
accelerator id. An unused id makes connection setup run on a zeroed
peer: an uninitialized mutex and scheduler entity, and GPU address 0.

Reject such ids in the import ioctl, connection setup and HELLO
processing.

Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 33 ++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 0ce5faccfda7..6dcaf297a496 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -58,6 +58,8 @@ static void amdgpu_ualink_reset_peer_rings(struct amdgpu_device *adev,
 					   u32 remote_accel_id);
 static int amdgpu_ualink_ring_resync_ptrs(struct amdgpu_device *adev,
 					  u32 remote_accel_id);
+static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
+					 u32 accel_id);
 
 #define STRIP_NPA(addr)						\
 	(((u64)(addr) & ~AMDGPU_UALINK_NPA_ADDR_GPUID_MASK))
@@ -2280,6 +2282,13 @@ static void amdgpu_ualink_process_hello_msg(struct amdgpu_device *adev,
 		return;
 	}
 
+	if (!amdgpu_ualink_peer_is_set_up(adev, sender_acc_id)) {
+		dev_err_ratelimited(adev->dev,
+			"HELLO: sender AccId:%u is not in the vPod\n",
+			sender_acc_id);
+		return;
+	}
+
 	conn_state = &adev->ualink.conn_state[sender_acc_id];
 
 	/* Check if connection is already established. If yes, then receiving HELLO msg
@@ -2353,6 +2362,9 @@ static int amdgpu_ualink_setup_connection(struct amdgpu_device *adev,
 	struct amdgpu_ualink_connection *conn_state;
 	int r;
 
+	if (!amdgpu_ualink_peer_is_set_up(adev, remote_acc_id))
+		return -EINVAL;
+
 	conn_state = &adev->ualink.conn_state[remote_acc_id];
 
 	/* Connection state management goes through different states.
@@ -3899,6 +3911,13 @@ int amdgpu_ualink_import_handle(struct drm_device *dev,
 		return amdgpu_ualink_local_import(adev, remote_acc_id,
 						  &handle, fd_out);
 
+	if (!amdgpu_ualink_peer_is_set_up(adev, remote_acc_id)) {
+		dev_dbg(adev->dev,
+			"IMPORT: remote AccId:%u is not in the vPod\n",
+			remote_acc_id);
+		return -EINVAL;
+	}
+
 	xa_lock(&adev->ualink.imp_xa);
 	imp_xa_node = xa_load(&adev->ualink.imp_xa, handle.handle_lo);
 
@@ -4506,6 +4525,20 @@ static inline enum amdgpu_ualink_addr_mode ualink_addr_mode(struct amdgpu_device
 	return adev->ualink.info->vpod.addr_mode;
 }
 
+/*
+ * remote->peer[] (lock, scheduler entity, ring addresses and sizes) is only
+ * set up for members of the activation-time snapshot, excluding this GPU.
+ */
+static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
+					 u32 accel_id)
+{
+	struct amdgpu_ualink_remote *remote = to_remote(adev);
+
+	return remote && accel_id < AMDGPU_UALINK_ACCEL_MAX &&
+	       accel_id != ualink_accel_id(adev) &&
+	       test_bit(accel_id, remote->active_accel_bits);
+}
+
 /*
  * address mode and NPA address for ring wptr, rptr, wb status, wb data
  *
-- 
2.56.0

