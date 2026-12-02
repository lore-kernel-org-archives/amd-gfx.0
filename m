Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEE1606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0ZCgk1Kv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 622F9112030;
	Wed,  2 Dec 2026 09:50:44 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010056.outbound.protection.outlook.com
 [52.101.193.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48964112028
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BrIp45Twax5NMQBu8+31aCf562Z+qK6wENqDaWhw3ZZ2F9EBp+Wtn6fu7FCUhMr/Mxb2OSQsgRIy6pkjYQYzWJekYGL8eK3iazSKiO7aBCSWUXGfuxL44jSiK+CXNxgkm6H46bxBd2SBPptUdHqqKVFV4fjFaKOyoWb8MzDJJGZ6GfTneuSlV6BI/6umCl3GSpk7/xkoWc+dV3YIYsk9w6YOOg76AzKIagrgyz/+Di65rC6gpRRsjz9L0EyV+60Uu/QDb8ZuvLynpncUVegRreECBE80ruI4JI3wgtpvGnGW5PD38twJdHmLTWPJ9UkyUCDqSc5bscljo4vXhWebhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mk/SDI6Cl4p5EeR6fcFzWnPuVsGH8NHFTN995ph1JD4=;
 b=jW8iRGUiLhSRR4CL+HL57s7YvXJWYNT1pBctM0hGGf9shnxMwQmyVC9LD5mjECSEzNb9hHtw0OeH+zRst6fSRAh/eO+348OUebSMtiLFTJCN4mXvedTRUQvx1ymabb2qLcwjhwiY0u882x1zN2qEen4rSGwUlGebbs1A1xghphRVl0GIaPVK6tFlAiDuwM6wHdv2/2UZeiG8I4j61odr+t2Jz2XHpUjd5eGfPZTIOBM3DGQYF4YpVD7a2HOnY2Hk7DbwwyUL9kKWn44VoPaGDdExG/r1nJC71qcNKZ1HW6QpSZQwUfxa7bxd3QdhL1qoHeHqhQiXDKfr47YnYEZrCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mk/SDI6Cl4p5EeR6fcFzWnPuVsGH8NHFTN995ph1JD4=;
 b=0ZCgk1Kv1MhoygoS4g870gG8qbzUWAJvWn54/3J7Rh7Qhlx9NOXw9MFGKWuUCez8GKgFm+wR9JblBq+h5Yv8hM5LtaWwfiK2zZWTOKWVVG7vtz0lrLDskxkl0FqUCmZLXqJg03eL1KrEDtHxyNHNst1FWSsAMYn/XKgM6olzQ8c=
Received: from PH8PR02CA0043.namprd02.prod.outlook.com (2603:10b6:510:2da::12)
 by SJ0PR12MB7036.namprd12.prod.outlook.com (2603:10b6:a03:483::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:32 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:2da:cafe::74) by PH8PR02CA0043.outlook.office365.com
 (2603:10b6:510:2da::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 09:50:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MW3PEPF00001657.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:50:31 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:30 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:30 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:28 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v3 03/14] drm/amdgpu: Cancel WAIT_EVENT waits when a queue is
 removed
Date: Wed, 2 Dec 2026 17:48:51 +0800
Message-ID: <20261202095013.4175988-4-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|SJ0PR12MB7036:EE_
X-MS-Office365-Filtering-Correlation-Id: b8b04392-0656-49dd-a5cc-08df5059b41e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|261009223027099003|22082099003|18002099003|260925022911599003|260925021911599003|10067099003|260925021311599003|56012099006|261022105027099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: /cPPU167hSdBzrmBEh/91T9kiGdmds3P76oPY9fAXHx+5sywXr2PJEzcr0PshI7iJrLCYeZwCI0TJEHPvOOjHDEkczXoS562Kk2XdH40OxdmfT+R0irDpsctFluZBc+VAUPZTe9q13BX+yFJGoCooxBzEQTInJLBjvB6G+PnRw4wW5UhAC9aCnlPUiV6vg2r86E0pxYAt4MlJw9xDHbRwMpMy+yH4kJGFPySaJHjtivjVe/m/f27toK9va+fKkf1nSDaLKggyuqHOaCaitsevFbKIox+s3eSaty6gNkrqwt5/Aoui4EA9DHQ42yD+1trNmH/0285sqGhARfwqI4//NRWwXqljzgffiEKpn74bB4RKAcq2C/vo7sWlJzlu2glO9Akxk35rfZhrT2Ii2VaoD1XInlSuPeEThiUUtCabLYJzQdo5j9Zr1Nj88ZjkyY7oecbf1MWF2lFY3LSQqHYt0b1RIsm2EoL89aAp4YRafsY+1yIJa8o9RFzHJpQKPs1h5TDu5syrI16sKoVM/ONwSUoVUWNvvoYNHXpdquR+8NwCUn2R1V7nixfpjdfDWDmqiIRY/OQtX6Cu8ocSDVLT0qm9WEiLkHEIugJVTwmX04VKXwwUovydZFNwVd3NoFNHHG2F8Bgmp9llYRZPAf0j4xpDV0iNEWzumfx6xa4/x1jF40b/EvhJvmXCugRIULlk93ywtObcwU3+ib7q8uEsg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(10067099003)(260925021311599003)(56012099006)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kHcP6Az6N69v4Evx+gHS1ZjPFclzpG1HhzhAXmMIYmz6Eu9xFlKYrFxbyeEBFnstUy3PGEbtwjYSJHOnH9KodjegKrr/jPsSRFJluEbejUVWzUXW0ciribyEZHcD22ZKWt/Up9oGazLQhpXKVUPGLAVTi3SIhpZmqWxO9OXYUsh3WFu3UUgKtjQOu1tMAduz3ejuxl2JE3rzCqd8WSbWbDi23fH8XpuacBGrmPi8iHg54rMUFd4zkH/gpyY2mu2C4c1A4WTkH/Oora44n6mtv0c+M/HGWK8ulK6tU7Ln4GtyloKSeC7rg7vrhP6Q1cueXDWKOPuf8hlADH2OQv116H4WXR4P0QUjnbqOl0jTUt1QUGpTYshOJCYI8OHGJCKl+PojDtyWYqhoIKSEQdVS88RsQNZRWliy2rFDKPUBeeP66jwTfPPzhNBrXchlZAwD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:31.2776 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b8b04392-0656-49dd-a5cc-08df5059b41e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7036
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

From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>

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
2.50.1

