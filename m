Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2345E606A33B
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MUSkApCb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B56B911259C;
	Wed,  9 Dec 2026 19:09:19 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013019.outbound.protection.outlook.com
 [40.107.201.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11D7A112594
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AuTRNlaQ88DTuvaNrTfTIp5bRi0N2C99HneQlmqWJ03zQXGLvLiIsg4Lx2u5BDC91dxpcsqPOVAojjTJEEvxOAM6yk3va0XjUpY/PiK8flox5PiAmamTiRWX8sv6r39GmPFpzZ7cCpYgMnhVbm9wA7BDYTDJ/tILYC0nqvuDeRdou8e2F5iI515xrNf42keM9MR2yIjHelfxpYNb/DOZiXBEq6VgUUv0+Pv+5SKd+EPPQKoqkgCRqGg9y6fm9PASMiqGIcsxgEQujziIygbURgpNyE3QrRFYWZzWaFacJLutTfWIfu4vvM/YYoIrqdDeeOSn6tOO+82/JpWRKbhzhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ddmd1mAFwxFDFXsGsbMV8JPGkJMSTZpUTdQqR8T8CHQ=;
 b=YVV3unFCMwUepHn8y87w3mXNSKpkqWh9eEe587GiR36sS1QAtaPjYHlt5KKfHHUmYU7cxHVyYewtr50jBCBnA5SZ/m262LE/fjudw6iEHEcFoI4FoFx167cr1eZQGW09an4SAE69e1a4vzqBXXSVWYd201o0vUvkCqQobpZ2CdUxH50B6CyIWcXdQBa6ejnT6L7YP/McL6jU/pWvZ6nzcpz8VByDeWTSSov72aHH1l+SWK1M8dqNuX2fQILJIOmD3AiRJzFHBg/AfAUS0/t1aoHHKHJUF3I3pAwJCN22007lSHQBiYf5s8iMOOcEWXogPG1R1j/rQsX1t/bNrcFTbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ddmd1mAFwxFDFXsGsbMV8JPGkJMSTZpUTdQqR8T8CHQ=;
 b=MUSkApCbDrKc+vW/chWOe8TlZ2b8BKNQkdATJNRlBHyVpgbn5bf7+Op/E5G/emiXZY6v3GC4vvYpu3HJCzioygw8dIMOb1aIWvAXskJZlBmHEjRZpU4/unYBz5QLnEGiY9iYYQjmvUBH72IeaHZ2euvYlb/WDTXOSX+Fnac5ncc=
Received: from PH7P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:326::13)
 by CHBPR12MB731189.namprd12.prod.outlook.com (2603:10b6:610:33d::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:11 +0000
Received: from SJ1PEPF000026C8.namprd04.prod.outlook.com
 (2603:10b6:510:326:cafe::23) by PH7P220CA0007.outlook.office365.com
 (2603:10b6:510:326::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C8.mail.protection.outlook.com (10.167.244.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:10 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:06 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:01 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 15/52] drm/amd/display: Do not report a failed DSC enable DPCD
 write as success
Date: Wed, 9 Dec 2026 14:04:03 -0500
Message-ID: <20261209190716.1867917-16-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C8:EE_|CHBPR12MB731189:EE_
X-MS-Office365-Filtering-Correlation-Id: 138fbc0e-c527-43c0-9b19-08df5627e7c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|261102130727099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZmwssDJJ2K5fVrYelGhdyfB8V19I525qi8zeEPPYFN+QB1ZhT8SFeuagWPNGrJ7i2jrBveXnIGAgitWPLNmyA8nQoWKE6V3cwjEtVf7zAQkXAXcBOZ3ekJc3060Mk2W8Z2h2aMYWN3MTbxUuEs7yOH67E19H/0UUDU8IR1Fck25vTQJAK/6pRd4gL0mK8bz1yt0hKtsJl/SPzj0odS621CHNa6EWHcMgth1hyjAlPzhznUy+ByDCIOBj3i6cnMsJ9S/ZlCwyFzszFwgOLbveX1FP+btePZVxQdLbMEwFmz5LMkfOYEPy983Kb+Qcb5NDM2PjCAATRFHMdg/5KsRIngDUMaFl1IQDk2BAMe6I6NSjuoMvpj1ddf92NcF6tWJDXb+SUYLfl8hKqM1L0bU8RMUmxPdkwSQCZvQWjTIF7qn+xupXPOzRYM1zsVi3iLNMwpcv5XS/gbh9tO4/AC8bXkECUDmYLmMc0l5RnaAsXi3ER3tN3OZx/voKovxWXypW5+2P4Mguq3EvPZHdr6iAmp1J6gBRSG2HqinFzzSS8K6yU/1qLQx1ED9efH7GCrBxhp2EL+Yu1ZfsJkif46xm9BM45jpJC4m+gTOxCR8/wPsfjMNhxE/oBg2rsvoEn1JeJUH02aiTVpBkeNJU2BWLE8vXFG8J8VvrGpZWB0gOxpX/7eiY1TR11S4RKv/H9a0uO8H8JhZVEgdX6dZ0xpfGJA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(261102130727099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jYQt2fsRnEORVYpKcYd0FdG0ZNA4SYQUBSQPQUI9dyTMRBvrCKzvpoL6VH23+FVsnQh2sObGcbNWoAXdBuWKE7N17PurJeWbRVg3wnikqpY6DW4PdrYr6+xRJVx9YtlEIHoavqWb9gNaYr5g0TQ2snGw6VfJ0THpnXh6LQ0X4dyqJirh1pxsMbiUo/w0qgfFSKdwpwHHq45kY+nOa9Sm0Wm+MUoiQ1YRsaJLlxksHuncOx1z22JUhfGClbHTPLPv0UnViucpHG35r6mUfaJoEhkufhzIQO7tFXmNeYFt0p+uaT3FFHvS5PWNxqhhoJ3Hd8QSx6ZiBKzGbYTMvkQ2//A/UigyFZm1A/LmAaegha6AA7ClUmxQ8FHwcVGkB4EeTZgj43To3OpJq//osmsbL3Nx/qZfFoX9xM5oVakAz09JboBRUASayJGIIopMOGAW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:10.1004 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 138fbc0e-c527-43c0-9b19-08df5627e7c3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB731189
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
write_dsc_enable_synaptics_non_virtual_dpcd_mst() and
dm_helpers_dp_write_dsc_enable() keep the ssize_t result of
drm_dp_dpcd_write() in a uint8_t, so -EIO becomes 251. A failed
DP_DSC_ENABLE write is then returned as true, and dp_set_dsc_on_rx()
is told DSC was enabled or disabled on the receiver.

[how]
Keep the result in an ssize_t and return ret > 0, since every write
here is one byte. The Synaptics helper now returns bool, and the debug
messages print the result with %zd.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c  | 18 +++++++++---------
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.h  |  6 +++---
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 6feea1af74b8..3671d52023e5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -943,12 +943,12 @@ EXPORT_IF_KUNIT(apply_synaptics_fifo_reset_wa);
 /* MST Dock */
 static const uint8_t SYNAPTICS_DEVICE_ID[] = "SYNA";
 
-STATIC_IFN_KUNIT uint8_t write_dsc_enable_synaptics_non_virtual_dpcd_mst(
+STATIC_IFN_KUNIT bool write_dsc_enable_synaptics_non_virtual_dpcd_mst(
 		struct drm_dp_aux *aux,
 		const struct dc_stream_state *stream,
 		bool enable)
 {
-	uint8_t ret = 0;
+	ssize_t ret = 0;
 
 	drm_dbg_dp(aux->drm_dev,
 		   "MST_DSC Configure DSC to non-virtual dpcd synaptics\n");
@@ -977,7 +977,7 @@ STATIC_IFN_KUNIT uint8_t write_dsc_enable_synaptics_non_virtual_dpcd_mst(
 		}
 	}
 
-	return ret;
+	return ret > 0;
 }
 EXPORT_IF_KUNIT(write_dsc_enable_synaptics_non_virtual_dpcd_mst);
 
@@ -996,7 +996,7 @@ bool dm_helpers_dp_write_dsc_enable(
 	struct drm_dp_mst_port *port;
 	uint8_t enable_dsc = enable ? DSC_DECODING : DSC_DISABLE;
 	uint8_t enable_passthrough = enable ? DSC_PASSTHROUGH : DSC_DISABLE;
-	uint8_t ret = 0;
+	ssize_t ret = 0;
 
 	if (stream->signal == SIGNAL_TYPE_DISPLAY_PORT_MST) {
 		if (!aconnector->dsc_aux)
@@ -1016,14 +1016,14 @@ bool dm_helpers_dp_write_dsc_enable(
 							DP_DSC_ENABLE,
 							&enable_passthrough, 1);
 				drm_dbg_dp(dev,
-					   "MST_DSC Sent DSC pass-through enable to virtual dpcd port, ret = %u\n",
+					   "MST_DSC Sent DSC pass-through enable to virtual dpcd port, ret = %zd\n",
 					   ret);
 			}
 
 			ret = drm_dp_dpcd_write(aconnector->dsc_aux,
 						DP_DSC_ENABLE, &enable_dsc, 1);
 			drm_dbg_dp(dev,
-				   "MST_DSC Sent DSC decoding enable to %s port, ret = %u\n",
+				   "MST_DSC Sent DSC decoding enable to %s port, ret = %zd\n",
 				   (port->passthrough_aux) ? "remote RX" :
 				   "virtual dpcd",
 				   ret);
@@ -1031,7 +1031,7 @@ bool dm_helpers_dp_write_dsc_enable(
 			ret = drm_dp_dpcd_write(aconnector->dsc_aux,
 						DP_DSC_ENABLE, &enable_dsc, 1);
 			drm_dbg_dp(dev,
-				   "MST_DSC Sent DSC decoding disable to %s port, ret = %u\n",
+				   "MST_DSC Sent DSC decoding disable to %s port, ret = %zd\n",
 				   (port->passthrough_aux) ? "remote RX" :
 				   "virtual dpcd",
 				   ret);
@@ -1041,7 +1041,7 @@ bool dm_helpers_dp_write_dsc_enable(
 							DP_DSC_ENABLE,
 							&enable_passthrough, 1);
 				drm_dbg_dp(dev,
-					   "MST_DSC Sent DSC pass-through disable to virtual dpcd port, ret = %u\n",
+					   "MST_DSC Sent DSC pass-through disable to virtual dpcd port, ret = %zd\n",
 					   ret);
 			}
 		}
@@ -1066,7 +1066,7 @@ bool dm_helpers_dp_write_dsc_enable(
 		}
 	}
 
-	return ret;
+	return ret > 0;
 }
 EXPORT_IF_KUNIT(dm_helpers_dp_write_dsc_enable);
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.h
index 0eab820757c1..689da7808b59 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.h
@@ -53,9 +53,9 @@ bool execute_synaptics_rc_command(struct drm_dp_aux *aux,
 				  unsigned int offset,
 				  unsigned char *data);
 void apply_synaptics_fifo_reset_wa(struct drm_dp_aux *aux);
-uint8_t write_dsc_enable_synaptics_non_virtual_dpcd_mst(struct drm_dp_aux *aux,
-							const struct dc_stream_state *stream,
-							bool enable);
+bool write_dsc_enable_synaptics_non_virtual_dpcd_mst(struct drm_dp_aux *aux,
+						     const struct dc_stream_state *stream,
+						     bool enable);
 #endif /* CONFIG_DRM_AMD_DC_KUNIT_TEST */
 
 #endif /* __AMDGPU_DM_HELPERS_H__ */
-- 
2.43.0

