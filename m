Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E25606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dS8Lveno
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE4E7112378;
	Wed,  2 Dec 2026 15:52:19 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012040.outbound.protection.outlook.com [52.101.43.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8A7F112379
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t064Ykq1hT/XguHsJ4XyuFA49VX+8ldTYlzjoJDJXiBpun+pDWmKeiNO8gQOvZjY6mk4VKGccWtOQtMCH4Lz24rrxlpbpnauYwfpHcVexpKqvznBVQXGI6K44s1GfSe/NIxqBpBS16INURU+8IWZ98c5ocrl3734H6c/vqpzrgi6Iy4kVSG2bF7LT3012dPN/4Ps90SVtYbK8mqnWv7tqxUw00uPjscxShOEN7Ac1twy98ir6et27o13NuupASc331iJG5oR/nz0Vvs+f3VR3VxgPmqyVGHbPYa7sU+oJJ58J+0oESAy3h4yEJWyqXmBa0gL4+BOKHAdmi9RoTzsXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cCBCvQ7YgPCYnyanomI5+Mv2ci52u5/i2rQg+KKGMUE=;
 b=HMpeM/6JRwNGJ/wY5EpAD4DvxkUXWaS8IJAJYNi8elYnJDVRzrsAygKwJzy6gPaWC+alj4QxpeuBwzn9grwIL81x0eazuLeBxwxd/hDL7yFwEAPHH1NQXlZEvPNjcwLjnExgVniQV8TYAVaSlwJLAd5R4vvnodZgLsI2NaHM10RSfIN7YKCSiFIAqZ3kVN/Enhd0jMnB2Dx7dMk3Cfvu+1Fnm240Me5L9/8PCWqPToQTbUZMTjZN3YJQOy94pjgaDkuKMEalKapmmLEH9L687AgEs1BW1fkZwOeuVFS1VE0ugM6Gf0AVY4EHbPFGg4/mrJteqY78CYNlt5hQyxuPhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cCBCvQ7YgPCYnyanomI5+Mv2ci52u5/i2rQg+KKGMUE=;
 b=dS8LvenoElWmsz9yQvdMzN++fwWSBULWOr9EM/EPUKblFBV2gtCXkOco90ZsTD7f1EP2N8MAHzgGfy0iPs4/9zoAdtOaBTNmTlDtjMh7aoLRuQHoZGTb2KPzytSwdbWvB6z0agNBhErQusA1rLuGH7aaw12jI0aieB1iBXbA/Zo=
Received: from BY5PR03CA0012.namprd03.prod.outlook.com (2603:10b6:a03:1e0::22)
 by PH8PR12MB999322.namprd12.prod.outlook.com (2603:10b6:510:40b::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:52:10 +0000
Received: from SJ1PEPF00002310.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::a6) by BY5PR03CA0012.outlook.office365.com
 (2603:10b6:a03:1e0::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:52:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF00002310.mail.protection.outlook.com (10.167.242.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:10 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:03 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:03 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:03 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Yogesh Mohan Marimuthu
 <yogesh.mohanmarimuthu@amd.com>
Subject: [PATCH 05/11] drm/amdgpu/mes12: add support for setting gang submit
Date: Wed, 2 Dec 2026 10:51:31 -0500
Message-ID: <20261202155137.1102730-5-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002310:EE_|PH8PR12MB999322:EE_
X-MS-Office365-Filtering-Correlation-Id: 02b9a47e-8946-4de4-643d-08df508c39ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 7KKsjmVpXV5VMbh5o7xpVHAddOT7eG5SkHJFvaOUp/cP3rXP4gld2mxP1IzFmF9mUlBT4tI2uwRqU5UrGx9p41Sv/b49dJH5lzgK77InT/bbRndh9QTxE7jPtm+B6C8p7epMHl2PYhwtxbDzEAKJdVWmJvamsAwcksovn3RVXVHq5bjkDKhtAhvKFTbNdbswlkkQPvwB6rWgY4J1VihxWN46DlR6wHfwcBbGytvACtyR0z0+RF82ijyMBEX0kQu1lC9pgcILk+bxeDd4gKwSgWQLaReUQaCCCGiSm+dbHnFdBhmyuP2oSHZ8H9v0ShB1/AdN33tD6ss0Vriep7GLJEPl33UnyU4Z2EJIpXQuO92d/mKLyNLN5bjnrh5gEI6xJe5heQ+kplTxF+pjv64nZyqorsCOx2KE4KmWjfHU+EV1NieW6wzcmWFmG7f9Z+CGm6dv0fPoCQ5/nXDD/NK6zfQe2uu/gIaUDlmaBmaTcq116/PGGaIrsfuVkpm8uHx6ft9FH+xHD5W0crfr3l4vneI2AR15ILjqisja81RZDADpDpa79fruMz38sYNo+A6V+U3RiyGSftxFbZ7vzaA0NfV6hf6CruVgkNLq6HDmhiJzluqd8l9IxsYPoOjypJIQrGGmwSX+tgaK18jmM0PudbFjBtwCkRRm4j76KsCfPVVVxxzMJN9YewBacPDMB8gEMDFwEdPo331YiBoE58XpBw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3AfPXFHSblFr2Uq65kBHlxz5OE8MvF+yKO+wr1Fy1G+fSd7bbL2AnswQrwlLheXKdpMxuZ/rJ0MnL8o8jDcTv2lPlkUNg5MpEjh/VJ723FqDCzMsmVdWxuz/GsHiJ2ff5EAJ4UEtTvw3ACpR4Dwo+Mt4ftHUMSrQFzTbChqZGI0ZYaQT5ChCSAKVLOUkz0SCc2cPk17m91IzA7/bM6JD8TYlLIBxPmbXzXfg6NvoH9TpOj43rgdoK3WnoGoLpcuSdS+wCK9nYe6XD8conpzE64joZG8Kt5zXksaRem9bNSq82jX2MpIV60w7U2fcTuTebecMmLnvfIO9zDcKmgN4yP8u2QLvJXA66FBEdQNTQ9m0a3aOw2UR15/k2uHfD0gchx3DQF+fjQJFKbkq/rD3OxfYznUDhuISlQJZckC2NrjD7mQ9yHalqvodr5oHDMNA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:10.3824 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02b9a47e-8946-4de4-643d-08df508c39ca
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002310.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999322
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

Enable a primary and secondary queue that schedule together.

v2: fix offset of api_status (Prike)
v3: use AMDGPU_MES_SCHED_PIPE (Michael)
v4: handle array indices
v5: leader/follower rename

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
index 988e05823d2d7..64604efe7ce97 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -1313,7 +1313,31 @@ static int mes_v12_0_inv_tlbs_pasid(struct amdgpu_mes *mes,
 	return mes_v12_0_submit_pkt_and_poll_completion(mes, AMDGPU_MES_KIQ_PIPE,
 			&mes_inv_tlbs, sizeof(mes_inv_tlbs),
 			offsetof(union MESAPI__INV_TLBS, api_status));
+}
+
+static int mes_v12_0_set_gang_submit(struct amdgpu_mes *mes,
+				     struct mes_set_gang_submit_input *input)
+{
+	union MESAPI__SET_GANG_SUBMIT mes_gang_submit_pkt;
+
+	memset(&mes_gang_submit_pkt, 0, sizeof(mes_gang_submit_pkt));
 
+	mes_gang_submit_pkt.header.type = MES_API_TYPE_SCHEDULER;
+	mes_gang_submit_pkt.header.opcode = MES_SCH_API_SET_GANG_SUBMIT;
+	mes_gang_submit_pkt.header.dwsize = API_FRAME_SIZE_IN_DWORDS;
+
+	mes_gang_submit_pkt.set_gang_submit.gang_context_addr =
+		input->leader_gang_context_addr;
+	mes_gang_submit_pkt.set_gang_submit.slave_gang_context_addr =
+		input->follower_gang_context_addr;
+	mes_gang_submit_pkt.set_gang_submit.gang_context_array_index =
+		input->leader_gang_context_array_idx;
+	mes_gang_submit_pkt.set_gang_submit.slave_gang_context_array_index =
+		input->follower_gang_context_array_idx;
+
+	return mes_v12_0_submit_pkt_and_poll_completion(mes, AMDGPU_MES_SCHED_PIPE,
+			&mes_gang_submit_pkt, sizeof(mes_gang_submit_pkt),
+			offsetof(union MESAPI__SET_GANG_SUBMIT, api_status));
 }
 
 /*
@@ -1367,6 +1391,7 @@ static const struct amdgpu_mes_funcs mes_v12_0_funcs = {
 	.invalidate_tlbs_pasid = mes_v12_0_inv_tlbs_pasid,
 	.detect_and_reset_hung_queues = mes_v12_0_detect_and_reset_hung_queues,
 	.enable_dbgext_irq = mes_v12_0_enable_dbgext_irq,
+	.set_gang_submit = mes_v12_0_set_gang_submit,
 };
 
 static int mes_v12_0_allocate_ucode_buffer(struct amdgpu_device *adev,
-- 
2.56.1

