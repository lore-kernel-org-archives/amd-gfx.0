Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AD4606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=orXFlZ5D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EE5E10F2EC;
	Thu, 31 Dec 2026 07:15:42 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011021.outbound.protection.outlook.com [52.101.62.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CD3810F2EC
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:15:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m3wwG0vrrRjQxfC73M2sc6DmwTMZcSj629bUufMv489N9XO9sRIVncl5aGBwBXI48g0C6UcliWUumPKQBx8ecFIVHplw1++Wth8M0t/fzyVKP7p1gA4tQawMXf9Wyn7UezYwVBlThDewjNVPyh1YMAnznnitRFpv2W2AD39W5iJpG7FmfLgKzROYjM8ChLhjJvO60w311LZLMIY6Fh5bk9q6tUBHKpjJbBIZI3MZqwpzfd0broH5Y//Q04BSeCfDWsLEQ7iI0/t3PCco/HzIaWhWBx3q6cImf/OAR4J1qcjqotyyQWEOIHhhiifWRCxnVILRpnl31rtilscdsJVdNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i0wmC91biWr+UBFFeh2XclumvFeP9+sdQqNOkggcqQ0=;
 b=FSG9vRsFYyQFVwaI8NYBEmbHn+cMBlrv+svlOl8kHD4ikjNfTF20vsNXHbHOfE04PpZhSYkMPb2hWNpjnGtvM443mK/Zn6/t6uzjcCWpGzKE++ctDp9cMrKf8aakVQ6pmzE4B6/LK8vvgRw7TqYyQ1DAWPNiNCHuhVieiDED73kXgN3YdzpvoLiSmrpP9k9AqT4uDtTvhDg0iu42Hm2ZQVOKaH/bjikyeJ0i2IFAb5WaMGjVsBaOTM3ixzau8hKOlVl2y/AYhwQrBHzCL8ab+qVmFd+vDI0nrXd2vaOnJaQuFuOW/OfZxPuPMxu9wXUJtHFeYa9p+fUUw6MxSt6PHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i0wmC91biWr+UBFFeh2XclumvFeP9+sdQqNOkggcqQ0=;
 b=orXFlZ5Dovj3+ymuMiC0K6lj8QjJsz/IwNYjuyRl6mVyZHeDkqNSe/36uF4Rkv2HpP1V7eUki6y7PaShmYEeJM20Y37fe+DkHA+oKIFvHpIEXnUWIV+CkKF01NrWktdp2jxV5oMDs2F9GJ4fzoEz+XiGy8WItpBqrPorHODknjE=
Received: from PH8P220CA0015.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::23)
 by CY8PR12MB9034.namprd12.prod.outlook.com (2603:10b6:930:76::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:55 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:510:345:cafe::2) by PH8P220CA0015.outlook.office365.com
 (2603:10b6:510:345::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:55 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:52 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, YiPeng Chai <YiPeng.Chai@amd.com>
Subject: [PATCH 40/46] drm/amdgpu: Add GPU RMA status check for A + A
Date: Thu, 31 Dec 2026 15:11:16 +0800
Message-ID: <20261231071122.3105806-40-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|CY8PR12MB9034:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b726344-e6a3-471b-d5a8-08df670dc56d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|261223233116899003|82310400026|1800799024|36860700016|11063799006|56012099006|261009223027099003|22082099003|18002099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 30KzeN8eNC346sIv+HYBJjOexyzWpIzS47zuOXs8A0tQXqx3IwVh2RsU/SaZwFlytY5NmPfxAtT4cKmSSoJwyzG6YYiGXByS+XR9DZWn4D7kwfG4u5ws9exgiu08tLZ8RJllYiDJTbCuifJTgc19R3WEcCD32wDIooS8TWfuqdtaUcImIgSs+17QTVTyfEFV+5NavSrLi431Z1Tc/DnZa9+iuhhdwKcvaaRNpgx7w9l67mMVkGtAFE/Jqqqgg0Ogwk7QaZDKCgFRq3e6U/KnaflaEPnoc5oTynqA0+EDc1iXfJ1unGFB1rfgi+K1SGMO6JbhRiTIu7mAN4lAeV+TzGMDYLPCo6eDtEMXuymsoRKpW0LCzKsxuAMiaIZZdhoBR8Rj4Li7/pqQ9hipDaex9ufdESC2ldr9T2SuagDniG9heWbOJDIA3QWclHMGWsFHLbGhwyjznSy51D/7fWJrHHN4hpDHLWm/axYBz7BeIAaAO29OLW7XTXIdmc1P5khq8zUE2UyYExAFU43IJuYFneuH4qzGxX6/8n/zDoSKf02JkZM8JwY9Ya87Jey+/aFPVko2/RpctjFqaLjGSWh0wnczLfi6wRiSTZR89tR9L8hmpOC0D2QncW8hVQJeedirHpN1o7Xm0VgROOq/CvFXl9EaFqbcj1Bw4CDl7SEZc34bdqrGyzFrupwh9sZWUpgX0uY39r2/6VnMQSyUwPpdYw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(261223233116899003)(82310400026)(1800799024)(36860700016)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eiuYyeq5KiidfNY2YBBmVyqnzWUz9GoRfbbd8iKz2nhkO6bD3fmA8+YDrZ2Dr+//Dd9VtLWZHXS2aZkLRqTpGmGIPgEICtn+zM13WuhQChs9dQDHD0yfB4wMIulr1EpCYfd97fICxyWCg+HhYdr7FOkAx0NeIg6/US5+45BYtiaHRBpAe8JZ+NW1XI2ZTBEp2HF3xGO87Ww9jOCJEzA4It4/EOmOIpzTT7aeNtreTYJxshWPzyWJwBns+e339GGLIOinar5EcYt+FRiu+9/Q35V+Wd52JWvOQNjK30kXegjI/yK2FqBwU5H5Yfx4G1c3XqKfZGZoFUvb+pcApLHBCqnE4Cfx3ClP1VTESu4+qPiHSQG7eK08Roc0WIgGpPa5z8vljR+4TperGriUrBS/SzbvLrEMBQhl9ZwG5RVGwWsni4d+VGM1uBzhVpL96v60
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:55.3152 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b726344-e6a3-471b-d5a8-08df670dc56d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB9034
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPU RMA status is only checked in the full reset path of
amdgpu_device_reinit_after_reset(). A + A ASICs do not support full
reset, so the RMA check is never reached.

Add the RMA check to the reset handler path as well, so that the reset
of an RMA device fails there too.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7764..8c53a2adb9b3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5399,6 +5399,24 @@ int amdgpu_device_reinit_after_reset(struct amdgpu_reset_context *reset_context)
 	return r;
 }
 
+static int amdgpu_device_reset_check_rma(struct list_head *device_list_handle,
+					 int r)
+{
+	struct amdgpu_device *tmp_adev;
+
+	if (r)
+		return r;
+
+	list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
+		if (!amdgpu_ras_is_rma(tmp_adev))
+			continue;
+
+		tmp_adev->asic_reset_res = -EINVAL;
+	}
+
+	return 0;
+}
+
 int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 			 struct amdgpu_reset_context *reset_context)
 {
@@ -5416,7 +5434,7 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 	if (r == -EOPNOTSUPP)
 		r = 0;
 	else
-		return r;
+		return amdgpu_device_reset_check_rma(device_list_handle, r);
 
 	/* Reset handler not implemented, use the default method */
 	need_full_reset =
-- 
2.43.0

