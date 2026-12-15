Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DFC606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4RXt6RPj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E08C010E901;
	Tue, 15 Dec 2026 15:28:43 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012068.outbound.protection.outlook.com [52.101.53.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBB9B10E901
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:28:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u6j4djn/LFLr2CXegj+dVHPuBFLdMlCX1Zp1Uc13p/2FVV9zOtVpCQpe+HIs3q6vUlQn5RNo5PClDj6EdRIYeg9JlJook3IEPS/sziPdicFggUibSiocxbOPyRKCe1Hla5wi/0gKPqzVkdJUBBxFwvtD80HAE2edKEoh1Zeb0OqnNpTeXoRfQDnBAgPdMCbQzTAQ51ygr/uUJaWpa17liZ5Q4gmd9cPlrvckGIqHL8cmGY282kcgdlNOzMXmdaOtw1ECTPFrbPcqNA/3VJSEUcZG72Yu+k+vCy0CplO4bhvAXnC/lGvca3NWBqNGUd3HlP8bIP0KCbZ5U0nd4/JhcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BEhXRLNIXpLbfnJj9SjH0iZnx3+lFS1B6MnJMPMj8k8=;
 b=kgYmAT8pt/GdWOTmqVlU3ReLwZ3CHGfKRMgCeA9gkH3Ybaw1Hs+qcGCWk9qWnSkEoQbENRKT/CgZYuHiDjyYsZaHNMucFN32l/ptof00V2hQa501lljZQCvdAykFBGR9diPAcKMxbDRoUuZwWvOtQaar1VwmJH7serhk634ZYJQ6Wy8H4rNkQmvnPO4yF29zDgylI5ig08skHlovz7cnYAgagstb5xnzBObohc4E2iKS/cwm7SugcmulOGm1tnL4xyOejmInSgZBHVAwydTxFakQLjuCUL5PRspNSaTA/B3N22/8fB0J/zSMNONhUPBRH5KGr9Hp689+VWs9MNGuwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BEhXRLNIXpLbfnJj9SjH0iZnx3+lFS1B6MnJMPMj8k8=;
 b=4RXt6RPjXm0zHK8/jE2N2fjLTS7SXPXmh/6Nto92rMiR50bZ1Y4H1ObDKmLx+Qc9ftcQaZEXKRILOjHl6liozEHL+JWm8d7q6Aw74/n++EFy+fhsEwWAs9ssfZVNn+ZLVMuLjvuCxM6VNR/f06chcm2GQ8kE3OGsLgHt0BhkKuM=
Received: from CH0PR03CA0359.namprd03.prod.outlook.com (2603:10b6:610:11a::19)
 by PH7PR12MB5829.namprd12.prod.outlook.com (2603:10b6:510:1d4::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 15:28:17 +0000
Received: from BN2PEPF0000A88E.namprd04.prod.outlook.com
 (2603:10b6:610:11a:cafe::46) by CH0PR03CA0359.outlook.office365.com
 (2603:10b6:610:11a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 15:28:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A88E.mail.protection.outlook.com (10.167.248.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:28:17 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 09:28:16 -0600
From: Abishek Naathan <anaathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <mario.limonciello@amd.com>,
 <Maharshii.Patel@amd.com>, <christian.koenig@amd.com>, Abishek Naathan
 <anaathan@amd.com>
Subject: [RFC PATCH 0/3] drm/amdgpu: use BACO for dGPUs in s2idle
Date: Tue, 15 Dec 2026 10:27:46 -0500
Message-ID: <20261215152749.1342-1-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A88E:EE_|PH7PR12MB5829:EE_
X-MS-Office365-Filtering-Correlation-Id: 640e3f54-f98c-4c90-ed2b-08df5ac00ac4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|82310400026|376014|36860700016|18002099003|22082099003|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 2TsddnBiFgzoqRPpo7dG35/x7gwltBCSBoP3bC7d6c0nKbd7ZCrmczq1cZjsT9g05CrEiI2GWoziWYuuxs8pXTLdj9bmv4uSbEEgh4OlCoMx0DmB6NJfPNOjQwUBOnjj68QgmhGtxbRstEOa7lLSdc1apGLX+J/r/Cq3IkOw8f8ZlRyML5q1JOR1rA7J0WSdzzFlK0Xha//8Lf0QgyR8Aoruq5Hc3ha1DE+WjUDrgiw4UrI9FlV9FNga4MESxKnQUbKzbDYULh4nSWfoQj1EmF5wOMqLtN+/Tx8kwUXEYKIHUlDz+l9DsBVPG6l3jvVx1TliJdfOzYgrXHZnOg0YcsFA8b4ZUC329pt8vca7oxloEOtqYWYDIGl0Al2mMeascW6DIPIBYbDotaPqlo36pVU4gLwUjYMIj3hlLGsIO8XHIMsphsMaAoxGO86pcGLVhg6M2UZpJJ1DM4CM/3jJsn0m9hPGLuRcmSMB8MdmzD8vGyHz1ukAJ9BJBqdwR+CBSvZP5cXlT0bt0ledvfky845YF2a0zArgZCNt9o5Nki3We0/sTDBmL/S+tRhuH9ECQdg6Q7RT1Dpp56qdQ7xuuxBYHE8wxpE/zJjYbdInfHBI9jOk2J0JCcfLwDUr1DMbl+ep80ixVRGP2zsrQsVa3UGdim86CcG2D39qopthb3hvu/aQ/oMIeisDaLLU0Vv8jdR1g9HtCR0kdJDsz3uuEg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(82310400026)(376014)(36860700016)(18002099003)(22082099003)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jMb7ejTuhGqmlPO/e8ge8DhxFoJoM0F3J54ZuEOz4OFHnXcCiKa0jqBSMU2+LjsXjR6U6d1DwYjvF73VJwy/BGHdpI2wRBTPDbUdnEcZC0bfJpIkgR1Sk0tsXuhTZyuOZ374liFcnWaHYPt0lyzLUVsgGdNo1vVOyil8L2p9uJjWpw7z3wtJP49xhIiWPIHD+Vp08ICOrXw0pbKX6jBTYj6Lp1jhVXOwWBacRnv1vq+ngcXzeo8fOk6tKneYcVuluquChC9BCb7Ll+XF40ja0xaaKl3bs8mxk0g/05QlzlSlSpPK2QhwsSju682dPC2S8v5nletJi2PsbtBAlMmDcqAgY1EQYvFpfcU6Arrqt+yCoim3hgGcDa/JK3BLS9k5/+1IuoPqn6inWHvhf7TGDsj5FdRLf537S6Ucqp7EPQczlXH9L/G1Ce7Jyp6NaBHJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:28:17.0347 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 640e3f54-f98c-4c90-ed2b-08df5ac00ac4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A88E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5829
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following up on Alex's suggestion in this thread to use the runtime
power management path for dGPUs in s2idle. On desktop systems that keep
the GPU powered in s2idle, the GPU takes the S3 path and is left
powered on with the SMU turned off for the whole sleep. On an RX 9070
the junction temperature rises roughly 13C over 60s and the fan
ramps until the system wakes. On wake, the driver logs "S3 suspend
aborted, resetting...". Reported in
https://github.com/ROCm/TheRock/issues/9344 (and related #9296).

The dgpu_s0i3 branch doesn't take effect on these GPUs. in_s3 is set
for every dGPU on every system suspend, even when the system is really
doing s2idle. amdgpu_dpm_is_baco_supported() returns 0 while in_s3
because of the "no BACO in S3" rule, so amdgpu_bxcx_supported() is
false. Since the suspend is labelled S3, the dgpu_s0i3 part of the code
gets skipped.

This set of patches instead puts BACO/BAMACO capable dGPUs into BACO in
s2idle, after the suspend state guard and before in_s3 is decided.

1/3: allow the data fabric to sleep (DF cstates) again after a runtime
     PM resume. The driver disallows it while suspending. After S3 the
     SMU is reloaded on wake, which clears that, but in BACO the SMU
     stays alive and the disallow sticks. This is also an existing
     runtime PM bug.
2/3: enter BACO on s2idle suspend and resume through the runtime PM
     path
3/3: exit BACO in resume_noirq, so the chip is out of BACO before the
     GPU's HDMI audio (HDA) function restores its state. Otherwise the
     restore happens while the chip is still in BACO, the state is
     lost, and the HDA driver logs "CORB reset timeout".

Tested on amd-staging-drm-next 64181d5f8, RX 9070, Ryzen 9 5900X.

s2idle via rtcwake -m freeze, 60s per cycle, with a display attached
and headless:
- with the patches: stays around 40 C, fan 0 RPM while asleep, no
  suspend-abort reset (tested 4/4 cycles with display, 5/5 headless)
- without: 38 -> 51C, fan 0 -> 418 RPM, "S3 suspend aborted,
  resetting..."
- HDMI audio plays on all outputs after resume, no CORB errors
- idle power 9.2 W before and 9.3 W after resume
- display and ROCm compute work after resume

Runtime PM (display off, GPU woken via power/control):
- without 1/3: 8 W -> 14 W after one BACO cycle
- with 1/3: stays at 8 W after every BACO cycle

S3 via rtcwake -m mem: tested with the new changes, that path is
unaffected (3/3 cycles, amdgpu suspend/resume log identical with and
without the patches).

Not yet tested: R9700, BOCO/PX. last_hw_sleep is not available on this
desktop (no amd_pmc), so I can't answer Mario's question right now.

Open question:
- is reusing in_runpm for this acceptable, or would you prefer a
  dedicated flag checked in the psp/smu paths?

Triaging, debugging and the code were AI-assisted (Claude Opus 5.5).
I've reviewed and tested all changes.


Abishek Naathan (3):
  drm/amdgpu: re-allow DF cstates after runtime PM resume
  drm/amdgpu: use BACO for dGPUs in s2idle
  drm/amdgpu: exit s2idle BACO in resume_noirq

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  7 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c    | 54 ++++++++++++++++++++++
 3 files changed, 62 insertions(+)

-- 
2.43.0

