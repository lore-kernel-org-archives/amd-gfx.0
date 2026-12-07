Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18134606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HEfX7ia1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADB6310F19A;
	Mon,  7 Dec 2026 10:24:17 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010069.outbound.protection.outlook.com [52.101.46.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CCEB10F19A
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:24:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xGpnXn/IvKkUa7ZlepnEAJ/uiYuDvDyfPSqhr9Sk26SCDZJvpZGuvi9kx20kLkCaD7aMS6t7Cy5lnP+xFWdpjIs16Pn7mk+lYO1nuNhlVlGSrK5C7E2cQE9sFSh/37nchxDcGR99nMU4wpDQkIrY7Rr9Nvrz554fhRKu/Et5TeoWunHwequMytKzi47pvxZG+35Lhf16OsbgyXsOnizSBnpM/2uLK8/JUyHFuhlafXCENcqn8xKe/pXstevegD4qtKxd+u6bU7JEDNPuUDijfPAhE00xJshEokeUnyoIrvNnPPviiKJURATK1wSaxU7UcIyrYzIV2iLpTyIPU/G6FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oHo3inPfmXHroY6WvWwIiuY+RBPoWdJNxi42jJBRSfA=;
 b=hlqWHKdB/JetmR0AwNTcT1CTG4Kf79myg9nnZ33xxD57y1PbqjKYAmHIKiWFlRqUcBF9KOIHwoUZKlYMgZijOLnlern5QwB1UM3lzJ3nG1NE0ziJSJGAWZnQONecrwKd+B5eSc6KWyESbY+DfL5DmYLLaUvTuHOVNrryKdS25YBgWwbCAOXbfY4IO4REmnxTUUWn6xUiJiyeoofERscatSr8mnrNY9xSD2wsJtQAfb/BOz3XoPAC6zEnyZs1E5e6Tyuk8/Q9Wb3Fnc2wzb9HBkCMRx0zU7ed0RbAmzhLg35/bpGAp0w3ZulNcNq14yCDgXhs94AMvarF5/ajnHz0ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oHo3inPfmXHroY6WvWwIiuY+RBPoWdJNxi42jJBRSfA=;
 b=HEfX7ia1w1pXRXzCetmE9YWrITwjJ1MT9YC1Dk15UScd4RgRlKKfBS7BlwLkisxppYqvGoOodDsSTU54efEs3EspO8gEnOpCP7oZaQdeEMlKjkMdHUrK3uJ+hsHnFjuQy2yAtkVfM9A/UZFWChSeyO8lu2/m/Db0FUtMkqfNL2Q=
Received: from DS1PR03CA0003.namprd03.prod.outlook.com (2603:10b6:8:450::16)
 by SJ5PPF6375781D1.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::995) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 7 Dec
 2026 10:24:02 +0000
Received: from DS1PEPF0005344E.namprd04.prod.outlook.com
 (2603:10b6:8:450:cafe::75) by DS1PR03CA0003.outlook.office365.com
 (2603:10b6:8:450::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:24:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344E.mail.protection.outlook.com (10.167.23.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:24:02 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:24:01 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:24:01 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:24:00 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 50/69] drm/amd/sriov: add WGR reset host
 framework
Date: Mon, 7 Dec 2026 18:23:54 +0800
Message-ID: <282db46d34142a8cffb7d0fa5f7a6538c7284818.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344E:EE_|SJ5PPF6375781D1:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c77ae2f-6441-4bc2-08dd-08df544c36b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|11063799006|18002099003|22082099003|261009223027099003|261028144727099003|261021121427099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Me2A2kM2ZWNeXeFoN372lwGtTjC8qrky87tduxINBJqqwcc1a9Y71AmqhHd2xdnUjeGDFy636LGkqazQLB3uXgXTMBDd1aaQqZO1fu6MaN3XZlDT+KRDeg1k8saFZ3fb1akup1juO3wGS5qLCCbgRarodzxqXoOOR83AeJAuQpWhBT4LgSStTsoKpmuuUlRhB2uDb9feY9qu/WSPIUvP/gwcPXFZ9dJVt0ZcqceeDr9G+rVbA+uUCPSkr3PXwkqfnPxi1bCO+k4OsFFqfC5Q7at5L9Lhh4EoRwLKNQXagiijL5JNJsqc9CBb97dRxWBLj/PolqZJmIKupYEE3mZLXEy6jPs4cya4vW9QUbD/RgyVudLYdba/o6rGavGi7Tesd8CMcTdIHwVPrs6TWMDDHjMFtXUYFMG1q2mWyaJsrL//+d+H2U3eyjp9KcL93OSyf321tbzYYysQ47/oXluYsFqqzK2I85OxWrvj9p98ocziQ5S7HjG+HPgL/0oRKBeAZFCTzQVmImKJTZ+LfsB955Rz/x6ivpcIF+ARipoB06nYCSU+n4tnIpwqmG6yVe+U0JpqGMQ8wNuyjKyWO9Y2+XmgrkP59+w6JChapx9qfLO9T05G0y9AJ4DX5zwA8OKr+OOybzfplDkrxL4SQmqemAnINmNjwn3K1RhX/4JQwLzO22SQlTkYXlILjV5vZZEWweT0Srp8+Gz/cWVXPttQsw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(22082099003)(261009223027099003)(261028144727099003)(261021121427099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GDbIlZOrA/McHA3LcTuI8wYv/9LH320kl/Qhnk5CAI4d9hRjVYeaEtlp5AoOfs1bIpxEPSKnNG6L6wbvnvKoIkQX5vDk97bR7sLvIJLJmSc8zDPl3wN9OlfCV3zFFS54I+MZtABZYusI9pr05obs0FFtzp64BAnuIl94BuiNuyfoZmJXpIBvEM3RnS8uqqMuHFdyG/ICjE1jCwBoi+aeLeBAbpL5LYE0K9vq6ocOALN8UtdFW/e8AdPxLfzFABMElcbo4tbXD2ViBYLN4Rq5MKVhpUxRnauodf69NUs0M3HqEgtcFkwSlUJLLhMWazpNcLzEaiye4s/950T3aMaFK0tDP3R+muZtQUHLdi33QRT+beS5MdY6Gm6JVFcbdKeLafyEY2ObkemeMeC72ZS8RgB6ksZzOqSHsfMIZOHU/u9sPT+u+9Tpa6LyR184s1G9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:24:02.1270 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c77ae2f-6441-4bc2-08dd-08df544c36b0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF6375781D1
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

Phase1 suspends the SR-IOV host with the display, and phase3 resumes
it. Move late init to after the IB tests on a full reset. Stop the
service suspend walk on the first error and unwind.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 31 +++++++++++-----------
 drivers/gpu/drm/amd/sriov/sriov.c          | 23 +++++++++++++---
 2 files changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 4f5b63c0a9ff..a40ad908c1eb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -3209,11 +3209,12 @@ static int amdgpu_device_ip_suspend_phase1(struct amdgpu_device *adev)
 		dev_warn(adev->dev, "Failed to disallow df cstate");
 
 	for (i = adev->num_ip_blocks - 1; i >= 0; i--) {
-		if (!adev->ip_blocks[i].status.valid)
+		if (!adev->ip_blocks[i].status.valid || !adev->ip_blocks[i].status.hw)
 			continue;
 
-		/* displays are handled separately */
-		if (adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_DCE)
+		/* phase1: DCE, and the SR-IOV host before engine hw_fini */
+		if (adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_DCE &&
+		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_SRIOV_HOST)
 			continue;
 
 		r = amdgpu_ip_block_suspend(&adev->ip_blocks[i]);
@@ -3543,9 +3544,9 @@ static int amdgpu_device_ip_resume_phase2(struct amdgpu_device *adev)
  *
  * Third resume function for hardware IPs.  The list of all the hardware
  * IPs that make up the asic is walked and the resume callbacks are run for
- * all DCE.  resume puts the hardware into a functional state after a suspend
- * and updates the software state as necessary.  This function is also used
- * for restoring the GPU after a GPU reset.
+ * DCE and the SR-IOV host.  resume puts the hardware into a functional state
+ * after a suspend and updates the software state as necessary.  This function
+ * is also used for restoring the GPU after a GPU reset.
  *
  * Returns 0 on success, negative error code on failure.
  */
@@ -3556,11 +3557,13 @@ static int amdgpu_device_ip_resume_phase3(struct amdgpu_device *adev)
 	for (i = 0; i < adev->num_ip_blocks; i++) {
 		if (!adev->ip_blocks[i].status.valid || adev->ip_blocks[i].status.hw)
 			continue;
-		if (adev->ip_blocks[i].version->type == AMD_IP_BLOCK_TYPE_DCE) {
-			r = amdgpu_ip_block_resume(&adev->ip_blocks[i]);
-			if (r)
-				return r;
-		}
+		if (adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_DCE &&
+		    adev->ip_blocks[i].version->type != AMD_IP_BLOCK_TYPE_SRIOV_HOST)
+			continue;
+
+		r = amdgpu_ip_block_resume(&adev->ip_blocks[i]);
+		if (r)
+			return r;
 	}
 
 	return 0;
@@ -5434,10 +5437,6 @@ int amdgpu_device_reinit_after_reset(struct amdgpu_reset_context *reset_context)
 				if (r)
 					goto out;
 
-				r = amdgpu_device_ip_late_init_phase2(tmp_adev);
-				if (r)
-					goto out;
-
 				r = amdgpu_userq_post_reset(tmp_adev, vram_lost);
 				if (r)
 					goto out;
@@ -5480,6 +5479,8 @@ int amdgpu_device_reinit_after_reset(struct amdgpu_reset_context *reset_context)
 				r = -EAGAIN;
 				goto end;
 			}
+			if (full_reset)
+				r = amdgpu_device_ip_late_init_phase2(tmp_adev);
 		}
 
 		if (r)
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index dd85f70611e5..848748fc3c60 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -603,7 +603,7 @@ static int sriov_suspend(struct amdgpu_ip_block *ip_block)
 	struct amdgpu_sriov *sriov = adev->sriov;
 	const struct sriov_init_func *func;
 	unsigned int i;
-	int r = 0;
+	int r;
 	int tmp;
 
 	if (!sriov)
@@ -618,9 +618,24 @@ static int sriov_suspend(struct amdgpu_ip_block *ip_block)
 		if (!func->suspend)
 			continue;
 
-		tmp = func->suspend(adev);
-		if (tmp && !r)
-			r = tmp;
+		r = func->suspend(adev);
+		if (r)
+			goto unwind;
+	}
+
+	return 0;
+
+unwind:
+	for (i = i - 1; i < sriov->num_init_funcs; i++) {
+		func = sriov->init_funcs[i];
+		if (!func->resume)
+			continue;
+
+		tmp = func->resume(adev);
+		if (tmp)
+			dev_warn(adev->dev,
+				 "SR-IOV: %s suspend unwind failed r=%d\n",
+				 func->name, tmp);
 	}
 
 	return r;
-- 
2.34.1

