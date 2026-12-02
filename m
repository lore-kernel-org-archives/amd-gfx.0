Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D286606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YjH/Gyu/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E66D2112372;
	Wed,  2 Dec 2026 15:52:18 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013065.outbound.protection.outlook.com
 [40.93.196.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48403112372
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HJKKD8lcg4WTMzQQj4CxHqMosgelE0T9GSb0VesinPRb/yFCU9bICHVTbC/Y544WCy3nkFuiIx5RtbzuT6QW9GDpAy1heWlMMSuMNNWsKx2eYWwi2tfTzRXlEC28OUEkx7Gp62wG2fAlifZuSz49tTY5MPBqFhJI/aS9Q8V3bdBUA0exXgc3s2rlRasGJ3Zry1qPPhPk89yi96eaA5EGYKE/aVBmFDnB57waC9UOCot9DK+q0wYzmBn+VuZAWzWBDJfORHJwwWGDlcwLREju42CE4za/MqChEpBH75JEUxHjhtYJvlOcPYIMBQOF+zINYWgJWDRulJTrY9eADp/NIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4G3Jsq4xhEW5peLBDnMGLul1hV2LS+fe+THy9pn8jig=;
 b=FpVlEzfkjk4ehJvA1H4/3NbyXX8hpZMf/cDJvXCtZBLY2093/mnJv/RH3Zn3odRVJ5AqcCakBDUzXMsxdMscQ7MKlclMpcY6EFllxsHMuKPyJaz+HLW11OSw0wO1lqFTOJrf2r08lbeXWLlMD2s71u9Zfn2Dn184y1kEC0IP6Q/RAgQCHxhYUJ0wPAlg3Fw4oIAVJ1ZQlOD9DtHIsjqh1BfFZRT7lU1dZJRyhMqc3Qxb313l4mDUSoVpaloG4qLuZxRUE3bnfzPwCkep4psgKeSbkLlm/6jBrz/xj0b9zihXIifXnpMDEBOcVGUJecXJudhsg+q1L6nLeSDhVkBhIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4G3Jsq4xhEW5peLBDnMGLul1hV2LS+fe+THy9pn8jig=;
 b=YjH/Gyu/3aIWoO9ifpdxMilb5dwx3YfyibeYkD2tn4ZFLBaSa/29wAiW5g8jy6ofKB75BIXOBFdu8vmi/UBIielFSlPlBhxG8hzn+GEu38f7e/zowY9Z2e8hM58dOBeCtL66aWzNb/YSwqphXUyFp1VQ/FK3IL+/GqjqxnfNbKQ=
Received: from BY5PR03CA0029.namprd03.prod.outlook.com (2603:10b6:a03:1e0::39)
 by CY8PR12MB7731.namprd12.prod.outlook.com (2603:10b6:930:86::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 15:52:07 +0000
Received: from SJ1PEPF00002310.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::55) by BY5PR03CA0029.outlook.office365.com
 (2603:10b6:a03:1e0::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 15:52:04 +0000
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
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:04 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:03 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:03 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:02 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Yogesh Mohan Marimuthu
 <yogesh.mohanmarimuthu@amd.com>
Subject: [PATCH 04/11] drm/amdgpu/mes11: add support for setting gang submit
Date: Wed, 2 Dec 2026 10:51:30 -0500
Message-ID: <20261202155137.1102730-4-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002310:EE_|CY8PR12MB7731:EE_
X-MS-Office365-Filtering-Correlation-Id: 0909fa64-900e-46c0-4cef-08df508c367a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261022105027099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: reddT7SFfUo9t6tDG7E8CbIvc87SGIBI8ZtgFoqV7hGRlsuAOD56e745mZQPE9mRV3EXanpFt1ea/YiUwK0Jqb74X/DSTuOh+QBGyxNxAvxB5XD+nOXyPmuHOSMvctzjTbnM7qxy366aWT9q0b8H97/X/6AyxBzLEXnrgBrdKMDnHQB9OXyxcGunjy71rN8Kva3K22Xo6zgbwpai7YWEyQBbvNZWcXZi03kU0az+FhgrvUBXlpXQJglJNNvcGLBJw0BwNSgwekITk5kpCn2bIsKUOYeH/B2/SAQdyjSd9qvx1ozAeUmcMo94Ug8jo7u8DPJ8oewsLrmCv5Td2vo6jdTehuiCf7touk9THpDQgQCIExqVeoPttF5blH2VOlDLmhsuRA35ZJ3Rmovvh22qL8d2qGuinLayvqZ83bCZV8Cmb1cqv6nPXk/AKc2fOiKaTz4NoPFjOPrifEcntty8GRaVxMu3P5E5UVOE5AlwXBhCUu/1Gzi2quAovxJnakhzvWFC/pqBbm8WY4lnnxlRQTwPvBrbvNNT+wq9plI6Q9jDiaoigL00lC49tcGEY1dzAHSGGhjv9u8HQp/X8+sC8DxtZBwsz+N9D8Gcf51H9B0qiIwOqnByKYzFVz+rDyWUR6hf00Rqsrm0hexQbNJ5rOwEWfA3GmSNCS9YysokyazSclC3Bg7RSmnMdvX8KfKgzMb+EO0vfE4Xo0tI+S4a0w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LsiVaqXXW2e5i1XvqDi+TsBi8DOixfUQSENv9goFtDXHymicFUnfPcU8d/InGdPkTi7Bz+yf4CGWgGsNS5F/vaRwRPyHEOJKJ3V7EpylHZ3DGTduTTxVcI4VzUX4BUGFSYS3GbZkOadMIfZg/4N2jS8NPF5R0T7h3b20z4D1hqVfbwhVragulBMqH5p6Qy2lMnB3g5g/wE3V79F1NuYYGddPh49HM3YkFyFvGxMo2TKCOZ0XpGRCD/OUQ/nynIJBhWyhybBvYhXeAotU8PFmKv6wLUJKHrWEk7bryvWi1OY0D9DLNCcbdxQqjdQ0nat8n+PPfwRAc1eYINHBavPnJ4XuXP+oqfCKUs/X7CLh7QlEv0GHlOuHKziaj1K7cdbuFxfmSy+siV0y8XXwHgfRNI7cNbk5oeD4Eb5ngLUbrqD14kG73iBEALaMDM/QKmkV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:04.8856 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0909fa64-900e-46c0-4cef-08df508c367a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002310.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7731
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
v3: handle array indices
v3: leader/follower rename

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
index b9a3652496a5e..8540d3409589a 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
@@ -1285,6 +1285,31 @@ static int mes_v11_0_enable_dbgext_irq(struct amdgpu_mes *mes, bool enable)
 	return 0;
 }
 
+static int mes_v11_0_set_gang_submit(struct amdgpu_mes *mes,
+				     struct mes_set_gang_submit_input *input)
+{
+	union MESAPI__SET_GANG_SUBMIT mes_gang_submit_pkt;
+
+	memset(&mes_gang_submit_pkt, 0, sizeof(mes_gang_submit_pkt));
+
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
+	return mes_v11_0_submit_pkt_and_poll_completion(mes,
+			&mes_gang_submit_pkt, sizeof(mes_gang_submit_pkt),
+			offsetof(union MESAPI__SET_GANG_SUBMIT, api_status));
+}
+
 static const struct amdgpu_mes_funcs mes_v11_0_funcs = {
 	.add_hw_queue = mes_v11_0_add_hw_queue,
 	.remove_hw_queue = mes_v11_0_remove_hw_queue,
@@ -1296,6 +1321,7 @@ static const struct amdgpu_mes_funcs mes_v11_0_funcs = {
 	.enable_dbgext_irq = mes_v11_0_enable_dbgext_irq,
 	.reset_hw_queue = mes_v11_0_reset_hw_queue,
 	.detect_and_reset_hung_queues = mes_v11_0_detect_and_reset_hung_queues,
+	.set_gang_submit = mes_v11_0_set_gang_submit,
 };
 
 static int mes_v11_0_allocate_ucode_buffer(struct amdgpu_device *adev,
-- 
2.56.1

