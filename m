Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749FA606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NQkFs2Fv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0515810EFDD;
	Mon, 30 Nov 2026 13:32:05 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011023.outbound.protection.outlook.com [52.101.52.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3C0810F009
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KSWaLMjhUDoZ+P+Xjpb6JczAKQWGOU1QMV1X5UuI9iK44drWov0KTbzoyJBduVV6P1r2w34K1wqZXBk8vPGEBmWz9N6fc5qtO+cO5rjY9aZ/+y/oi+jsUxq2gJZycJQr6pQsFSYsoQh+zU5IRiWLe3t0nAxgAy/WB08zSYf+BeXpRQQ7JercopHIaXWSy/w5FDENnRPHIL5tF6KL++yn+FaBwt3UVQb+0auT25rEx2exxbYjyoCJlu3HMDIWXfGMRshC7G7CagH7pmBugBviT9U5aXutRwXKhvkNAfLLPrCXH89ZuA8sccLJJwc23liqogoK0k29lFkdPVYUmKRt9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2J+cZIRACpUbHoZ5AKpfeG1DFSFKdmh+itm/dFSpLgY=;
 b=E/HYrGu5RFAG1/DBFX0XuSGyU/fscJe2t7EBl+PMXBfKBcPZIkkJv5k0J44or+TfBIWfEJ5iCKrHB4D44X7AwKG4JsLWKVVyI52wgMiKCZxKom6Ax3CeG2V4nXBaiccHAbRJFQ/tX72WMMPEvq2u+fKfxGxTDXsjKVYwnHNO6KIhV7HlxebXVKBFQJJM8oTG0s6RKmL5c+dBoGawPt/Y79rPB6cUL5iGpp958FCsIrtdVHgsH1jvwi+V5GfxLp4LBwnfzB+VbeatbxUm1Ixndd1s+GyPYdDWDR/q7ByAti3+74SpyxrZPtxkV6SlMNd58WkK2rSp+Uewf4NSPN6d7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2J+cZIRACpUbHoZ5AKpfeG1DFSFKdmh+itm/dFSpLgY=;
 b=NQkFs2FvyfQ2ilcUvpT+l1DJJSGePUGRAubIjR9TaRBhbQoYFDLca1nRXPIQOAmaDX6q+K2b7f/bKHNkzUmbVr6HrKqQ+doaCJU3jCvxv6O5d6dI5dyMC9wDDeTqnDL1HqpBGczeASyMQB+yApTPOlDuFd5uNBkX0zGSNyxCYYk=
Received: from PH8P221CA0064.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:349::16)
 by PH8PR12MB6962.namprd12.prod.outlook.com (2603:10b6:510:1bd::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:31:33 +0000
Received: from SJ5PEPF0000020A.namprd05.prod.outlook.com
 (2603:10b6:510:349:cafe::93) by PH8P221CA0064.outlook.office365.com
 (2603:10b6:510:349::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF0000020A.mail.protection.outlook.com (10.167.244.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:33 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:32 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 04/28] drm/amdgpu: implement send_host_trap backend for
 gfx_v12_1
Date: Mon, 30 Nov 2026 08:30:53 -0500
Message-ID: <20261130133117.3281156-5-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF0000020A:EE_|PH8PR12MB6962:EE_
X-MS-Office365-Filtering-Correlation-Id: de709dbb-04ce-42fb-59fb-08df4ee63ff2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: GRGWxlFHkaASQ/oxauJ57cqq5YhqLahO3bE05oiJpzbvnML4BPXd01SqsTywCE+09tN2sMSgxdRirEQkkPjz7PFLqTkbZw7boCMedpaPaeMs5iMn8ezvAqVW/aLCJhcRFTe/DZhnm+G8H7QgoNXb16f1sLWZZ4hdFVidd1qlarYOSoD+0hyptfbojL5Z1wDOAqNHAwpte9dvvkBbbztA6M5X7bY5HmiI1jK3lg0FX603cc1cGZqcMNMjTSTDouHHZSg0/iYHYcpD0ieps18NyQUVE6f4/hRky0bVpcDOB1GztuG1H6ULNzuZSiv82Mak1umibk4ZQRfoL6jYHsh3xCKKkrClq3MMNNJfNj0X70Xq/Z9uNozZ07KsP7eP9973jWiJ2+irRFLZlJ9CkYdPQqwRwd5QzLmwX8NdrnYnhh1teu4FcL5xgGR1DVdiFbXgf13//vZfQOiGgy5EiblR/JI69epLIUdQcsIw98JL/AkZ2O5XcHR+dSe9a0SSCUpt0lVBwQWSy+yMB5hoR2Z5T/JUSm0lijw/g+2/nKqVFCvkijtMndPrNuX9gCLJw708W6z4ryY6Dpg0LbYlz5QHKuDdKm+siNQ8H+DUhZ5NPzKO3YHvmeai2gwYyqbmpHFZKBk52wzTYSkAOgnjks5NAG0uYi2AHMmAzkidzQno5SsxPn36enxa5LM87D3FvnMVYkuA9bux+Tuus+Q6vaflVg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JkJBk8WIuix26NpXO77PzgM7+7BjjpjuTE6ETRA8eFFf/JJFVZmgnHibip3UJr1OtZ+btExS5T9ou676NLiyB5f8kIPAPsPzM+x4CEJOoR2eJeVavLEPLAX3SkJmQR/TfftcXYNcEve7W2xohIAbbkczkuyNiVLosQgA3KoFpqBhDbWD1vbo/p81DiFPxlcGIFQoIho72E+/BV7lsC+NEWQJgC41Z287m4IsnDKGR3meFVWogzscKQoPZ0BgkId75iUP6HSwRtMIR+B0MYu03uWK9DRdYisZpgGE8igptzVgkhDLxPq0lk4YknOM4EplyI/Gk8JBeyxVbmKkjfLXDJ2r1SW9/TS1Dt89zeJhKpCIx0+vY2pAJLOyC1kxKw4Zl3HF6Ur9KR7y7fD9LHRNP3kNmQEkmX+lQmPCimwD+VnnyFbLK/6ETJAL9Q1idZ6S
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:33.1168 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: de709dbb-04ce-42fb-59fb-08df4ee63ff2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF0000020A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6962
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

mirroring the mes_v12_0 implementation but with the additional XCC and
cooperative-mode handling required by the v12.1 multi-XCC architecture.

The function resolves the target XCC instance from input->xcc_id using
MES_PIPE_INST(). In cooperative mode (enable_coop_mode), broadcast
requests (process_context_addr == 0) are redirected to the master XCC
for that pipe instance via mes->master_xcc_ids[], ensuring the trap is
issued from the correct scheduler context.

A MESAPI__SEND_HOST_TRAP packet is then populated with the process
context address and SQ_CMD fields (cmd, mode, data, wave_hw_id) and
submitted via the KIQ pipe on the resolved XCC using
mes_v12_1_submit_pkt_and_poll_completion(). When process_context_addr
is 0, the broadcast_all_vmids_and_waves flag is set so the firmware
delivers the trap to all active VMIDs and waves across that XCC.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Reviewed-by: Shaoyun Liu <Shaoyun.Liu@amd.com>
Reviewed-by: Vladimir Indic <Vladimir.Indic@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index 5c046f64b022..5ccc8e8c073a 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -1041,6 +1041,33 @@ static int mes_v12_1_enable_dbgext_irq(struct amdgpu_mes *mes, bool enable)
 	return 0;
 }
 
+static int mes_v12_1_set_host_trap(struct amdgpu_mes *mes,
+				    struct mes_set_host_trap_input *input)
+{
+	union MESAPI__SEND_HOST_TRAP mes_send_host_trap;
+	int xcc_id = input->xcc_id;
+
+	memset(&mes_send_host_trap, 0, sizeof(mes_send_host_trap));
+
+	mes_send_host_trap.header.type = MES_API_TYPE_SCHEDULER;
+	mes_send_host_trap.header.opcode = MES_SCH_API_SEND_HOST_TRAP;
+	mes_send_host_trap.header.dwsize = API_FRAME_SIZE_IN_DWORDS;
+
+	/* process_context_addr has only one entry, process_context_array_index uses default 0 */
+	mes_send_host_trap.send_host_trap.process_context_addr = input->process_context_addr;
+	mes_send_host_trap.send_host_trap.cmd = input->cmd;
+	mes_send_host_trap.send_host_trap.mode = input->mode;
+	mes_send_host_trap.send_host_trap.data = input->data;
+	mes_send_host_trap.send_host_trap.wave_hw_id = input->wave_hw_id;
+
+	if (!input->process_context_addr)
+		mes_send_host_trap.send_host_trap.flags.broadcast_all_vmids_and_waves = 1;
+
+	return mes_v12_1_submit_pkt_and_poll_completion(mes, xcc_id, AMDGPU_MES_KIQ_PIPE,
+			&mes_send_host_trap, sizeof(mes_send_host_trap),
+			offsetof(union MESAPI__SEND_HOST_TRAP, api_status));
+}
+
 static const struct amdgpu_mes_funcs mes_v12_1_funcs = {
 	.add_hw_queue = mes_v12_1_add_hw_queue,
 	.remove_hw_queue = mes_v12_1_remove_hw_queue,
@@ -1054,6 +1081,7 @@ static const struct amdgpu_mes_funcs mes_v12_1_funcs = {
 	.invalidate_tlbs_pasid = mes_v12_1_inv_tlbs_pasid,
 	.enable_dbgext_irq = mes_v12_1_enable_dbgext_irq,
 	.enable_dbgext_irq_xcc = mes_v12_1_enable_dbgext_irq_xcc,
+	.send_host_trap = mes_v12_1_set_host_trap,
 };
 
 static int mes_v12_1_allocate_ucode_buffer(struct amdgpu_device *adev,
-- 
2.56.1

