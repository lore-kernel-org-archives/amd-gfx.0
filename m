Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154E1606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=c1zgEyoE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D95B10F2AE;
	Thu, 31 Dec 2026 07:14:43 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013015.outbound.protection.outlook.com
 [40.93.196.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5446010F29E
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CdDsHAucpOcGP5V3XIlEp8X2L3FZCOabXO0FDlnv15ClxYefqriTNewcWFI/mKR0e5mr2Wts9PpPkFWKsmmaziBW6HCLEBFfRxIAE9mBhd3SWob+SUtzfCPYXTCD2LpXi2ZNdL8Ynzc1tLDABDJEj1sdXrBWP4odJGjT8xhpG45AYsVQ+Sf2oaND1dK3I7dWb3vwX4fc6kS9tfnVUREzSnfkv+WX7G3QIQW8cABZge8z2jeqApm+ew1Utid6A2uJGr5idzxM8dPO0/9HL6/oWYehxuaW5nEM8fRiBUeEc9bC1gP0sdatdpCYfhHDGdcUTtrBHzaUBHzp0TpprF8UvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AxSWGJ1nIA7uRM2lVCWnolPXZ2CTuVCN+MdJ+A7076Y=;
 b=JRBVvcmjN1XBQe5mpz7NqKhJDMLfJsFkZlhOVF79oCS3dedeAaPuegG8MdrDx68u9I0sstYcae+2T1MVZnIO43UhRvV3xewh4wfTcikTPrro04WK+6ucluSCQFzl6/7M2fgZBvSdqCM0XpZOBLX5wVnG2LOT3Kb81oszDg7tUSy8Uku244z3CwsiiBOGKzLmovHuzVepNapW639s6okVXGnCERH7A37qDB4mutlkeyKuKLLcMrtcEwvhFb8vDTXz+5jnaefDx44sufybFH/5kcSxCQurmT/k3FnrEJ8NpjctOH851IAe/1HWq25/17iHgkQi9gJOyzGP51uuJ5itqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AxSWGJ1nIA7uRM2lVCWnolPXZ2CTuVCN+MdJ+A7076Y=;
 b=c1zgEyoE0oQEBgm7CaixWdr+zZqaYMadqa4DLBbr4JpUr9KUqzGj3MsTLZ0XZg7aWdI0h5o/9IJ1jA62pYgkUStBemdPTSn/TEo6vbGPIyjKDxETDFtSAq2N28EBI6h4+Cx317+s8IW2r9W+HayimryRS+OH8aSQzYkSRhdDY5g=
Received: from PH8PR02CA0033.namprd02.prod.outlook.com (2603:10b6:510:2da::6)
 by LV2PR12MB5893.namprd12.prod.outlook.com (2603:10b6:408:175::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:16 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:510:2da:cafe::ad) by PH8PR02CA0033.outlook.office365.com
 (2603:10b6:510:2da::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:16 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:12 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 21/46] drm/amd/ras: initialize the recovery work with the RAS
 context
Date: Thu, 31 Dec 2026 15:10:57 +0800
Message-ID: <20261231071122.3105806-21-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|LV2PR12MB5893:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d2e58b7-1eed-4cae-7234-08df670dae5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|261223233116899003|82310400026|376014|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Y6drVv1JaCRY6/0fPJKIIn8ed49AX7lV0QGFsgWmChl8C3eX3y7DO/mctRHNW/vh0eWGXnSghrGJ7V0knJx5ly2X1yCNRcT2lJa0VgnruQI4NnSycKWvOvAwc0NX96QbbBCpTqh8NXUgLhqh37qXVG+R12k/Ugym5mjh1KZx16VShBQe4OcCmg5FUrbyUFuhd58UQo40V3uVmuMEk/R/7buU5PurFqdzk7mj4SGomSR5QMc6Rn6Cf+g+QSYVCH3F3InW/zzM7jEnM2gUUsH9DTp4qRyUTG3lZafb0qKugxOg587DZ0nvBg6cMhiRhIv//YD/ayPRHGxt9bPFztioaure3Baswk9pyTxEkijZYToERWW2HC7hK5izO+FtgH4G0qpWCqldyQvXgeL8mPFGt74UgJh3tpg5nT1XExmaMFNt56mhpsWrSnS8JVkoF9rx48h28lLWM5PfVSL5jlyCRRJEDedfqsmT78qnlFbgapSEZeGThqn7LEIWNkj9fIB4L//X84GNoH1gyn8jGDDHDZU00CXek1uuD3XvDKR8p5n4cT1f5dzAu0948VIOUJycD4Q3PPk+lcOqTTXlwMHEyRfACADbTifL+G3KVY5F++xtUy8sjNQ42nwH3G1C7ObLybFJMzlW64pHvts2fiHI+C4oKv/weIw4pepfYDqq26jEQ/hHFMIqux1lm7Yh/7xo4TS7CaTmB0WVW5+XwQrC8g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(261223233116899003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fP/mJ/xbqhy3Mu/rrWfmomJd8kI/Xhot6/mlab/tzTdfVaBm0bpL8T5Hpyu5jnoh33vGpyb5udQi3ZvuatHArk2g7XGHxK0z0ilosUcVl6TtHdjEglWfmKt/Zq+2XZr5BDI7HxqOWNEbbxN+gImTt51/gKxD6Ysf8X9KdarewmgNlzXMbAmzck5wYVOve0R1UJDfrlRy6Owli2I8miz3njp86Pcllx0+Y2y0bePXX/+7xcil0rQ/vZxSuhn3YIv/R89VnOZFZ3kDVfoTTk5PD5M9nwGt5BnGAl3NdphUfqojUc5jBa1BUhrWxXuSsbTJ1xArgtlWgAyYDSGlZ4w/18Y/bfrjAiQ19uj9K9unsGl8UqMBegU+e+LRR040Y22sdEIR6quh7SDotsqy+5G1bK2oo9kBzcgtIij4FexgGH2HfUhVV7VXdHtxI5oNNoeZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:16.6029 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d2e58b7-1eed-4cae-7234-08df670dae5a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5893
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

The RAS process thread can request a GPU reset as soon as the RAS IP
block finishes hw_init, which runs before the recovery state is set up.
Queueing the still zeroed recovery work then trips the workqueue
warning and the request is silently lost.

Initialize the recovery lock and work when the RAS context is created
so they are valid for the whole device lifetime.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index a5849d5e10eb..fead7b951db8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -3303,9 +3303,6 @@ int amdgpu_ras_recovery_init(struct amdgpu_device *adev, bool init_bp_info)
 		goto out;
 	}
 
-	mutex_init(&con->recovery_lock);
-	INIT_WORK(&con->recovery_work, amdgpu_ras_do_recovery);
-	atomic_set(&con->in_recovery, 0);
 	con->eeprom_control.bad_channel_bitmap = 0;
 
 	max_eeprom_records_count = amdgpu_ras_eeprom_max_record_count(&con->eeprom_control);
@@ -3682,6 +3679,8 @@ int amdgpu_ras_init(struct amdgpu_device *adev)
 
 	con->adev = adev;
 	INIT_DELAYED_WORK(&con->ras_counte_delay_work, amdgpu_ras_counte_dw);
+	mutex_init(&con->recovery_lock);
+	INIT_WORK(&con->recovery_work, amdgpu_ras_do_recovery);
 	atomic_set(&con->ras_ce_count, 0);
 	atomic_set(&con->ras_ue_count, 0);
 
-- 
2.43.0

