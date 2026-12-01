Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DF8606A322
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LbZO1NrP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F8C410FC1A;
	Tue,  1 Dec 2026 19:03:28 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010039.outbound.protection.outlook.com [52.101.46.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B91110E9DC
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pAGQOp7byf14cwLrSLHhtCw+dKe2qTnSgZ2P6iW1EXx5POE9ehPzknqYmNgzpYDpPY+ULif07dDNeELYwCsY0lcahWRhEak3UXJySjFogH2JvOddmdO6S2j8Y1onMbOB/iEB/qsP0YSWGvRrWczrzt7BwtzGKTwjXE2Xg6RvxBpxBzuEG5aA4wyURr+C3L8hpKF+HoA4VaSErrF4NgKkO2I7GPxtbKdMBlXMKpQ+PRXVcMVLeppWoP0Tb9wztx1nq9p4J41/ciGs8egwxBjHCO6HW70TXx/SOnoVy/C68gAAvBIveW+6eF1Cz3I37uouUn7GMkHNNDADN6oGTiuGoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=djEryy8kB1MIqHhuwqzDq8RAhYptUfCODL5rSH8YFGA=;
 b=icF3na+7zlv3EeaukD30tD+rUXypCY7O9uFthBpSQ2jn1ep5thgVl0b1SEwZqcLyFp1Vg/D/BhWj2xLpvDhkpisdcVnnDKO72CrtMHBNkht0vkJVc5L8w61AydIwKxc4U+wdl5BellEgOEG2KbRGOgvH5CzYf6tQh+547HjIZUBZz2Yj9PutyNYwyL/GLmaxVdLJ1jeQ2jhtlNmL0jGvrX0D55/7rovC/Cc98Khk0qBywxNmHW1tk6kzoFtswSTSLfiQls+lzz9oqo7R1n8PI1aVHqPO1GLBoPi59A45ExipkXKVxEPCOXEDWu96gTTo+KnJoem09ZfOyvlTrL+EMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=djEryy8kB1MIqHhuwqzDq8RAhYptUfCODL5rSH8YFGA=;
 b=LbZO1NrPtLlGF0Vj4W5aH3U3avSAfNmHdJS+HDzm7SMtra3vdns363NOPVTDZNHzSw6sChO5xpTWmuDoU1bWXRK5Thkk5ZSZ1dicKlfPiFqrHTTFh2mfUCeAJZQhp5gRKUGvmaezsVJu1mJncdzXcdFfgSz5MRvSQQouK9ctRMo=
Received: from DS1PR02CA0012.namprd02.prod.outlook.com (2603:10b6:8:452::9) by
 DM4PR12MB5843.namprd12.prod.outlook.com (2603:10b6:8:66::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 19:03:15 +0000
Received: from DM3PEPF000265B0.namprd02.prod.outlook.com
 (2603:10b6:8:452:cafe::76) by DS1PR02CA0012.outlook.office365.com
 (2603:10b6:8:452::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:14 +0000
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
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:14 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:11 -0600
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
Subject: [PATCH 03/30] drm/amd/display: clamp AUX reply length as unsigned
Date: Tue, 1 Dec 2026 13:57:39 -0500
Message-ID: <20261201190245.360906-4-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B0:EE_|DM4PR12MB5843:EE_
X-MS-Office365-Filtering-Correlation-Id: a0155a39-2b4a-4344-38ed-08df4fddc0b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|22082099003|10067099003|56012099006|261026135527099003|261026121527099003|261028144727099003|261026130827099003|261022113327099003|261022075727099003|261021121427099003|261021123027099003|261022115727099003|261021133027099003|261021135927099003|261022105027099003|261021130227099003|261102123227099003|261026140227099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: lMgvTIyXqdRDlmvKkx+Kj+99A4zxnaG528rMxRj6F3ZtOUDF4b6RNfSquJDKC3Ebra2WsKmcQSOaQQhbTRJk/XRXdrWUppnQBmzojLT+CozXxWyLWI9pw9Wzv58y6IYTqNhJsz9/quhSgA1GKimblkTuXCwQkL6BHPOGgOGaBIyomdoKait0F3hW6TF4m/RKIpQfkTYzdYCm0dYl+5m/ko18VsqfgSCoy8yXcmJyfqBeMlqgWkkphanNG2w83rE5Xx8uDdOAxGrqaDg0OKWHDYBnKqdUD8abWH+XUQNj4p5hGuNau0ntB2ANkQY54aZ1z/ubdry8Y4zMhMIxR6//d9WaGxmgWwntzxkYABON4OsVcAAZdhi2JARUiSTc1xcV3WcELsfMfijYgSMG4Dex658rbA7cas4D19GBLZhkewJlDNRIlhGrS3uUE+f7uSlun66LhcMKMX/SjETkfy0dGZVx4mVO8DhMAFQ/EZEBqYUyAXjv7c2OlddIVzsLCVrxuMlVbUbc6eYhdSQiIiYDi7xPoniw+v52Tlu0q31BBIlTJw9Utz8rvcpq+bYgLNMVP95ASVGUqwyL97vn2oUloNLib8TXO7LE7B23bFohG9+2Cjo3FisyrDfh4ayZfSo1jpao00hzoJhX+azU1RwVozAE+22knG7PeTC5vKmqdk70ocbu/Gk1rxbyhUpGri6To/xEuashI3vTXpHyucFv6g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261026135527099003)(261026121527099003)(261028144727099003)(261026130827099003)(261022113327099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022115727099003)(261021133027099003)(261021135927099003)(261022105027099003)(261021130227099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7hGhSgWbfJR0I1/Vuw8z2CeaS6r575fpSEyGjgbK4REeAFX6vg3vz8vVQm7gz9YsrYV/pbxErRBF9erW25s30BQTe+1U2fXhlpzvv+a5Q94+/duNScVPuPz/CEikNkdX8OY0X5zFLiaVUut9vidYaQpYhazM7L2ApNSW2gwPxj1dQrP3K9X9CuNPf+0lAX6FmwariYO1F6/qT4ZqqhATrJp3i5wpgNAJavt1Hs6rUNSuJj0SUm1w3lVOWudc82TcNKnFbUmdaUfAl/aWTZkYNc1oEhKlwQn9daH2XK0FaB+Wu79TP5v/g/jZ+rfM/iB50TQ/zc0UiYCPSp4GwYrdPCt96/6It5dTHDj0eI8goSQHJCAiZp+D3cQ2oLX1iWDo8E5M3B1GPQdSIJYyha8PGyNDjobRAPDQZci9KduFLdJ5K0vdLylZfsWpV5BnWh7d
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:14.8888 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a0155a39-2b4a-4344-38ed-08df4fddc0b9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5843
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
min_t(int, ret, payload->length) casts the uint32_t payload->length to
int, so a length above INT_MAX would turn negative, win the comparison
and reach memcpy() as a huge size_t. No caller can produce such a
length today, so this is a defensive change.

[how]
Compare as uint32_t. ret is already clamped to [1, 16] above, so the
result is unchanged for every real length.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
index 024c2395d2c2..bc430116f068 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c
@@ -929,7 +929,7 @@ int amdgpu_dm_process_dmub_aux_transfer_sync(
 		 * so only clamp to payload->length for regular transfers.
 		 */
 		if (!payload->write_status_update)
-			ret = min_t(int, ret, payload->length);
+			ret = min_t(uint32_t, ret, payload->length);
 
 		memcpy(payload->data, p_notify->aux_reply.data, ret);
 	} else {
-- 
2.56.1

