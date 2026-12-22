Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF2B606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KTLEFsIn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 124DF10E24A;
	Tue, 22 Dec 2026 09:07:12 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010032.outbound.protection.outlook.com [52.101.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D899310E24A
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:07:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kjhXlvbRF1BA/X8LZt/xFoJuHZKU7kx4KTkG0y/9DxPth7DhrQQcK4x57IrVpl3PyXPlFUx5hlQY/BZTBnhMqqv6J0D0t0RJTWlns6fVcoeezfRHSWCpNi1geFD1YQGSPuzcutoE2bNPhTGVexAcoP+O/sx7CUPWb8RtDsmVsQBps2JW1FeiEF5QMEENX9GiseNmeLQLlyFZ41Rbkp9fVzD16o4hzwz+x00vLnNsOpqJHwfs0xZ+SUOfF0mB7mCcU+r+i7o9FoupX7tYgkxhsPBboH3TsVR1JawtpPiNvs4v0xIU00HOkM9yPBz7uPgDx2QfHWr5xTvYz1AuRSddaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=acvu9IJBxxUPzgIaEDqkTGkQ6nD/ppWHuXD//pFItGc=;
 b=pYfJjHaON9r86BC5M7B0VUTspYY8NbR74U4o79ILbeqmtygrZ6YvpKY0cF7pqONyipc6CJC4du2NTXjg6ZIDGrd/0GQlSBZTLPu2Fd6iyqRoLN54UWaJ7xudZrC3HHsGQz3AYHyT1JQH/UREOOtaTKsn7P5lDdiwu8uUST2TcLY118a9ApzxaYLNGCFiNVB/2lGtZGQRGBSY4MtoiiQ2byvcLXTFMc/+/StMfrsgH/27nbJal3YoGeVAM75hRbU4C1wC0cAxm8KCLmQ/5nynEZsYyJCDh982IGfZcmRr/xzGsRYTkuHLdN5tU8we/1cTaUzjD5knGECPnCc6O936eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=acvu9IJBxxUPzgIaEDqkTGkQ6nD/ppWHuXD//pFItGc=;
 b=KTLEFsInKx6cIZRK5CGFOHWaeA+gucOtl14sxaOyrbCbI8RO5cU7b/58K7cFL6PrP7NjaeuGtKaDXITKSTCuH4eNh5/nnb2gwklBqdd/XfkhT8RMU3afQa4uKK0jfNCVbYlrZmsuxSe/JuEE2B0fz4xb2ei+bH0eY5RcyvBJHeI=
Received: from CH01EPF000C6C1B.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::bba) by CHBPR12MB515368.namprd12.prod.outlook.com
 (2603:10b6:610:33d::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 09:06:59 +0000
Received: from CH2PEPF000166C0.namprd04.prod.outlook.com
 (2603:10b6:61f:fc00::d2a) by CH01EPF000C6C1B.outlook.office365.com
 (2603:10b6:61f:fc00::bba) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 09:06:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH2PEPF000166C0.mail.protection.outlook.com (10.167.252.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 09:06:59 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:06:56 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 01:06:56 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:06:54 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <Lijo.Lazar@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 11/11] drm/amdgpu/gfx11: enable the gfx engine soft reset
Date: Tue, 22 Dec 2026 17:05:39 +0800
Message-ID: <20261222090629.653594-11-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222090629.653594-1-Jesse.Zhang@amd.com>
References: <20261222090629.653594-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C0:EE_|CHBPR12MB515368:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a30f5f1-06cd-47b8-9155-08df600aef4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|56012099006|11063799006|22082099003|18002099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: FXxGKRiu8DSk6waznr1/9+puT4l31l+t0/1U+rljwYgklgkr8xNAGMujGOyQ01Q+gcrkHqdZrjrSf2lJIBBOJ8OnrU2hHthiy0pebUK6g/8HlEjkjan5BAmIhm/CPnx8R2VVq9A/I9cWM18daC/I8tnjR3+BdDZQzuK0mNL38oMClsFmBLKHG+834AUjSah8BZDyim4p6eyQByxxxVrGpIUksFw7kijj08bRion8Xh2mUUiAL4duPLhCNpeFI5sViTBEVKxAK+TOQNlwNCaiyS71+QqzZ4T95iOsd1esii5lHoYvakb3GU4VP2EX0m7av3qlMs3gj6ItMrqjc4KyLBwZSj4P4ZKAZuuIc2P1s0gvWb/FLnMa/u4fa+kTErkR7Cu1QfIiKuvSx4XHktbbsww4n5PF1J/bPNXHrnLi8BR5CsV1bejqveLT99AQl5m1mudPL5iiEsDMrhKdjB+Dl+HosV58n6JdEgd/IaromcBEkZnaEfML4DptyTFhOgbB8Fr5WI7AWOq38w5/v2TcENuJWyYwzcVl25on2i3VXCam0RQFLn8HCk/9hi/cjpgE3UJhYoYeTUE2+Svetw3RQ9imwYlinu9V791QjzA1raPnEY8p6lSR6d/BdwH1SU1EOd935XBHB5keEbMoPCgbuHnJo2p9ym9Pl8nf+0xTA1ifkpx+EmfxmKOse6TYQkijURbch7iFMcpCeII+upTlTA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(56012099006)(11063799006)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0S1HY/4EhzP0MolyK9CENa1H9fQ/6iJchvZEkROjPYJXR+g1rFCLQmnM6b27qewhVmaiflCxr3hnBPyWPLtM1vLOa3Ghy2WsRHf09XFCEOu9F3kMqjQBC/ejOzB+Ew4b81D0oxblSIoL5CxDKUwnisHIQPz8GW9VLTs5yaOGCDY2xEpvFIG1G3+fHg7Ocs40sgN6ItXAkiyCg6pTF4fZUcXXwt18TIzIUsUwrdQOpT+YMUjpDIgSVJC5eVBCUbnYUJWO6+skMH94Gfx1OsqLT97An8IPRiJjWpFduSaFyvsqNCXVQMybpO1fcI4Sm9YSGibfGt9eaapq0+iPATL59nVZOzzGuxAg2sp/J2j/kjvkTssPkRzMZ253MgJ1+BXlOjh5dfz1mX0AIo9coqpxd08ZPKTvEMccFVX5GY7a3L8J3hiJDMho8YHkkCaw1cmU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:06:59.0008 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a30f5f1-06cd-47b8-9155-08df600aef4b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB515368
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow a failed kernel GFX ring reset to fall back to an engine reset
on non-VF devices with MES. Compute work continued across the reset on
Strix Halo and Krackan. On Navi31, compute stalled. On Phoenix, PFP
did not go idle.

v4: Allow F32 firmware and drop the async GFX ring check (Timur).
v6: Limit support to GC 11.5.1 and 11.5.3 with kernel GFX queues.
    In user-queue-only mode, MES needs HQD 0 after clear-state setup.

Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 6f1ac5a1e9b8..b54a043c285f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -1963,6 +1963,13 @@ static int gfx_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 		break;
 	}
 
+	/* Only on the GC versions it was verified on */
+	if ((amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(11, 5, 1) ||
+	     amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(11, 5, 3)) &&
+	    !amdgpu_sriov_vf(adev) && adev->enable_mes && !adev->gfx.disable_kq &&
+	    !adev->debug_disable_ip_block_soft_reset)
+		adev->gfx.gfx_supported_reset |= AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET;
+
 	if (!adev->enable_mes_kiq) {
 		r = amdgpu_gfx_kiq_init(adev, GFX11_MEC_HPD_SIZE, 0);
 		if (r) {
-- 
2.50.1

