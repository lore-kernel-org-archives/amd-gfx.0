Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB24D606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PFO56vSR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 389781129DC;
	Thu, 17 Dec 2026 06:34:55 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012060.outbound.protection.outlook.com [52.101.43.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EDA51129DC
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mpw66RGXZTniZ6efNIGEmtcp+URWd2KPzMkDa5s/7Hbs2qfTAHz7dTtMbE2un1CY8bXoVbXFgH9w0wNUA+Bp6Q9BwWbI3TLEVQvMFVQYQIvz9JiSIUG55rA++6VcQBrrbWvMoLp+M2YruOFAw16ZVaKW6Wbtw7XLOQWAmAu0E2nj1JCMbsnMPAthuapO1/FEy47wPQX5wfflXWv77rmkUgH6ihx1Syq7KMsCLnMMmeVnUiuHCOGjCsPf2rjlXZiIBSodSdgEwyuL/PApM2AeLlc0vr+0PlRTam1lQQn4sBevPz5QDiRo2cFPR49SKAlDJoKDFs/BG6Dol5r+26IGOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0m8b867Ukm9A24CR5fHttrH3h7LvrZXydqfnEwlz6Kg=;
 b=U0rkquBAevSFXYWVVSGJ10wRgV9PgRCoBskLPOVitKaxhsqrkHmWCk5D5/7FtSs5p9sfq2JRtKnBeFNOCni5Oer1pzZxrpWFbuVZzfHsXzCxj2KDL/ZOkne+huizsnUOcOY2DgvnuTwDAzNKlYvyGK3Hzpkx89uCWgUvoso0kFm9fvDATX3d12xg2nPjI7FfCl0+19seeT9S56wk6SW/ZhMyiBnrCsLka7n1tKc+g1SBKwRXDhsEFo14HTL1V1qf5rL+DYZMJlqkEDos5tg8xSi3rSEjcmoV8ppPLnqwY2QuI34mQG7H6pbiAFkBi07DoLWES8Cm/vyxhxpI6iEbow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0m8b867Ukm9A24CR5fHttrH3h7LvrZXydqfnEwlz6Kg=;
 b=PFO56vSR9CVZr/2qQ8D/cb1DP7/VeGVJoGyrCakuva8VYmPHgp4f534Gm46vtdE9kVGzVBl2BUIbI4wrep19mdd4vUGUw/Rljm4NKqv7mMGT93YuGYicRDtDBeh4D7bwcYzf4qzcQnRX2G/cSgm58xPqd8wBPDANxXmugF1xD1U=
Received: from CH2PR14CA0029.namprd14.prod.outlook.com (2603:10b6:610:60::39)
 by CH3PR12MB7643.namprd12.prod.outlook.com (2603:10b6:610:152::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 06:34:41 +0000
Received: from DS2PEPF00006E21.namprd05.prod.outlook.com
 (2603:10b6:610:60:cafe::54) by CH2PR14CA0029.outlook.office365.com
 (2603:10b6:610:60::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00006E21.mail.protection.outlook.com (10.167.23.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:40 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:37 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:35 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 14/14] drm/amdgpu/doc: document GFX user queue recovery
 after an engine reset
Date: Thu, 17 Dec 2026 14:33:04 +0800
Message-ID: <20261217063402.2388301-14-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E21:EE_|CH3PR12MB7643:EE_
X-MS-Office365-Filtering-Correlation-Id: f75fbee9-7394-4f24-7d22-08df5c07d422
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|261021123027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|11063799006|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: qSy7nf/RvjceM/CNAJlmqsBUIEz1G1cP53Vg1+MA0OW7YgbCGZ+Hf1mt9ivmSel44S+ifty7cRVFXIZsKIyARlrXXGp2NQBt4wqAQMt6mPQ4ZKlrupkdv86DZ8Rat0JiZ/rxApvrS8ogBlJQ/mgirSJuj7IjH1uk7ooEeih30OFbSm2qJTBlce6YsfvCVByg4ugg8hXjKrN+8fXxyKYc8PKq05TQCNuaZallgRUqhiK351074Q+e3mdKF5yRYZ5+oeqtnQjAe4wLnwbxlcb9+tib2QBpeEkNCGPWn+Pgd611s2S9n6hyR3d5+qhuh1AO4gLgEFKU1ApO9VDye1dLaU+ra3buA83xJ5mLHlQeVGoEtWnsE5KyhSMzIJX9vQ4+FbyfqXWbusqJ8JuYgQGDKwimWWWpniJYVx7H9OYpLVEv8vQMznAYwlD3PosBA+QBbyfLbtIdqt0KJPWIfPfsiskG1489+oc9fOyxWdNNYNNICjIAG+owI0NuiRTlCrAt6sEaqPT3aJsglkbjPNbfl4n7qs0+J0LYtPN7FInF4JhMtBF8Mr9nQc8ar4lTHx3w4znVonLVbl4COGCEJ7pd4PMTtO5wpZNBDLFBy6pouKiLNB6pQ/ad6zbn06cQ4Dae8gOZEqF8RsIxmWhgpvLSRk4sDLMVAbhmj7Mt/pfWdxWVcvVuO6acuCp9YzmZWtuUImc0kpUl1eqAHvbEutqefA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(261021123027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(11063799006)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yLuV31/M729BvetJ7aphBGY63HlD8A7cHIeX1X0E3q/3b27KQ9kpXIgao5PdSA8PcHt2KJgRH3CdpSVVpTLfUhdD91/YLt6ebe48sZyQNN9H4ur9mMEidS33qA7nZh0X9qJO+gzKIbhPN98iqg7tEVaXQwzXOsQWfYQ7bdtFcB8+latlzTl1SFROBJo+H31ec6OGGUOxXZk7mwpn+heIcZbN93HaXSELmokdYQR1avuVVEgniYpTOYxvc/iPwPkqi1zUGFuaL8frSpAJtpYFGsOjujG+IFnx3hdrmKoXpAFcZ1oGTFHPJrMlsa9cx6q/2i9QbfnmIh0XB/s4Z8MiM8Zzp38cInGCsei9nSZeLZWteb++5aIf/yWuV+JWyBt7i2DXqlPexqZ/OtOabalCzH9nTzNpIklr3MjB17AIjr/v8LdoDXvMMG6dEZ8iS83T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:40.3003 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f75fbee9-7394-4f24-7d22-08df5c07d422
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E21.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7643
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Explain when a GFX engine reset leaves a queue hung and requires
userspace to create a replacement.

v7: New patch.

Suggested-by: Timur Kristóf <timur.kristof@gmail.com>
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 Documentation/gpu/amdgpu/userq.rst | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/Documentation/gpu/amdgpu/userq.rst b/Documentation/gpu/amdgpu/userq.rst
index 88f54393b220..ed9813e4eb4f 100644
--- a/Documentation/gpu/amdgpu/userq.rst
+++ b/Documentation/gpu/amdgpu/userq.rst
@@ -145,10 +145,13 @@ the queues are preempted, if the queue is hung, the preemption will fail.
 Driver will then look up the queues that failed to preempt and reset them and
 record which queues are hung.
 
-On the UMD side, we will add a USERQ QUERY_STATUS IOCTL to query the queue
-status.  UMD will provide the queue id in the IOCTL and the kernel driver
-will check if it has already recorded the queue as hung (e.g., due to failed
-peemption) and report back the status.
+A GFX engine reset cancels any pending work on a user queue that is still
+connected to a pipe. The driver leaves the queue unmapped, marks it as hung
+and signals its outstanding fences. The same applies if the driver cannot
+remap a queue after the reset. The UMD must create a new queue to continue.
+
+The USERQ ioctl currently returns ``-EINVAL`` for
+``AMDGPU_USERQ_OP_QUERY_STATUS``.
 
 IOCTL Interfaces
 ================
-- 
2.50.1

