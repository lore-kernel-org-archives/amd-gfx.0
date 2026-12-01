Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64A9606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aUco3O0t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AECA10E9FB;
	Tue,  1 Dec 2026 19:03:26 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010051.outbound.protection.outlook.com [52.101.201.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A8DC10E9FB
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lvyjSw/G2hE+fjD2E2O3CGeBwL7IouCB/PtFde6lbdGnX6u94SVDDS6k3gpJ+C8Fd6l72RbLmyrvcn/8WiE23J4f2TjO50BYzw7FPHj28AiNJq1iwBEdIRLf0nKxVuwbqOKnN90v1WD0bMrUwrDmihmeSsXklEJqEbSYMSdIytkFGRBjQRY8rU7S76Cx7sej63zZl95jXG5Jx5gHt6ouDx+n8qXmDy+88y3VAYZeGJJWiLE9MXa8Ak0VVGnGkVnPV7bgcxLrAk8bVmlIfCApnlgDKf8j9vAbsT2kaB1Yyg6TDZROFgQlZWnTwphmfp60Nm04dRIAuNuzAO6odjdsRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l8ZDiC+P7wQaJZXtrzdMDA6Mynec80eGW1FOAbdZbbM=;
 b=eWnf5SaiYhVFSdcjIPWotLNMvLJPTOepgatV7S8bMkTPKOzPonfSwPpUQ2M5Jd0A3eZMQfdT4Z6iZyVxh+2h4teGnVbfqmxrrxFq80bQ9xrLEuQSzLze9HlyUmYa6LmfJDW/bVwd2Ol4uuuaO8ezUfa48i+3FyLP8ahDD5aWsWE9tMHIBCAqr0Sp51wLqTWxwbpCloEp1+Ra7LhCn0dhd13LKjoFyFdSIP56GpQMMlVU6TxKZV1Hxd2EqdNIpv+wGyarAI+dn8mUkaTR6WyfkYr8EzluesCllk6TWHPN2mFeHXFSBaxMJlral7xiazu8p3LY38QeroWFspjvSVxJgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l8ZDiC+P7wQaJZXtrzdMDA6Mynec80eGW1FOAbdZbbM=;
 b=aUco3O0temVjWirhq1DpcrTIlpt06LU9vVQmXOm40Jv5X68TaIsiJmURmhrlp3/TfNV2itsbfZAB2ptHl/iFm3vR1HwTipzKIK8sK/QuicXXUkwt5RANMfGTIWZqlnEZmgC1DbQ99fNsNmAPmU6+06sG2ebelHAsTYvatgGAEOE=
Received: from DS7P220CA0076.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::10) by
 IA0PR12MB8227.namprd12.prod.outlook.com (2603:10b6:208:406::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 19:03:16 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:8:259:cafe::3) by DS7P220CA0076.outlook.office365.com
 (2603:10b6:8:259::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B2.mail.protection.outlook.com (10.167.23.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 19:03:14 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:12 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH 04/30] drm/amd/display: keep the DPCD read result signed in
 the MST ISR
Date: Tue, 1 Dec 2026 13:57:40 -0500
Message-ID: <20261201190245.360906-5-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201190245.360906-1-george.zhang@amd.com>
References: <20261201190245.360906-1-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|IA0PR12MB8227:EE_
X-MS-Office365-Filtering-Correlation-Id: a215e04b-b6e9-47ad-04f0-08df4fddc0c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|36860700016|82310400026|23010399003|56012099006|11063799006|10067099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: mNPlma0Dfp37qsWMgo2F2T9enabrTRQ3aSJpv/DZmB5lF1iTvhakmRosSUnr5HzaCZGVL7tURy2NxIhaY/4/ai8Rs8DKp8bZqbRdQidvKy4Mkwnx4fJzW81WL9jQ8v6Lju50WnPPrwtLfxBMkWrA7+0BVlmiwJueln9xrpnY0blAFDkk0Uyhdq1Oo4HjbF5uBmDv39QdvCB2vdhpeH9CTcmdpy0zu1wFYOtCUGiIbIRNgSEX+C/w7bRq+V1VR5yz+Gk6WeyFzfsj87/EGqyQ1LLLUa3QqlFMWrTZxcb3iosAPIWHc/U81xt1Z4/TYKqLMf4Te6kdij2bNSbT5afraI4pJnfOxQc3Y5QnbzKONSDb8NKQcJNOZmHdfuFlK933wEMWRo5r2wITOq/SZJSjGVB6eEr1Bw8h0dZtp12Uk/dx0+wAljW/dBrpYalGhvOKrXjCqVR45RqUXr3BOrOkiK20nUXJOReqHTGrujaLC4VevF2fiF3vGr4UVKqptihuxtaQQsk5w4zzx3T3672chrJh+c3MgvE6RU6jS/25ii2+JTY1PiKFn31jar75SKgHsRLh+kuCXdqqUVhgm5leotZkBtJv+8dXbdf0RcOlilPCJDdJSvlXsFZHRbbeyPAgi2WwJcylxEmTjUSCvtJJ8Bp5F8wzNn6vAzCMf2LSixVaiGNLfu1A5N3QKFwxKDEBPcvyAS6q6/DpyGdQsFn20A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(36860700016)(82310400026)(23010399003)(56012099006)(11063799006)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 12YgCbnS92r2zP3WQL4+Og9PDekuG5RhsfkqsBO3uw7MM6EitUb0F2yL+AaBXbt9P8EcaA+gdeM4WKM4DwmgJufO3fWNx4jLdSmtqomrNsWfAfAaYX0Q8OkI+AbvgJ7aV+/E5fvXVYBSQFLLb0GleOB7F34koyELfkP6OS0Jk15rBSldkQJDY0sZpHD8Yxv+qw4E+aUdKvRiqUKpnOusYWnfLtpcyR6bqYmoZDoPH1Ghaw7dHglIy7fIC1Y08ylBh0c0LrTfAgLOUpMVmkhQQWr3Ug2N7ylqUxbP+7H7MU+JPkqivDzQ7TxdwDvV9vnxdT+U4AlLwX33YmmAUjXtmxT/Cng0RuwNGKEDOC5AXe/7nSMOQGWF9c5aABsoJ8DwarDuealbE5X2ShvLK7lcUp2AuUanhr5KsQzZzcRqAY5fHwxLNRWqZDrnG9aXOkV/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:14.9647 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a215e04b-b6e9-47ad-04f0-08df4fddc0c2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8227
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
dm_handle_mst_sideband_msg_ready_event() stores the ssize_t return of
drm_dp_dpcd_read() in a uint8_t, so -errno becomes 256 - errno. No
errno happens to equal the expected 2 or 4 bytes, so the loop still
breaks on error, but the type is wrong; the matching write result a
few lines below is already ssize_t.

[how]
Declare dret as ssize_t so a negative return compares unequal with
dpcd_bytes_to_read.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 5697645ef7cc..68b53cd3c15f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -789,7 +789,7 @@ void dm_handle_mst_sideband_msg_ready_event(
 	enum mst_msg_ready_type msg_rdy_type)
 {
 	uint8_t esi[DP_PSR_ERROR_STATUS - DP_SINK_COUNT_ESI] = { 0 };
-	uint8_t dret;
+	ssize_t dret;
 	bool new_irq_handled = false;
 	int dpcd_addr;
 	uint8_t dpcd_bytes_to_read;
-- 
2.56.1

