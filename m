Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DC8606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 17:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hDRlmYVS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDB6510E79C;
	Tue,  8 Dec 2026 17:40:31 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011037.outbound.protection.outlook.com
 [40.93.194.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FBE610E0F6
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 17:40:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MwPyCtKvr/7U8K3CwIHLUJK/UCCdc+lOf81tSGtMo2W1fkGSlwkbiWQnJ5bHpoNbc8nIrh8NHwsj/kTfNvN+B0Y8I7wfsg4dEhsHlbW2/0eKATOd8326QCsrZ2jWYT4Y3Z0zB1Xi3oZlwPVLY4lWjXjduW+aSIdfkTQWmZn/f0ON0les7q1fQ70cYutLpwJ4Ix6n/XnAca4971NNoOprMGOe4IpGZVbV8iePVLVXJ7/kWRq+SL220W9FEUSRbNl745hdNvS34CilR1SPR3Lw3pV6FMdAFI9NPx0kjED6Hqze2MlpTwINCDQxJAg0NABmThbUM3o9vCYtqyAMPoCMiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YZBCk8EUV3UaWbZ6o6E3w9j1vAUtZOVXEG+KxekYFW4=;
 b=EEHYVOw8Do3k4j7ouA8rxwmeeXrnQ4KB7WZjtxESPdzXsvdhzUb+A9Ykrj/yte5i4umTSlYm5cAxfXbyu9XkJ9mkO8rlsHPTXaNKUS3u1EGj7Q0FaUHiLic/PRss1/CdEm3EXFPyZGl5YWkal8xgLDjX28H6GjZNTxvPpqAZaDHGSh1iJJvZZpWZeetMhBGJ/G8yVq8NwUPZt0jP3i4Ty5xN5HEihFmo+z/+54gvcxamZ2RKThfGSe7J4e7K9//powuDr1ukowAiGrHTbfUjXABOLmv3Yc41k0gR13aB3TJCY4mXG3qA6EGFFLdpw7xTMa8h9P8numxZxjySjO2waA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YZBCk8EUV3UaWbZ6o6E3w9j1vAUtZOVXEG+KxekYFW4=;
 b=hDRlmYVSUaUTqNjjfDgnsi21jQgl6HqDcw6Q/WMm8KyqRGh862CFzdT7HERfUKQMqgjcTy3jpE/eP7LlKHj/20cgGHgCHsjG1sJwOxLBQkioSt2q6b0uutgHc5oTPNJd290gqlb5TSDM8gPojiatD/GqOaBES3dIl3YHXa+IsEY=
Received: from BN9P222CA0019.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::24)
 by PH7PR12MB9103.namprd12.prod.outlook.com (2603:10b6:510:2f5::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:40:20 +0000
Received: from BN3PEPF00022BD8.namprd03.prod.outlook.com
 (2603:10b6:408:10c:cafe::5f) by BN9P222CA0019.outlook.office365.com
 (2603:10b6:408:10c::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 17:40:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BD8.mail.protection.outlook.com (10.167.248.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 17:40:19 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 11:40:12 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 11:40:12 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 11:40:12 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 3/7] drm/amdgpu/sdma5.2: don't access registers in MQD setup
Date: Tue, 8 Dec 2026 12:39:58 -0500
Message-ID: <20261208174002.1861453-3-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208174002.1861453-1-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD8:EE_|PH7PR12MB9103:EE_
X-MS-Office365-Filtering-Correlation-Id: f31d3732-5260-42f5-3666-08df5552543d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|11063799006|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: gt6KiRkYgim0ayA8uwALOEkeehWjFDCvscz41zPiQ/96HWDetVX+yNzmNC6Y7hhdxWPDvB26D8R71PK/GLM4y9IS2H/dbQMI1bFIF4IgPclgZGdjaKvece9EAOoILO+rzk3jEU+OEfKOlblOhlg8t1VtNzNnqyi098gVM+zkYJPssLT1xAURWBfIzG3eniGHepRKf0YpKTRc7F2sqblzHw6xW6FsyGig7wHWSTwlTXfbTxyyL/cmAhh3Tepexxe8RLCy6YKckqOcdE0CTbHB8tcHm8buBAcBESe1rTnk/PZye5hbRc0p7MkCXn2+8lfPRk9kB8xvYiR/YwtNYJDR08E/sLHYlsfZCHIFcGJXhOkLlF752L/Tz7XNZ/gFWTOO1iM9midoy3y02MRS7jYCSyD41T6+hvKHPGou3+ENUZEEX99DBHPIUQiF+jTujwaiyV70/Y159sPBRSHIkpcoVSp1zjDNDodPiCZNjsD76CZdCSaoo6cywlnzhESaArnmSMeM8eBpJ90G3nLhOSxsQInuwuqAPKgak5z/OahqtT1vEKTr+5KO0QE8RXLIQ40KbH8kZe9B7yhec1gAj0udq6VK3JBYAlc1TH06+8U1h2yR1wXRP9VYTFtqW7Yc+PdgpsI6J2b67Y5fEWojdV3H2t0QylqS8bWCLKZJCM1bC+YXag0iIXry29XEMYe1oRQ2+8FYybuSFU5Vv5usSe19uA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2xklGyG8E0T8moquTVKbiihTWM4SxEtGcExLrHT5VETAWINhEe6xcRtEwM7IqpSv4Tl/M13/zWfJM5EkJRbFeVH7HxUP7w6KhWclcS3g7ppcIqlMfcvdROUDiXrcKJncM9XoOtsW4lIX0WErxmJ0yhnm0mMJLI0TbjQes9wry/FvfDeLKa5NNBZhRikwEYT+sS/zxZddTGC5bpMVA1bEx1glQJpjyFJN35/ZAsNe0cbL88/w/ZL1CGdpAPYvthMJ/yh1/6rLpTqowcpusewp7b8fiOFvHMLJxkhEYOSQ+H95eWhps0bnjHeCWTETeFj+jbRNnDekPg1BsdcKjcM+K4yWZBhqNFc/8nuZcROC+6gVmyYgnTYADZ0H6Pwgs2+wJDyW7O3UfH2+k2k+6RuuC7+FZgYW4Pk7sBqd+dE+pQ82/KVkvs3kl5S6tK8uSA5H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:40:19.8423 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f31d3732-5260-42f5-3666-08df5552543d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9103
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

No need to read the register state from the hardware, just
program the settings explicitly.  This could also cause
problems when gfx is powered off.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c b/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c
index b3692d22fb6ad..43a8f0a85cca7 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c
@@ -832,6 +832,7 @@ static int sdma_v5_2_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v10_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_rlcx_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_RLC0_RB_CNTL__RB_SIZE__SHIFT |
@@ -842,8 +843,9 @@ static int sdma_v5_2_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_base = lower_32_bits(prop->hqd_base_gpu_addr >> 8);
 	m->sdmax_rlcx_rb_base_hi = upper_32_bits(prop->hqd_base_gpu_addr >> 8);
 
-	m->sdmax_rlcx_rb_wptr_poll_cntl = RREG32(sdma_v5_2_get_reg_offset(adev, 0,
-						  mmSDMA0_GFX_RB_WPTR_POLL_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, FREQUENCY, 0x100);
+	tmp = REG_SET_FIELD(tmp, SDMA0_RLC0_RB_WPTR_POLL_CNTL, IDLE_POLL_COUNT, 0x40);
+	m->sdmax_rlcx_rb_wptr_poll_cntl = tmp;
 
 	wb_gpu_addr = prop->wptr_gpu_addr;
 	m->sdmax_rlcx_rb_wptr_poll_addr_lo = lower_32_bits(wb_gpu_addr);
@@ -853,8 +855,9 @@ static int sdma_v5_2_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_rlcx_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_rlcx_ib_cntl = RREG32(sdma_v5_2_get_reg_offset(adev, 0,
-							mmSDMA0_GFX_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_RLC0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_rlcx_ib_cntl = tmp;
 
 	m->sdmax_rlcx_doorbell_offset =
 		prop->doorbell_index << SDMA0_RLC0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

