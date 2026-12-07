Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE721606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 18:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P3Mw4Klj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C8A210F594;
	Mon,  7 Dec 2026 18:13:42 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010000.outbound.protection.outlook.com [52.101.56.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EAB510F58B
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 18:13:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rIXdBGKBrdbbbfN772nZBsOes5Sv4kSEVHhEw7fzvy30445IdNrR1g3uRLeZImPKGM+si3Zv59jvBstrBoNcmYaGyP+tudwnFZs1OTG1Xmib005IWelH+gFsGjd4dbWAOKa9nZrLa7G3UtH5Ttfazml9ZReDJhmSwZD197WgBOt8lW6ue1Nv+411zk5l5bLeq4MKGRlUtZj2MW0wZ/xDYYpYXvvWho3f0yP/3qGZOjFYP3/SQ7lIroU2y+oQVvygSrRsn+0xRs9S+WzYAxGEPftqCCxRH5zlYUvaZpJjf4XPfvk8Q2VJJ7RysI0WBT2zi9s7qAu7fy4z3y02gcacTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D1DK/3CLWJP38QJKJC8BybsfMPFBbnTy9/OKpd4NTZM=;
 b=NgrRyiDaY5kv1apd3ygiP5dCPpxYft6rFNwLsvX55uyEjw1LLRwIglzhAlS870oEnlwxsbGHB33nNORE/2TkbDaXBTEYcxrS0iIVc0vgeUJA4DihEibNYgXx4QGI/nod8mX+boisjhVfVHFjvLeoKi9VJ8BOkBvEqmcypJhuontRXu9Bbu4TxCU4ums6r5hufCNAEmKJd5ZQfHr/79PkRqbaWkl7FLA37dsHfxaU6kOQLVMgfPTk7LeJwUgu8QN2tOSvbZglXvf1zitn8WXHj9h20xnAxNKsCsi3uZvvidcM8jHOK+l+kQcrgCjSw9RU+QKTHE5mUaSr46X0iFIpmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D1DK/3CLWJP38QJKJC8BybsfMPFBbnTy9/OKpd4NTZM=;
 b=P3Mw4KljY2h0L4JtnwUdTAcgydIZAuiV4/KyQtQGEEEsYsTbnapZRyaySNmhl1wnPLb17PQO1DM+vZQbG+ZJnR6mA0P4E85cRmhpqQp2Enp46sJd4RuinWN1DquHJ5eBnjfplEudNmd3cnvpjiTpjELaMz/ma4ka9sdWVzEXL2I=
Received: from CY5PR15CA0188.namprd15.prod.outlook.com (2603:10b6:930:82::9)
 by BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:13:29 +0000
Received: from CY5PEPF00000E77.namprd02.prod.outlook.com
 (2603:10b6:930:82:cafe::20) by CY5PR15CA0188.outlook.office365.com
 (2603:10b6:930:82::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:13:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E77.mail.protection.outlook.com (10.167.247.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:13:26 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:25 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:25 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:13:24 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v3 0/4] drm/amdkfd: keep the CWSR TBA/TMA buffer in VRAM
 across suspend
Date: Mon, 7 Dec 2026 13:13:15 -0500
Message-ID: <20261207181319.4089368-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207160852.4074298-1-James.Zhu@amd.com>
References: <20261207160852.4074298-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E77:EE_|BL1PR12MB5705:EE_
X-MS-Office365-Filtering-Correlation-Id: b481b68a-8cf9-443c-5001-08df548dca2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261009223027099003|13003099007|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Ooa/ERd7VJprlTyqgxLnZJJaByuqODXghptB+gRPgmLv7t8RlX3rAfGXmLLm9qTFcpPD9chU9dQCsI1P9BjXjNub51SX/AECKp4ocnGkT70YpGyJL6wu8V/7gx0V5sgHXLgFG61/29SwfMsyecpVWdVk6J27N48NBhW5b8oNk/NG4JJZjx4MIffP945zQdkcNoOGAQa9xWI3HbcYd64Xe0WfJ028at9nek3ckAmWxJQYiHxQTEFK6tRCGXuN4BUmt0IvyluDlGDHzSBAD7chKgf+3EyidLSDbqbBHbaGF+abXRsj0Oae5f3L7dFv1wYL174TJMmax0kNC+I/dEzjLQnvPMeXtTq7mXQx7S83NiAjEGJyeQ/tl1vYE9zjYy0mfPgrLFovCsm5VCsLQckfFLPrAyrA2odkbtX2p8tzT0oZTyImGTejoyaIT7yo8NpuAWWRnyPKo1MjTQp0Nv52sE+Q8GOSidPN1NDqPLzCQZaFibrYd9LAS7Mhq8MxFbRb6V/yaf76ATkmoUMrrtXSuZgBIqI1TqxDMi1Oz3dvbdHprj7pW/6+ZY2uikBVg8ZnWmoxfOF0YBjdbTJDfNkc9lRD/BMvnLW2NqYNeGy64plRt2/zN2160SmWVmI9jcf8flAWErsAhr7OOkkSnJC2gA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(13003099007)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MxrPAiD8FCMJlGV6snMAM0FW6h/KqWyn9VtC6QrR4W0k4x6oZzpqB4XxKivsMO118BLUyT56Cic4EDWNDv1Vw19m08k7j3w0JhvMGf9mQtFOMC1qqiQpTIZ+em8xpayiLyP/8tbm3wmbAsmL9wCrk/XgkY6GfUTNiiEClcgTMhmDAYHFQf9BBYXvFjEf86EJxvn0zqma6qHXY7spKnTofUkRErqnx2IINqyOqviW/4LV5GZICP5aB9uZAEH/ik5g9FAJQygTW1FXgpI2CShkUi03QR93PssNmmdV0KCNWaatrnwn446M9RDP+ThmMTzhVtjLkSURNdzIpfxfMBui7YTEVjzVDQNKANz88cKypw/v3xOF9iijm6arHLcD4F5QIzq0O/1SMxXfLmGnrixmRC32ihvSrX+h4HBhwHNGDVLDJJdTO6HueHCpUqvIGxPC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:13:26.7953 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b481b68a-8cf9-443c-5001-08df548dca2b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E77.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5705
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
moved the CWSR TBA/TMA buffer to VRAM for performance. The buffer is
pinned, so it is not evicted on suspend, and its contents are lost when
the GPU loses power. After resume the first context switch runs a
garbage trap handler and the GPU hangs [1]. e5e12a10e817 ("drm/amdkfd:
move TBA/TMA back to system memory") worked around that by moving the
buffer back to system memory on most parts.

This series fixes the loss and then reverts the workaround:

  1. Restore the state that a failed runtime suspend leaves behind.
     Patch 2 relies on in_runpm to tell a system resume from a runtime
     resume.
  2. Rebuild the buffer on system resume, before the queue manager is
     started. Only the kernel writes the buffer, so it is rebuilt from
     the trap handler and three saved TMA values instead of being saved
     and restored, which needs no backup memory.
  3. Allocate the buffer in CPU visible VRAM, so that pinning it for the
     kernel mapping does not move it.
  4. Revert the workaround.

Patch 2 takes the same approach as Heng Zhou's fix for hibernation [2]
and extends it to every system resume, with a lock against the ioctls
that write the buffer and a runtime PM reference. [2] would not be
needed on top of this series.

Only the CWSR TBA/TMA buffer is covered. A general save and restore of
pinned VRAM BOs, as Felix suggested in [2], is out of scope here and
could leave this buffer out.

v3, from the sashiko-bot review of v2 [4]:
  - patch 2: skip the HDP flush while a GPU reset is running; walk the
    process table with hash_for_each() under kfd_processes_mutex
  - patches 1, 3 and 4: no change

v2, all from the sashiko-bot review of v1 [3]:
  - patch 1: also restore switch_power_state on PX; retitled
  - patch 2: flush HDP after the writes at allocation and from the set
    trap handler and debug trap ioctls as well
  - patch 3: new
  - patch 4: no change

[1] https://gitlab.freedesktop.org/drm/amd/-/work_items/6116
[2] https://lists.freedesktop.org/archives/amd-gfx/2026-November/158396.html
[3] https://lore.kernel.org/amd-gfx/20261201141500.3346608-1-James.Zhu@amd.com/
[4] https://lore.kernel.org/amd-gfx/20261207160852.4074298-1-James.Zhu@amd.com/

James Zhu (4):
  drm/amdgpu: restore state when runtime suspend fails
  drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system resume
  drm/amdkfd: allocate the CWSR buffer in CPU visible VRAM
  Revert "drm/amdkfd: move TBA/TMA back to system memory"

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c  |   7 +-
 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  11 ++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  16 +++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 141 ++++++++++++++++++++---
 4 files changed, 159 insertions(+), 16 deletions(-)

-- 
2.56.1

