Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9875606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AwhTilks
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46E1110F468;
	Mon,  7 Dec 2026 16:09:25 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010065.outbound.protection.outlook.com [52.101.61.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46F4A10F455
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:09:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EuWTIWZ1z7/trzli81e3V/EkHxNS7sQYLHnTUZVuVGjuT2Zzr29WCzfwzWFXDOmE+hlH/qFThFC5H/5CCnFvNzmMvcZwvgVu96yOMaSWMa6fjH4/h5SZSCBZGOQdV8YOEuh1MQDUfZIn0hj64gxj9J4B7bDG27N/m2Gth9+3Ufuh343GR1zruNbLTKOtJ4W3wBXNUs1ZOg90Bg3poXioTDUuySq3NLpIc5qJcvhQe3BeyzYDIgiZbNEz1TLn9ORek281OBzWxeyu+12Nde0RhP/Pj1dglUq+WU0Znw0L8N4ROJQ5NC/rb29NPuS1H0TNpxuBRWoSmQ884+XiPVlP0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fb3EBHCrFqwVBMNPDC+3J7BbfpCRy0tUVsrnEBBdZLM=;
 b=yj+qJtwG7xUmH0fAA86d7zfQQ4L6TZfe1eDPWrCaLvv16SAI6s2aQa9vPmuof/tP+0DWJpzgNX6SiETjZeevFjTAPIGPwVXixRGe7RR8n1B0PHLOLh2C4eqTGvbibGj0diP7dja7FN+BT/aYrE4d161nmSyH8OrudL35oHqoTcbA/f3AaLSW1XrjW5pu9JY51Vm5OaHO8MuY1WX4QVRHLKPnJ4QqzJfNgqj238vmddy96kS01t7NkMLrn2L3nsleAWMHDm+G0PlTOaZ9UuXBiedy5V1WaP3xxQ7vcJ8or0aFjdcT6TqtWz8BbbKUXSV0OhitrN42Bdv327F62Y0tGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fb3EBHCrFqwVBMNPDC+3J7BbfpCRy0tUVsrnEBBdZLM=;
 b=AwhTilksc8MhOWqhcouTaFaDbMmLDvUQXUl1PVWxJQa8Aow2ijvwF1vfbTfOQtQOBTD78SlOfO+JNginngdXm8En1oY1nTRZyjjYI0eLgZ7xrjpJuTjPRQT90BXh3keCpI2C4sI0T4sLmvLNHoJslzxK7ESMq7ZCDM8Ub3vxs00=
Received: from DS7PR05CA0097.namprd05.prod.outlook.com (2603:10b6:8:56::26) by
 CH3PR12MB9195.namprd12.prod.outlook.com (2603:10b6:610:1a3::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 16:09:00 +0000
Received: from DM3PEPF000265C4.namprd03.prod.outlook.com
 (2603:10b6:8:56:cafe::83) by DS7PR05CA0097.outlook.office365.com
 (2603:10b6:8:56::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 16:09:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DM3PEPF000265C4.mail.protection.outlook.com (10.167.23.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 16:09:00 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:57 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:57 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 10:08:57 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH v2 0/4] drm/amdkfd: keep the CWSR TBA/TMA buffer in VRAM
 across suspend
Date: Mon, 7 Dec 2026 11:08:48 -0500
Message-ID: <20261207160852.4074298-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201141500.3346608-1-James.Zhu@amd.com>
References: <20261201141500.3346608-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C4:EE_|CH3PR12MB9195:EE_
X-MS-Office365-Filtering-Correlation-Id: 21dc35df-d01e-4b1e-5f84-08df547c67bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|10067099003|261021121427099003|261021123027099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: Pf8WZ6fRnM/6rtuS0uO8nWakfsC3f1bMsRRY9ltLbWaE1IJAFsoy8df4aZP16flaRbkHxEYMkWUbUIHAVzwaPqUtZCOYTUJGHe1Qum6yNPAlUm5lOssF0rPK0PzjwqaXWqUxV4GY95oXyx//agGYFHCvNCVsrxTMYIhHJG99n6U+M5K2nMedjQNSiy0dosfVv5OGDOIrApda2IT5otxorW+/SbKlijc+NvuQ77iSfztAQH+EV1zPowDIwgJHZiXmLD7au6QeZNFdtLBe/NTq6+Kdns64W8uzV1YYLrVpPKDoMmMAgijih+H8TUznWhesgyuafinjIEMqAw2Z5zQYJafmhCU1OB4KoSWhLZnerw912UrRA/Bxi8NlE8lI/zPqN/xOuVUS50gX1l7vXa2w8ehKPJrtSwDM+dFftDvLj3eXe+XD5OllJZ0KisBJEwUhuT6jPDIDNxFbIEgd3lySVEPZJb/HOInpaVLiNe9xN4YbULc5V/Vj8K9SWetuY1ugrfSmWskhBz4IhenXxuYyuAFFVG9lG/g5JEDocT3FgaSbnEX8ARP0yhV9hg1yhoyUZxkNh4tp7XpSWjUesU17S1XoAy873EIYIjN8wEcx+pFGu2UAVvgaXp60Ht/wm+fb+YEV76qWRRWofm8iGeOptQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(10067099003)(261021121427099003)(261021123027099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8b51HGRA+QBINdXrGjL1grV3DIQz0skj3cR55zlf4BPiLveXhz+7A56SX6Jyd2/9yclt2d2RmQMaXK6Y+ihrR9Kt3TCnLwQNT2Ceedrn+G7+E8RaIop5b6eEXz796jpDnqSqHM8xbSdN2YWI8vbyKDNjIg+xDGF7M45wjP9zj2569MsRGIYa/MKpEEwvkk4I609liM/ta6tn/cpmAexYI3cYt8oIfWuVbC16UuxQYZutCrAsw/oOG47PUApOoZCIabdOW/iOfrrmL792i3P5RIyLQvLrxNOPkR2GJVG9l9A0sez++M3i94PryM2YhnC4jtHbO7SJ6PwwYhbsXjSUXXhdXjr0QgQ+T6KkidYG4O9H/90ZAzQzmkQWVHdTdlCDudEABNigFQG4uziy6sOzKJuzkeYpfZGrDZv0xBmKtYlWTWfCTOP7XBYKBVs2jBa9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:09:00.2163 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21dc35df-d01e-4b1e-5f84-08df547c67bb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9195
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

v2, all from the sashiko-bot review of v1 [3]:
  - patch 1: also restore switch_power_state on PX; retitled
  - patch 2: flush HDP after the writes at allocation and from the set
    trap handler and debug trap ioctls as well
  - patch 3: new
  - patch 4: no change

[1] https://gitlab.freedesktop.org/drm/amd/-/work_items/6116
[2] https://lists.freedesktop.org/archives/amd-gfx/2026-November/158396.html
[3] https://lore.kernel.org/amd-gfx/20261201141500.3346608-1-James.Zhu@amd.com/

James Zhu (4):
  drm/amdgpu: restore state when runtime suspend fails
  drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system resume
  drm/amdkfd: allocate the CWSR buffer in CPU visible VRAM
  Revert "drm/amdkfd: move TBA/TMA back to system memory"

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c  |   7 +-
 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  11 ++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  16 +++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 130 ++++++++++++++++++++---
 4 files changed, 148 insertions(+), 16 deletions(-)

-- 
2.56.1

