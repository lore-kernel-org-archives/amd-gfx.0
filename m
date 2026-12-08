Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9886606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rJeaqHsV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BC9510FCF8;
	Tue,  8 Dec 2026 16:29:44 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012001.outbound.protection.outlook.com
 [40.107.200.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C591C10FCF8
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:29:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oO1JPFOLLJtMKtFPp6p8CEFuDJ6oQTxn8M0AYvz0Fow+F8UN2ho9O7QlgqFw4KjO+Z9p8ueUFbrRaGyjfGsLGL7HilN0S85alvZswjyjzUnZ0trxe98gcnZQfFIX1MS5Tao0rRm2VBskZG0oQXsVkClalQO+1PQmqePOmpSxE7YbMkdlyb39yqdQB8WgCjK13oNlVrQgWcxH1+oJL7/eww+B/+r5sOFL0RCAO6FJlkxrHTMWAiA+UrnU/4EFd1mlKMd7zac8BjCktsl3+kXB4FcuzVEjqZu5u18VsW9fkfqZgBL8EY26f2ZhKI+6v44A9j5OtQX2XL+2NauW8xSRmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kulN5WtUZaMfWJ0V46hIsgt5XJT0ATsGtM2c+rXcP4Q=;
 b=y4Uj6X7mCSAcg6upPnmhCtpWHVnhs0/vvNIyNHdg7NKe/dXVj/yX4CLjBnySCdpxHeHaAuguaMzD9IhpqZo35TyH9oFXXkloDdyag1St9N+/rNyErQ3ckyNgatTxJMhJZZSwvUBPSNtx5XwE52wQFnGDRO+7zGL6dtk8vaIUlCrZyvucvf2itWFj1aIw0iTO3rVXMQ+zc3xXIE8LMknItyTxIjujZM8xR8J3pjK1fyeUZcYyJILG2cyN8HRb5frf0QWU4saMExkSmyyxDPtxSgMl9pr/6+XzshpzXqup/f2Sho7XoasLjK41YQkkhUrJYHj3MVy3ejaxcggXC0YMgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kulN5WtUZaMfWJ0V46hIsgt5XJT0ATsGtM2c+rXcP4Q=;
 b=rJeaqHsVY8IUN4JJE4l6DkOnEaYSBpG7d/2Hx1fbFamxSK8+9mPJeFLewUXOXnkCqa2o5pgmX/4n0I361WKgrAck1Taux84E992IdhF6a8QniHaCI8wS4AQ2PgQn6EXXL2A6cLbToatyzwO3YCVuIvW1XlhNk1lmxZFA03a0BO8=
Received: from BL8PEPF0000008D.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6cf) by IA1PR12MB8239.namprd12.prod.outlook.com
 (2603:10b6:208:3f7::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:29:29 +0000
Received: from LV8PEPF0000005C.namprd02.prod.outlook.com
 (2603:10b6:40f:fc02::184) by BL8PEPF0000008D.outlook.office365.com
 (2603:10b6:20f:fc04::6cf) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:29:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF0000005C.mail.protection.outlook.com (10.167.245.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:29:29 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:29:27 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:29:27 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 10:29:26 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Subject: [PATCH 4/5] drm/amdgpu: disable gfx 13 pipe 1 ring
Date: Wed, 9 Dec 2026 00:29:20 +0800
Message-ID: <20261208162921.1228495-4-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208162921.1228495-1-Frank.Min@amd.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005C:EE_|IA1PR12MB8239:EE_
X-MS-Office365-Filtering-Correlation-Id: ace82ead-e6b6-43bb-729f-08df55486ed8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Jf66EiCuHSXGbp6M9z/MHcS4HkM0pDDzItaiTz9vS0z+uB6MOKfKdOhD/+nMau3m9bkWGEZJiyxw/PuEiW8TZxtX14UamdUugV27U36yKl26wpFuDv/X+DXdX6zrD65EzGzTuaYhMdSnYliTYohvxbCGbC3463L3ZIU+MYieWMNuZKpdMkhBYOYZr41ah7//Tndc2t/Y2B1Q3TIQ5x7QvpBHebSnnfIo+FjFX/f9/4hLkBOSI82jeBTkYFD6CSKipT/h3iCF6SWBy7/rDoQonCtY7hlBHIah/mKL4CMtGAw8bjAhCDn5Uc1111O3g11+EzQq4m/B3Qp1rsoagxUIfaxEcRA/KPGiV5izD2pJYR8R6ygIxuPAwS2dhNZUUacCtkge3y5a8Vr48/cF07ITYIpmFWd/k7uIl6wCHctwVlWpML6WJRxTIXmKbp3DCqeTnVzy+d0dQTkjFf7Fc6O0+av5oUNgnjSuP/U66l5vg/G2kcuHEOjKVNRHL7jY7H9DnU7n6dRO9m+bFmFMuXXxxCQcQ9HnPRYhecfYDqYVDrGFQbyEl6UCn4eLaAurn4IOHqLasTi1v5kavWTgW9049x92jNFtTNrAO7UG54PnXHfAXyyGAQSBWoEXWXccHLIui4K27bmoURS2BwjGjTtJlBrnXmGN54IoLZo1JWkFSxNm1w9lSuCb590xT6BcyOH/13kH6eUeyNgQ4H7scmkBKg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ArrdDReXL6DcKvaLbqD/POr+nacxTDyOKmrEUxaShzvSLpsOdg0G9qLuifvnVywnkm2ZptM6tR45HwbZ46oX6ptAu5xDrdmqeVUE6fwl8zg+ch/cOgM68B17YduBg8QMDOaY4dHNuH9ndmnTVzn64IxVkbaoPk7SrNM8KYz7Vp8JFRSyHNkD4aJ2V/7+VBwKvPEiPjih7By77VB0XT/awqaT4yDHJrym8UmaYKsygO0Q0lIf9sG3JXF6vQ3wnjt8gdZ+u4b+A3L+9R6nOXjp9I8Y/ZyBv7x5vWimFp65JPIiZfhMMn9/Wlj1OlkVt0bgvrtUi7pU4vIWHVKz9CJyulzX1J6A8QxyWKQgMf483AMIbYVXhHZo13VkGz8DeQrFwDjHmvsuVbWNNp65bkuOxiJ6MO/QSxdu33qO17mMm3Qi78sTbGnR2lNKntlUVxWA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:29:29.5164 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ace82ead-e6b6-43bb-729f-08df55486ed8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8239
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Disable gfx13 pipe 1 ring usage from the driver.

V2:
- Skip the VM invalidation engine only when gfx_ring[1] has no scheduler.
- Set no_user_submission on the pipe 1 ring.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c |  3 ++-
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c  | 10 ++++++++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
index 11dc0aec093f2..7c52c91f3178e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -670,7 +670,8 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_device *adev)
 		    ring == &adev->mes.ring[1] ||
 		    ring == &adev->umsch_mm.ring ||
 		    ring == &adev->cper.ring_buf ||
-		    ring->funcs->type == AMDGPU_RING_TYPE_KIQ)
+		    ring->funcs->type == AMDGPU_RING_TYPE_KIQ ||
+		    (ring == &adev->gfx.gfx_ring[1] && ring->no_scheduler))
 			continue;
 
 		/* Skip if the ring is a shared ring */
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 5eacf1416e833..92a1d46dccf59 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -990,10 +990,14 @@ static int gfx_v13_0_gfx_ring_init(struct amdgpu_device *adev, int ring_id,
 	ring->ring_obj = NULL;
 	ring->use_doorbell = true;
 
-	if (!ring_id)
+	if (!ring_id) {
 		ring->doorbell_index = adev->doorbell_index.gfx_ring0 << 1;
-	else
+	} else {
 		ring->doorbell_index = adev->doorbell_index.gfx_ring1 << 1;
+		ring->no_scheduler = true;
+		ring->no_user_submission = true;
+	}
+
 	ring->vm_hub = AMDGPU_GFXHUB(0);
 	sprintf(ring->name, "gfx_%d.%d.%d", ring->me, ring->pipe, ring->queue);
 
@@ -3659,6 +3663,8 @@ static int gfx_v13_0_hw_init(struct amdgpu_ip_block *ip_block)
 	if (r)
 		return r;
 
+	adev->gfx.gfx_ring[1].sched.ready = false;
+
 	return r;
 }
 
-- 
2.43.0

