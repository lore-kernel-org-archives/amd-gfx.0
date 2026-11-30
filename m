Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC8D606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1z/ilC+E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 051BD10F012;
	Mon, 30 Nov 2026 13:32:05 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012040.outbound.protection.outlook.com [40.107.209.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBA9910F008
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eFhdjlxmtdMbSaVMwvcJcPx3hrYfo1mhz+xhVOINFvuIQalM6YjZ2I1CmCh+6KtXIfRZ+netRzy65+geIlcBmmjXNAJkxOPonhFpcUhLAOPAWebNLUJwrh7GERJTAx+OPgI1NRfYDKoosmtLBdoO9vkEpFgSCIHm0ECc8BhSz+14FihC557f6dmjpGE7UjY/QMY/gyqsPOGzr2XWveQaZXJVcrjKhjCIFuFEaoXqw5f/nDOJvpvyLhOMbVPdKco6jRiYAifxMbEpwN/1AY+GBNwXVNxJe4EfIhaGCtHORlAJYSnkT/RZfGvevyzGXhqX1K6z0fche2tG1rSdKtxJIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vI9s40c/znD6GYFX8nIR0QH5TZ020CQx9Soonxqc1QY=;
 b=DfY0G3QWCP9fCtx1x8PT9AeFizGVa++DSu0lr85hvVJUnyYivtVC2Nq+VeY+kMh9Vvnf+gwA+KaNdIa+xpW94Tts4jCe51EkJguAKnxLVjpab0/IEjB1ql3hn1+/0SMt2YYV7RUQmZ50+iXTlvA4j9tlTJr0LELTUfEY7+CamkKJLbjDyMyoE6bVCkgu/MA2wqU5XN3dl9O0xzIPTk1HhJitJlvuRXHNrJcuTHfb6QHMtpwsKBQmG6hzX+Rl/Gkkjg2LY1ks0lJMbobkFyY8HHEhBb9txpeDUruYFz3b8SZt1vaagAJxLsgSRuBY3gDHak7sFcYDGxcW7BvXrJEVNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vI9s40c/znD6GYFX8nIR0QH5TZ020CQx9Soonxqc1QY=;
 b=1z/ilC+Es4Mo4J/uAeGASC7q9vI9+QrvpfscB5Xxq4GYPDwCGEXQRN/uhLVJGSdQxTLrX3a3L0hW2W95hR13GS1miT72+sS9gT51pJgtmTzF9Iti6r1rv/TMvy/zEuhTmCgXAFX44ggCoPR9ngv7wN/LmZEgn/NjLMKYVMLZqdQ=
Received: from BY5PR16CA0016.namprd16.prod.outlook.com (2603:10b6:a03:1a0::48)
 by PH0PR12MB8100.namprd12.prod.outlook.com (2603:10b6:510:29b::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 13:31:40 +0000
Received: from SJ5PEPF00000205.namprd05.prod.outlook.com
 (2603:10b6:a03:1a0:cafe::57) by BY5PR16CA0016.outlook.office365.com
 (2603:10b6:a03:1a0::48) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000205.mail.protection.outlook.com (10.167.244.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:40 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:39 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 16/28] drm/amdgpu: add amdgpu_profiler_hw_lock() for ops that
 stop the hardware
Date: Mon, 30 Nov 2026 08:31:05 -0500
Message-ID: <20261130133117.3281156-17-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000205:EE_|PH0PR12MB8100:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b7af316-e484-43be-4b13-08df4ee64449
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: hkbnDPodtdIMEgeE+WTy2MYsiZB3HQYP7CLEZJzZyOEt9UP0tsLziflFMd5WoIdmNiIdtr6+N1a3SNRnBG7UQf2EPfPW8ui5RCK9IsFL4ecWPjTs9yoCfQvJQWr9t6zYEhb+QxLpcvE7A37vaMupPOD7RzpxVy8EQalNhNjOIVdLY7zfYkdQDajQlAMV7Nu1+GV1iRVCiqEHckA6vms4kIQZOvQiTIfkAilaO1xyqAcWbooSgQwQo0aLx6q1RrdGfcihzY3+OZRT8W4rapArHRKXkSVaL/h/Q5y+ILAFB/Eqzv/SvI1+qdUFlp6QEqBbCDk7ioenuIQ4Yu5pcx0AM7HSJSA3/Yj0OVZPp+1DuCfS0VHSxgu6INBsMV3dZpCOAfln8fprJgStwZLQYim18tLdgl8Cciz+d2/0JwFChOoFJLEyqQTnI5+u/tDFs4dSxOcARxzLiIZs2qbqVYjHe/9BiZcZEGFGRYkB4xBHIYIclebYS8wL0rhTSZRjpt/UmETqvMuXphmPonIrcxpkD/kjVnNvGyVEt7j0AcvgY0wWSkwApXrkPIO7bxbFJ0JSdNjOM0Gyq/cgVVtXsEV2hPPHsGR0JP+ESCfxekxnnVIsSDtIwAtkH5cwNVW/HunW3MIH10lRLqntxhSzf7xQIJwPydwe0oeEG6uzlC40RpxwusDsYGVU/Mlj0OMTW7ywHi1IqxNk60XqpjlstMkscA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TS9GhzK1JF0WKchonYABrwTYg047QKynQsUBfwyokl9sUX9SGm9gMCRwsZQI+z+uidBgRI9RW3jiyjy92uQbeA21j/LSP5DXXe1FfK+1NIXYrGZvym+1Y/rgQHrDNFYMZhw1B+iRSCfrjqy0FAeVJK//y+M8l27q/0diBYrEZazMFpb6g/EBvY5UkcXSxoZYvKyIEx6Br9vgq4cMJauv9kQSXCNDCg07OL4Z0A2TL54WqRxtOXtInFsQd35rYOYGtsK+JC3LXvJbWjTKkyc+aWgCJUp/IP53aRkmBdpCR5NNgSblrNaGmGnysQU+hwmW2OHfdfAoX6Y/6Q21qVEAmplZMKnsd10CkIwxjWouTevVNMeghoBdWlsZmiXIgb69IuLIx32uFjqh6vKvV81nSN1GrVFFONl6q3rA3wM3h2e1WiaqXANrMy70lN1t9ZpY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:40.3980 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b7af316-e484-43be-4b13-08df4ee64449
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000205.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8100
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

An op that finds a GPU reset in progress with
amdgpu_profiler_hw_trylock() fails. An op that stops the hardware
cannot do that: the hardware would stay started, and a recovery that
ends without resetting the ASIC calls no hw_fini to stop it.

Add amdgpu_profiler_hw_lock() for such an op. It waits for the reset
domain, so it is called before the feature's lock is taken, and the
wait can be killed. It returns 0 while the device is suspended; the
hw_fini of the suspend stops the hardware then.

Add the rule to the documentation of the profiler callbacks.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c | 32 +++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h |  3 ++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index b913b9d4497c..5090792b194f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -428,11 +428,41 @@ bool amdgpu_profiler_hw_trylock(struct amdgpu_device *adev)
 	return true;
 }
 
+/**
+ * amdgpu_profiler_hw_lock - wait for access to the hardware for an op
+ * @adev: the device
+ *
+ * For an op that stops the hardware. Unlike amdgpu_profiler_hw_trylock() it
+ * waits for the reset domain, so it is called before the feature's lock is
+ * taken. A suspend can still begin before the op has that lock: the op only
+ * touches hardware that is still marked as started.
+ *
+ * Return: 1 with the reset domain held for read until
+ * amdgpu_profiler_hw_unlock(); 0, with nothing held, while the device is
+ * suspended; -EINTR, with nothing held, if the wait was killed.
+ */
+int amdgpu_profiler_hw_lock(struct amdgpu_device *adev)
+{
+	int ret;
+
+	ret = down_read_killable(&adev->reset_domain->sem);
+	if (ret)
+		return ret;
+
+	/* Set before hw_fini is called on suspend */
+	if (READ_ONCE(adev->in_suspend)) {
+		up_read(&adev->reset_domain->sem);
+		return 0;
+	}
+
+	return 1;
+}
+
 /**
  * amdgpu_profiler_hw_unlock - give up the hardware access of an op
  * @adev: the device
  *
- * Ends what amdgpu_profiler_hw_trylock() began.
+ * Ends what amdgpu_profiler_hw_trylock() or amdgpu_profiler_hw_lock() began.
  */
 void amdgpu_profiler_hw_unlock(struct amdgpu_device *adev)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
index 7ac263799184..4dfa7eca5c29 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
@@ -89,6 +89,8 @@ enum amdgpu_profiler_feature {
  * - An op that starts or uses the hardware calls amdgpu_profiler_hw_trylock()
  *   under the feature's lock, and fails if that returns false: a GPU reset or
  *   a suspend is in progress.
+ * - An op that stops the hardware calls amdgpu_profiler_hw_lock() before the
+ *   feature's lock, so that a reset does not make it skip the stop.
  * - A kernel thread accesses the hardware only inside
  *   amdgpu_profiler_hw_enter(), and never sets up or restores hardware state
  *   itself.
@@ -152,6 +154,7 @@ void amdgpu_profiler_suspend(struct amdgpu_device *adev);
 void amdgpu_profiler_post_reset(struct amdgpu_device *adev);
 void amdgpu_profiler_post_ip_reset(struct amdgpu_device *adev);
 bool amdgpu_profiler_hw_trylock(struct amdgpu_device *adev);
+int amdgpu_profiler_hw_lock(struct amdgpu_device *adev);
 void amdgpu_profiler_hw_unlock(struct amdgpu_device *adev);
 bool amdgpu_profiler_hw_enter(struct amdgpu_device *adev, int *idx);
 void amdgpu_profiler_hw_exit(struct amdgpu_device *adev, int idx);
-- 
2.56.1

