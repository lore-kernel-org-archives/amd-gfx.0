Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E55606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 09:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XiF+UmEX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF31B10EAB1;
	Mon, 28 Dec 2026 09:11:23 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012052.outbound.protection.outlook.com
 [40.107.200.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3B2D10EAF1
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 09:11:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DIRvduCjff1ikjWtosiZWkrsmQ46cK4FTmVNz2UlXIiLZO7gPREnOVMcas0CjYE2GERS7DaMnn+K77kopZL+AOFmdu5713daU02avIUjaM7zI7TY18IOZ6ZrdzofC615wEB/J30dw93xJxCCEFaHZxSGkhwCK+RUH1buYWkMg1Z2XYlXDZeYBkwc3RHN2j3bymFWPJqdY5pRZQnaOm4qVaPhd4KMZWs0ZbsTVOBHYT23bujgBdTqqQOec4+EPrByBfpgjOKpN9/OuX2u0t+nC3CHhvKSei2bjiHB7Vq8lk2q75zywdXQtAu6Wj69NHN4KX+sJ6V7Ty3phIBKOE7vBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ahwDLxUAM7GvLkKAa19kKOWrdS6HvFYW6+FsX9f5pXw=;
 b=b5si33B4mDzcULS0BHxiogc8AFIx1x6pYJbwm1iH8iPOEy2PSMPFbBSxJAxgSeLcrn1mC/j5BzhlVo902ery11/cG7ZE8KUbMg53E66MDO6ext1sq2Ll0170vV5n46nnJRdL+K/05MyFZDxAkTMeQ6Sakih2NLQXQp8KJTWNGJh5Cqs0qCMM4BtM9JpLdvqX6d/1kvEwoZwWztOGruR6HlpYijnZT3w2Y+LoURv5qFjI5xvLrLgg9uEh0zCBTgCYkdlGgj8qoIXoPqggAPvPam6V3kA86vNSI5ysDeopkEO/PU4CMu6gFng95VoRFwxhuQPAVnFNtZQSR2v1Sxzn1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ahwDLxUAM7GvLkKAa19kKOWrdS6HvFYW6+FsX9f5pXw=;
 b=XiF+UmEXgB6I0S6CRdsdEE71wM2hu6k5m3TW4nSghSeC02VCw9noo0ZqGrr9dzvRjLoBJRr2qBx0A6WRkFu/Gim1nup/15aL7QFw7e+O8NLka0G8g67liZfrkcWQYokjLI61iTrRxx2VZK4+9l0SbSAuGwkwDMQ4G5f2QjunQ8w=
Received: from BN0PR04CA0161.namprd04.prod.outlook.com (2603:10b6:408:eb::16)
 by MW4PR12MB6683.namprd12.prod.outlook.com (2603:10b6:303:1e2::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:11:12 +0000
Received: from BN3PEPF00022BD4.namprd03.prod.outlook.com
 (2603:10b6:408:eb:cafe::13) by BN0PR04CA0161.outlook.office365.com
 (2603:10b6:408:eb::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:11:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BD4.mail.protection.outlook.com (10.167.248.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:11:11 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 03:11:11 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 03:11:09 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Prike Liang <Prike.Liang@amd.com>, Sunil Khatri <sunil.khatri@amd.com>,
 "Jesse Zhang" <Jesse.Zhang@amd.com>, Claude <noreply@anthropic.com>
Subject: [PATCH] drm/amdgpu/userq: detach the doorbell under the reset lock on
 create failure
Date: Mon, 28 Dec 2026 17:05:13 +0800
Message-ID: <20261228091108.3824840-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD4:EE_|MW4PR12MB6683:EE_
X-MS-Office365-Filtering-Correlation-Id: f616f199-3372-41bc-86f4-08df64c2844d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|261223233116899003|82310400026|1800799024|18002099003|10067099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|11063799006|6123799006|56012099006;
X-Microsoft-Antispam-Message-Info: KePkWpxp6uTzgwWAwvZKoRByMF6AHXBmmIZaX3V/26R08SJ7mWLmSj6PQVemIl3g+uyqB091D7l9DZkUAQkff7obsbnpQj4jpKdiyM6y52nnk1suociiZGuBUnF8RNlZQwqSPyCtIPHVEAyYQopzmCCg29g45J3xR20K/XYtPJvRdhKHd+i7IezAxZUiLoaUMjipCEfv7BOYd/8v1jK7HqQjmFuwfdEBjNPf//GDlhmBc1r8LIPRnjhy8ip3lrHdFjZzhNM/3X5wC5quujRjHXn3QqQHnAKp9AUbO8OcskU4DoWpHGYsSC4Q9gMHdmLvKklKi6hsCad/T4gh+KfYfA4xX/K9Qd6ZuoqYNFC1q5xm6wnzs4q2AN3VToHdAMVx4/5xA7LwHLpf43ZRMiBivsmGzTD6zsH3V6W8kfX/c60QSMkWqfM78ka5H5G7Dk41Fjv9X7MdO3XvzhmVPLilgk8dZkRH4Gg74v9M6O80Esx+T81b6Yto1LAUXj64w0QYEo8xbniSG9Fy8stNmNxUO8EC0XJkuH0NHXd7ujHqWy4lF//yK1WDmFRn2bPjXI0SxYshpqghb8k1QPLOWscvkZfZHgrNgjA3khZPlNBl1WRCf5g+I9e2jNh4nPevLLSVVdTOZWfIwgK+haeZNjLtNkB8N66+Ij/PkgQ/IKjOVXl+Utmp7qEPI18vBMNsMbLPNR5mczWzkrQaw+1V42uSBA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(261223233116899003)(82310400026)(1800799024)(18002099003)(10067099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(6123799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /i8Wo9SM3BeJ7rOHg4uMRJ/D0OxoXLvLKDROiuO3ErD5RQ4XkbY2OihHxBWu7HbiD0ViZU4V5tQmmPEYeEklUCOd2bBMIELsVyodEfQEjt4h+QR+hm6UGYhOZSEEVhy2LDPQlKmaAaYd7d33riSCS8+uuRWzdU+M5czTO1xeFKxXMF9jKWLIyyhPjutAHwFVFJjHxv5u0496Huyu+cbiRyig96XuW8AqLzsrwVqNaXKCcYAe43dOGV6XQADh5jqIW8qsN+4D6ytT9pNm9WG7oszvG7ik0JYoZvPHqPD24Jcqb+Bv969O2zBeJFqm7cYg3bL5ol0rRbLM0nWwXSPlmRtHSnvpH+E6PBm+tBQzAD5Ed9cYO5ljoVYqHAx7bz0qZI5sjyKx9HoCuGJI+hUUYUIW+k2cQwPmz5WQ8aha5EazGMFo0EskeDIXFydv86W+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:11:11.5552 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f616f199-3372-41bc-86f4-08df64c2844d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6683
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

When mapping a new user queue fails, amdgpu_userq_create() erases the
queue from userq_doorbell_xa without the reset domain lock and frees it.
A GPU reset holding that lock for write walks userq_doorbell_xa in
amdgpu_userq_pre_reset() and amdgpu_userq_post_reset() and can use the
queue after it is freed. post_reset() can also remap the hung queue, so
it is freed while still mapped.

Detach the doorbell and unmap the queue the same way destroy does.

Fixes: 73bdc2fa012e ("drm/amdgpu: fix hang and race in userq destroy")
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Co-Authored-By: Claude <noreply@anthropic.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f1c841..11a252415952 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -797,8 +797,14 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 		if (r) {
 			drm_file_err(uq_mgr->file, "Failed to map Queue\n");
 			trace_amdgpu_userq_create_end(queue, r);
+			/*
+			 * Like destroy: a GPU reset may still use the queue
+			 * through userq_doorbell_xa and may even remap it.
+			 */
+			amdgpu_userq_detach_doorbell(queue);
 			mutex_unlock(&uq_mgr->userq_mutex);
-			goto erase_doorbell;
+			goto clean_mqd;
 		}
 	}
 
@@ -823,8 +829,6 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	args->out.queue_id = qid;
 	return 0;
 
-erase_doorbell:
-	xa_erase_irq(&adev->userq_doorbell_xa, index);
 clean_mqd:
 	uq_funcs->mqd_destroy(queue);
 clean_doorbell_bo:
-- 
2.50.1

