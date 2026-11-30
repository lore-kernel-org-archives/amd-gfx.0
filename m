Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6C7606A32C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lj3Fc5+7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E276610E226;
	Mon, 30 Nov 2026 08:30:46 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010027.outbound.protection.outlook.com [52.101.201.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5611310E193
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zDYwu6yyJg870PJHiT5fcwThJEwAnhvoKNqRv/AXvQG80XnlmnhyLN58UBRnzA9GzrSCKWeMkO4suEqKWYzikz1+TpH0SDZoeBjFaSadB3T3Jf41IZ+0SscmDzuqXoUDQkgNxENPI3E7CUbcOkK1QX0c1RqeH1KJhurveb6pRjzTzqJ+s2S9/lAOhLvK6u3p3NegAuq2/G+uPVwbKHSPvNwWHIFMBYXw2xPi001YeQmRylXUxC3QUebZld5iPyo6nLpAtFKK2u0Ar3506tQcmP6u3ABeiwwXHuAQh7kLNJSLDhbshS1kvEifLpU2bUhnr9MlpOjoTu7AfuV5fMQrZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VWd6yBPNhpqaxWm5cmJ096G4fFYOdFP5mXamNRndAwU=;
 b=aYpSGxAfULsM+wpgt7OzLfch7Qk2sR2XXMIswlW2NqQUxUwI7kEAkvytDWYKYZrvFRAjotqtJhWqW2wwPM6SW1hRdwxrLIMrMDpKDihUJAkbCE7veI+i9KXZVcaMefkqUNK0TNgQIITnlB5MNk41wp+TAac+q5tkN8N3i1oPRiJ+gL5de2Da4w5iDDrgT/wS9F/GpSMQOl2RHjw6FqFGCcJpDWJtyJzVAnpa+NCDacEvxqiHYBKcLYpC+rjv0CNufMeK8MrQ1tXFbNdpXtzxoOUHFDhZUyv9EJpzHuUT5YcJwS3mdaFgxdsiliKm5gwoRCZJ+sLHT0h14sd/DzBEmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VWd6yBPNhpqaxWm5cmJ096G4fFYOdFP5mXamNRndAwU=;
 b=Lj3Fc5+7K2mxBlde1sortidzg/ZV0n4jywm3NvhLX7aBT+GPf78SozcDFXRjAWnxpY03uTnkWgSb5uOmmKeExWINuml4YsCu9TjqrVWZOCe+GrWfWQo98C+oa+CvTuNOTMNCp4dNDSCv6tGvIeElQjdLZrhbQPWTL1VkC17u7KQ=
Received: from BN9PR03CA0630.namprd03.prod.outlook.com (2603:10b6:408:106::35)
 by MN0PR12MB5932.namprd12.prod.outlook.com (2603:10b6:208:37f::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 08:30:35 +0000
Received: from BN3PEPF00022BCD.namprd03.prod.outlook.com
 (2603:10b6:408:106:cafe::1b) by BN9PR03CA0630.outlook.office365.com
 (2603:10b6:408:106::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 08:30:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BCD.mail.protection.outlook.com (10.167.248.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:34 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:32 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 03/11] drm/amdgpu: Cancel WAIT_EVENT waits when a queue is
 removed
Date: Mon, 30 Nov 2026 14:00:03 +0530
Message-ID: <20261130083011.1744608-4-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
References: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCD:EE_|MN0PR12MB5932:EE_
X-MS-Office365-Filtering-Correlation-Id: b65622eb-6c54-474a-c6ad-08df4ebc3461
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: B5FnEiAEshYUyqOtGswD3ebj4JaPp+wFZsJxwRk85bcY1lPbvDG7KDoy1vrc+gX3F2oguxjp1tABZdigvai/WntePe5p5EIcrz2g+wKuXht6OHEVieZyigA8seGg9hqveNQqYYLPewKyBoMOL/haQh74FPQawHQUo21iEiWv0vKMu2O/qjl5W+F4zpEFIXqUNM8zjqyeoAxyIZgfVrbUZ+kGX4MLX4QCWJVyhHAgO+8qGIJlo9/hpsX72ceIFZ0FdX0zLkn8X3iVR5iizxzubDMmCKwZMj9P+dfS9Mk1kg7KNkpsSN7rlrCTdsL5bEJRJc34XzVacfaD09HGl/ttJEtFiifyCu5LfZMbb/gIa64M+bUwz7bSTH/Y5gbdiuErBucrEEFD5FopPTR9K9fAgyrXyNYThMHZuOpqGmdchxDbjRNesYRPzZKpnCCXSqa5iNaikR/tFPp2vCHA2iqtfCTfY/ypWUyIKIaQp8+y6OFdgRjkj/k4G5o5N6Gk08NFV2gdAe/VlUMmpQxeuP8kI9OkuUS7tCdQOFixKsBIvPXD61AQLNKMOh+cX8CvwuOcMeb2pWShwC9ZD8BMwhc6bQQqT2RsuHsrWOST3/Qd4KqkuAt4E5URt77ZFdhVggUE3k23npf2+98RqBAnSPiHXIb62OkaeucqQop/GSlluQjtV9/dDuVzGBXWSLds/CUD/q5jnZFU1HOLevS6u0ti6w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mt6G5c1u83j47U7VroJNDUhJ2wIy/m+/pyrriqcmxe2XKEedQVSrJvFO2NBfmqyAvqYyAjkblGCovjTChai6bOkxEBcDXByMIB/cNN3zJxsMf5GXGNTsR3wi0Unnp/SeYONKYCU5JkZrFPNtNIeetDtDQvd28ha+RVwYcmYt393iT4kFXGPfI9hHfhCmduS4FGTzOHB2MKzBL80GxEfz2wWXUNWIYRhjz/MTv24fed+6tOy0Tg4LF5X1UA+Om1g2Lk7Cywdg/vM2CQl1yZrp3IntX2hg7ZSA3zN+/aeKKlUtA9yAtZ9yN8cTVpunTUQ8yKQJ8/NywVRgza4qfEymo7eloGo6nVzVySdpC3bXv8uyH5OoUKLppDxfpLcp6FthaZ7HyRahCqxteWHLjm23SL0QV2IC+WYGMwwktx3yB6n2mtYCWwEwXsE/cKR28YUa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:34.9093 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b65622eb-6c54-474a-c6ad-08df4ebc3461
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5932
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Queue removal wakes WAIT_EVENT callers, but their wait condition
does not observe the closed notification state. They can sleep
again and retain their queue reference until timeout.

Check events_closed in the wait condition and return -ENOENT when
no matching record is available. Use READ_ONCE and WRITE_ONCE for
the cancellation flag access and document the removal behaviour.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c      |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h      |  5 +++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c | 15 +++++++++++----
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index f60a9b437cff..310f254d23ce 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -95,7 +95,7 @@ static void amdgpu_userq_stop_events(struct amdgpu_usermode_queue *queue)
 	/* Match the IRQ producer's lock order. */
 	xa_lock_irqsave(xa, flags);
 	xa_lock(&eventfd_mgr->ids);
-	queue->events_closed = true;
+	WRITE_ONCE(queue->events_closed, true);
 	xa_unlock(&eventfd_mgr->ids);
 	xa_unlock_irqrestore(xa, flags);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index f2788f1eb2f1..6fb350a83328 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -102,8 +102,9 @@ struct amdgpu_usermode_queue {
 	struct kref		refcount;
 
 	/*
-	 * Readers hold userq_doorbell_xa or the EVENTFD manager's ids lock.
-	 * Writers hold both, in that order.
+	 * Bind/IRQ readers hold userq_doorbell_xa or the EVENTFD ids lock.
+	 * Writers hold both, in that order, and use WRITE_ONCE.
+	 * WAIT_EVENT readers hold a queue reference and use READ_ONCE.
 	 */
 	bool			events_closed;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
index c21a10c4c5c1..5558446128f7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
@@ -447,6 +447,11 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 			goto out_put_queue;
 		}
 
+		if (queue && READ_ONCE(queue->events_closed)) {
+			ret = -ENOENT;
+			goto out_put_queue;
+		}
+
 		if (signal_pending(current)) {
 			ret = -ERESTARTSYS;
 			goto out_put_queue;
@@ -458,10 +463,12 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 			goto out_put_queue;
 		}
 
-		remaining = wait_event_interruptible_timeout(mgr->wq,
-							     READ_ONCE(mgr->dead) ||
-				amdgpu_wait_event_has_match(mgr, args, queue),
-				remaining);
+		remaining = wait_event_interruptible_timeout(
+			mgr->wq,
+			READ_ONCE(mgr->dead) ||
+			(queue && READ_ONCE(queue->events_closed)) ||
+			amdgpu_wait_event_has_match(mgr, args, queue),
+			remaining);
 		if (remaining < 0) {
 			ret = remaining;
 			goto out_put_queue;
-- 
2.34.1

