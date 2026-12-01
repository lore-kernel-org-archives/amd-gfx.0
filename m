Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8B6606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xXmas7Np
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45C6B10FC39;
	Tue,  1 Dec 2026 19:03:55 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010060.outbound.protection.outlook.com [52.101.85.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1A4D10FC30
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qDjwbFSGkqdfotrRVDaJlvh2CLlAhWbCttzHf6Vwav7jqFUbzTqt59UHM1VQJfSHIan/iN6MmMd/ydhy+r5xuDdc8XMcaNWDBM+X1iN1SXSAY/66sAuvfWpm3T+E5PuryloO7fOmKbpHpTdb8rlIDr1lcaZKDaGSu8CtqcM681Sdl4/pVcE3kGwhS9XLjal+gY9jm2e7Tvx7HuQcT/QWFL9nhTIvmtkvZ23pLYMZ2kUy9zjG9FtoUfrruOcCaZ3VUni2DYCvIAdUiRJ5wywYzo0g1B5aANMF9+jCBOHZ3F7lPZsQnYtpvCfqbL3AwpsVesKupXmtYzFTlfB+pdiwiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hi+VZ1yyscSAclOBypxnmLCi63UqIKxBEZLLgIYiu4o=;
 b=Xjnzy5hd8Z40vl/g5GjMPffHeNt1dl/mwTpWByYUV02xzqgeke7egxCpER85dOI9GzDlM5h4GfjjQ2eR/LtkXFTYaBQst4r0+VONrqh3NuBpsgrudtDonRa/yw1DHbQQmrtjO5mUiLuE/N488iJsoZlVAxAqXYCp2VKIlny/uJ5wv6TfiqmzkhPvLnif7lTxhnhnCP2id3+mX2kWWDBdvG0f2ZXsc5EHFddc62NGv6lgSRw9svYfLFGjRzZNeYPX5B2/JnfcPCsSvrIwy/JlOic8lKPBz1NJshtiR3IIRMkdlJMnZ7v7E32HnQEq5U+dNJnuFMhsnmP/i27N04atXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hi+VZ1yyscSAclOBypxnmLCi63UqIKxBEZLLgIYiu4o=;
 b=xXmas7Npo2QWqPddDNQ5phJiL+Q/c1e25kTTYQnm/gE4k/9fA9dp3FZRk/ydx5e/mZP7RtrPITSFs5dTHRwvZZ2BBoHjUfg+aLEuXOtBqbuK1mpYfS49phxeyEDoEOBsVlu0MhbLmG2a0fDWZpoTGWElER47/SCoIuflbyOjvho=
Received: from DS1PR02CA0013.namprd02.prod.outlook.com (2603:10b6:8:452::8) by
 CY3PR12MB9631.namprd12.prod.outlook.com (2603:10b6:930:ff::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.7; Tue, 1 Dec 2026 19:03:15 +0000
Received: from DM3PEPF000265B0.namprd02.prod.outlook.com
 (2603:10b6:8:452:cafe::35) by DS1PR02CA0013.outlook.office365.com
 (2603:10b6:8:452::8) with Microsoft SMTP Server (version=TLS1_3,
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
 DM3PEPF000265B0.mail.protection.outlook.com (10.167.23.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:15 +0000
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
Subject: [PATCH 05/30] drm/amd/display: copy only the status byte on a DMUB
 AUX write status retry
Date: Tue, 1 Dec 2026 13:57:41 -0500
Message-ID: <20261201190245.360906-6-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B0:EE_|CY3PR12MB9631:EE_
X-MS-Office365-Filtering-Correlation-Id: f3b34c77-763a-44be-6402-08df4fddc117
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|10067099003|56012099006|261028144727099003|261022075727099003|11063799006|261021135927099003|261022113327099003|261102123227099003|261021123027099003|261009223027099003|261021121427099003|261022105027099003|261022115727099003|261026130827099003|261026135527099003|261021133027099003|261021130227099003|261026140227099003|261026121527099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: O6SlkwipSt2xMzwMaU9E5JILkW7VBNFUYji8lHPaMBrENI8rFOawYIWRFZ+5hxhGqWmF4wUAQPWqXvMHpozxpesbn/d44jjnbxMxBWs6em2ex1fBWGrTr/AbVL86UqJHw1gqCpwAvEHpdPFhLFZ+nFi0t0TZzpd7CFRxltK2NUAQEaw2JuHp61r8gDA2Tkq8OXAVgwoB7n5Nxnh8z9egvWDhMMiId+QLwLdE+xXYaC0fXIWbk6h3Cggdgh7qmtUnz7d8M4Ejw0pdb2ZWmI5T8ldTtKT+hKWPuomStnXMHToeoqkWoLbJKqjMc1gL2A5I0DiQ4WXJAVyO48rRVRy0Ic6HvPgEoP/YWwnzWz7HGYMoFJUOVdc4DyEQz7ZJYqqlrES7uhH5A92gJAoVZqjXbSKNw3qDkkYOwPmt0qPEVelHRZKTl12p+T/f9grZNdPVG1LOJqjt/Y4AvWmW8mtoLPlQnrFj6nYu+ylMkIAHv6POJ2Wsox5Y7OpAvo2fu1Fis67JVFveW6GJFvBS6dHlEQi2W7f2ilzpfkGrHa3o3SSmxN1AL3pA7voriXwDp3uKtMr+t/IWVGptmjtzPkqKBBen1984RaQUr+nM5miDhGqOJJlrctD1vsBuUAx6HRmb4pHbnh8JwZaJqF+ZWUz9qvSAtlVMSvMco45phm6oJlXRTTbqRI3tO99rdDhAwiwjcAYv7/Cq0PxJhsrVGYrvxA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(11063799006)(261021135927099003)(261022113327099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022115727099003)(261026130827099003)(261026135527099003)(261021133027099003)(261021130227099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: w87sOeJvXd5Jarcwq5qkncOXjFg6YRLx9Ls2E7UO1ed4MVRKSxsjireJ+j2VQ44dnbpQyu3PCGzr2p02QR9P0vHMZ27Fco8Er7s+tyKmT4WP9JBLGLaQcAqv7Yry9SL70UxWppb9XOQyxuSnRCr47q685xcQPTP8vzpZIVbdu5B+qYsShQdqwpY41pg7luzgflvqd1g7PyF+t7fbo4qhNi6KoVzwgk7nK6OI4KwT5vq0sHzIvExOThujLICp2shvpsh1iJI7jG3CAv/DM8s4AqV0TiMrPWLPGSIbZ3Af0ytGtJRL4xyce3CHo4V3zJXmNsc5JE6VVf8sYcWWMaYOCKwAo6Psl/SDTpgIhzHSjiHYvwWXY6wkn7Jj4ihpvVs+QJho/SSj6bHcImy9LkXDeRY3bsdaCil6M2oPLupRAwKN6hpxK26Uo4wZAuwtZghE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:15.2733 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3b34c77-763a-44be-6402-08df4fddc117
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9631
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
On an I2C-over-AUX write status retry, payload->length is 0 and
payload->data still points at the caller's write buffer, which can be
a single byte. amdgpu_dm_process_dmub_aux_transfer_sync() skips the
payload->length clamp on this path, so a reply longer than one byte
writes up to 15 bytes past that buffer. A sink that follows the
DisplayPort specification replies with at most one byte, so this
guards against a non-compliant reply.

[how]
Clamp the write status copy to one byte, and keep the payload->length
clamp for regular transfers.

Found by CodeQL (CERT-C INT31-C).

Fixes: 8cbe3648aa86 ("drm/amd/display: clamp DMUB AUX reply length to payload buffer")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
index bc430116f068..31dbbedf6c93 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
@@ -926,9 +926,11 @@ int amdgpu_dm_process_dmub_aux_transfer_sync(
 		 * During a write-status-update retry the caller zeroes
 		 * payload->length while still expecting the partial-write
 		 * status byte in payload->data (see dce_aux_transfer_with_retries),
-		 * so only clamp to payload->length for regular transfers.
+		 * so copy only that byte there.
 		 */
-		if (!payload->write_status_update)
+		if (payload->write_status_update)
+			ret = min_t(uint32_t, ret, 1);
+		else
 			ret = min_t(uint32_t, ret, payload->length);
 
 		memcpy(payload->data, p_notify->aux_reply.data, ret);
-- 
2.56.1

