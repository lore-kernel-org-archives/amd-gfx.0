Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36064606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xhhBA1BL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF9AA10F037;
	Mon, 30 Nov 2026 13:32:33 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011015.outbound.protection.outlook.com [52.101.62.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D40E010F021
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:32:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jHwlzZ4FwsjF5RuJOhbeWivQgcORxmNIlqIFo7SJMIuGxsN9pv+VsZjc5TlX701DXDok/G77dXB5m3ZXJbfup2JIlGn2qmuVjg/LnkOkdKkEamGMCmpDeMhS6lUPatqqmZDs6TgcLRuFVVCH/1BFZiw6OFih25GotSyHBvxc4SckqCvUAbR3aDBWTBWhHnlOyg8KCwiIu/tKqTxyJ67jW5XySgczvjtk5fsXgloFwyYoKOrGDMYGLtHu+mFHDBrWU0PWXRf5LVrWMLknItf8JRHFVSzbD9ODSHExn4yH0H+FTrbJVXfWfmAuGiTQjpdXqpQjHal36UpNjx1fXnl9hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gV6BWBJqUtsX9aC6M2hHt6BFHemwk4vZ3g1jyYmV7+M=;
 b=JuNVSuFjsIGKXCQfYquB9koXHhPu9pQe5gI9N/xA8EdSjNL8j8hKXRBPoHxsOucF2TKmz15UCpKUadJ0c7sMwGmCK0eJiiLnrLcaXxGT1/eJusPuQ77T+aU68TaA2Vouy6exxWPatos0tskQl+UAfyK/N8Hehc1coD248CFcBi2J6O1guL73HA8yyo8AdvwEVerUcUpepD8vTeFTfHkuo524pQiq4MVjHtvQUSvKBnUwh9PMgJz+ATJiSLOqK1DLx5yLrFAmNCJwYtjhj4P9asDP5AukrawEJOU5TH4Iwun98v7dZz6jLb36+rhcLFDVPkvcoeF0VyBW4UJFYJUk1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gV6BWBJqUtsX9aC6M2hHt6BFHemwk4vZ3g1jyYmV7+M=;
 b=xhhBA1BLbaaa7/GbkS0xnQ//hPfX7BKbTQ+LrmnKMkucLKNowdC7WtzXE/gwzRAY9LXOz+2O1q988kuRUwqR7B1pEidWAXIAWeDQJIosdgba2/fcGWLzglC1eewL+DncBP/cuUgT8lvfaoaXvwx7slsWNoGuoNhUEe1o0VxjPuk=
Received: from SJ0PR03CA0352.namprd03.prod.outlook.com (2603:10b6:a03:39c::27)
 by SA1PR12MB7441.namprd12.prod.outlook.com (2603:10b6:806:2b9::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:31:32 +0000
Received: from SJ5PEPF00000209.namprd05.prod.outlook.com
 (2603:10b6:a03:39c:cafe::6a) by SJ0PR03CA0352.outlook.office365.com
 (2603:10b6:a03:39c::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000209.mail.protection.outlook.com (10.167.244.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:32 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:31 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 03/28] drm/amdgpu: implement send_host_trap backend for
 gfx_v12_0
Date: Mon, 30 Nov 2026 08:30:52 -0500
Message-ID: <20261130133117.3281156-4-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000209:EE_|SA1PR12MB7441:EE_
X-MS-Office365-Filtering-Correlation-Id: c3307536-e9f2-4694-429a-08df4ee63f93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 4VQa1xilgP9/2zX396ETwO0G0afhXdlaeUrvdM+zEiM6toYHrDR/E91wUjkiDSR3sqpaSFiYuLb3/bIAQ+WNHvImSwoIJJ4OpVmadPsG74IHLFwg2kb6oP3BZXkm2rtOWIzoLkXJ0nWJoUBwy1LH0DlUUxmFt13wAdNFs40YsnBG0wmO3o6V1cv21rt8yY2tKdve6WMLyjggI/6RAh7Z53uFr91UJ75uTGjCqhnC+KDEXv9tGV8UeRFcA63p8LFaRuCOdExylRQvmr2C9SDIU9fPApT/mwa8lfVHTcAAgt5M+0gN0UHW2P6otH7LcKUUMKrHD7wWgk5dztHveqjQn7k2np/9Ftyqxujdhlm+Uj8hDTJJQHYD9yDCgNA4JkgmC43usNB+9X0R9teTFCfNcaD1INXgvErKp+yMoLtcrlGziSQsE5lrSJ2WiM2+gXJbCVK0m8cx/wRxZOm3X64Ab48BZvO7NcHGeC4HeKpWXyBwwI1ueXqon1c2vUP4/vB287SXe+0jRvsPGTPhIM7HISJrZlOiGIQ7i/3kS2jGzSSEXTjVcwuDygo6M13RxprQV9VZHkvmyAQr9kHgCR7ziquaqiiskCP+qR+mybQCd05b2cojHXHNJ9yiZZZU90efhvIc7ehATNGw6xGc+Ow2XmWoDbaKEIsSwjlGsTiVYkhCm9KmI5mQTAhbx6fbTJC3h+g/yoM02viwoOk9jMPNzA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xuDwo1Gyhc/GPVfRvH4KzG+x6dGjBv9Eaz914Ybx+RyHcTOQsv+WWtbb4BJmng6F4SydUQE5M5MiX02Tchub1y6izSmAjhp7iyUIEAswjujiZuEcn+NaXUdCP0TaF0dC4b8yKPCPe9MQ5Boy1LXS6XtqyV0wZQ1HxrGNBGCjA0dzLJEh+cgiEF/O7r1hN4Q0AJu4Jm6XGpX8KdeKcd366UkMjeKxgjEEH7DLUbFMjFjsczwsBSuYucDMEBI28LaTGvwTVua5nFaoX1CjVPVm+DIxsmMBJkHK9ZvajMw1+9TNI9rPu0CLfK3IQo5yjLpe2nHD+CbdnemYEOf0odYbEORrtq7ngYAViN8HDM0ZqoEVZQ3aWKa6a3+/2nFbwDJjOjoKfzTZPucwVVW2ntyWs2bC1Sf8PkzoPceAUWQWQIYuNHmjlfKUpFL2eJgHOxxO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:32.5253 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c3307536-e9f2-4694-429a-08df4ee63f93
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000209.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7441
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

On GFX12.0, host traps for PC sampling must be issued through MES
rather than by directly writing SQ_CMD, because MES has exclusive
ownership of the scheduler context. The new function populates a
MESAPI__SEND_HOST_TRAP packet with the target process context address
and SQ_CMD fields (cmd, mode, data, wave_hw_id), then submits it via
the KIQ pipe using mes_v12_0_submit_pkt_and_poll_completion().

When process_context_addr is 0, the broadcast_all_vmids_and_waves flag
is set so the firmware delivers the trap to all active VMIDs and waves.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Reviewed-by: Shaoyun Liu <Shaoyun.Liu@amd.com>
Reviewed-by: Vladimir Indic <Vladimir.Indic@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
index 988e05823d2d..73c8fb7d687a 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -1355,6 +1355,32 @@ static int mes_v12_0_enable_dbgext_irq(struct amdgpu_mes *mes, bool enable)
 	return 0;
 }
 
+static int mes_v12_0_set_host_trap(struct amdgpu_mes *mes,
+				    struct mes_set_host_trap_input *input)
+{
+	union MESAPI__SEND_HOST_TRAP mes_send_host_trap;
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
+	return mes_v12_0_submit_pkt_and_poll_completion(mes, AMDGPU_MES_KIQ_PIPE,
+			&mes_send_host_trap, sizeof(mes_send_host_trap),
+			offsetof(union MESAPI__SEND_HOST_TRAP, api_status));
+}
+
 static const struct amdgpu_mes_funcs mes_v12_0_funcs = {
 	.add_hw_queue = mes_v12_0_add_hw_queue,
 	.remove_hw_queue = mes_v12_0_remove_hw_queue,
@@ -1365,6 +1391,7 @@ static const struct amdgpu_mes_funcs mes_v12_0_funcs = {
 	.misc_op = mes_v12_0_misc_op,
 	.reset_hw_queue = mes_v12_0_reset_hw_queue,
 	.invalidate_tlbs_pasid = mes_v12_0_inv_tlbs_pasid,
+	.send_host_trap = mes_v12_0_set_host_trap,
 	.detect_and_reset_hung_queues = mes_v12_0_detect_and_reset_hung_queues,
 	.enable_dbgext_irq = mes_v12_0_enable_dbgext_irq,
 };
-- 
2.56.1

