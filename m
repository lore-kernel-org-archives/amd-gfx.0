Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5037C606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RiJC/Lvl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68DBC10F027;
	Mon, 30 Nov 2026 13:32:10 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010029.outbound.protection.outlook.com [52.101.56.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6929C10F00C
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v34yWsFMOMlQdkrbxdB/iSvoOY2AkbUGDekXBf7M1y2NjAWed33AsSkaCBZHp4bPHzZU0rouqdl4peyPrDVNTnVtlQDWt5OfupZlSYInv9yrXMi/lMZoBcdq980pxbrhOpNHhdyHjAbVAp5i49tcLOr6cSAHXpSxtfiyAwO0Xo7yYmm7WAU91CwBZ1LPVobXfTC19T8oErYDrq2zTmolrtpzLktpMFcNdMm/WR8nkbDpCEWEpzxySwqh1QPUrd8DFQ6oCp17Ttx78rBdXBZGPd6fG7sOPxSpfLAQhaiU6aTOTuRlGqdVlZgoepGMUppxFcwGJOCD7E8OyPss7lovBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VmQb/9iiP1YURr9NfEpKBjK6/a+2jo4XpB16hL6Xlaw=;
 b=fi7TZ5HWoB816eUq43Vp6MXzNBCimIneAlCVJj+xvU6cdbHD0+A1r+aRRT/DDsms8AzE7V85zxa6OaU7e+99DlZFuG7FxPqhqg4UAeTya1KHUMyoGcBxkHrhB+WmYu9HTG7Nq+Sda/w+Gf1uFWo78z0iZoxpdacWSCEmE1sXBA7QQtWYxnYEacnddG6wrYj/hwre5peyaPYKXgs/L6uA5XLbtWPOZ36vz6i6HdzGYcWsDK6NxdgdjJQ23xI21El0czK3NoT29X9FcqjP5DeZpvc08oqbCsEcoOE1a0Xy9wuticBLNJbaoFx3c+JLrgyVsOuf68okH/Ro+sTntJ2Mvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VmQb/9iiP1YURr9NfEpKBjK6/a+2jo4XpB16hL6Xlaw=;
 b=RiJC/LvleZrOuqu6iXKQDgrKMkRisAgLeUVJWuWpU0/m3OtHFulHM9Eg03ve2cYg5hoPkrm1ygOG8B6VLxT97mk7QegkSmDnaNRYBbtSP2FWy1WsYtqZhgDt9ranCYKVArBYwtsrmSD4GSc4E1uYOw4KBENckFANz+WeKrhJUb4=
Received: from MW4PR03CA0057.namprd03.prod.outlook.com (2603:10b6:303:8e::32)
 by SN7PR12MB8132.namprd12.prod.outlook.com (2603:10b6:806:321::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 13:31:32 +0000
Received: from SJ5PEPF00000203.namprd05.prod.outlook.com
 (2603:10b6:303:8e:cafe::9f) by MW4PR03CA0057.outlook.office365.com
 (2603:10b6:303:8e::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000203.mail.protection.outlook.com (10.167.244.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:31 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:24 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 01/28] drm/amdgpu: add MES v12 firmware API definition for
 SEND_HOST_TRAP
Date: Mon, 30 Nov 2026 08:30:50 -0500
Message-ID: <20261130133117.3281156-2-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000203:EE_|SN7PR12MB8132:EE_
X-MS-Office365-Filtering-Correlation-Id: d36f04b4-d308-416e-edd4-08df4ee63ede
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: p8cXfX5eSawHy12iQ2o3gZr0gncqHAI4NnbjhMFPZubTVlquhl57PiqDfuf5+BG9+GrBTbvmu9rAf3zEk9Z6Phj/uLuA7DbXCS0f7HBIai8/LnJTnc7mbT5mOXZvpZMWpCrYHDHNGdv82/8FIA/XkHZNmSUkECLC6zdJlbn984KN4MnzQnZxJDN30kRu+l44Cd8cTchiKMjeEgnDlYjXlnA38kpDdFns2R7vy5f+md5lf6pC60kwHhCMK51B/a0tEr/2WyPF4mJlRoAYl94Asm7PZ5OvED2F+mtbFiVdVACuDnmV3ldy5knJeIhPTQdNPBT7/UvqhTTkC8jUKAuLbhLNPAPdGAEnOca+z9IDmph7h2hZ3pJucxd+kKE3lG0u/+saQ4rhoJC5Ui5JlrmUoBxftuMosnt45V4gVJBMw5SUNDgLEAyq90IFGYGVXOIA0xrc6lhC3HlzOPsF2CL7VIOQmnbPmk65VoNl7v0U1nj5Jx3IGDgebst3m+eZNHpw0nwiN5R93l+lw8X/BDHQCyUHcS0posT55fAhZ4BQ1aySoMHcxfkb1QI9r3F8AdATubhYnlzh6SbaigorI3N7O1Os4wM/m8pyaBzzHuAFmobZOMWajlKo9WYGiFCZ4qGaro/Oov9BViF1riFoeTh+BFqgqFKzf4XGVYKuxzlnRYrCjXa/yaHCZdxCVr8AAx3fJo80hOu6ld9h0shAj2ACfg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1ooA6OP5iGYLPyYPK6ix3e7CfOsIlt5H4u3iTn8iWEoRD03BoOy/WUM+rUPAVozTHn7n6p0zAkep0K14hXaXuvJYBI1q7tghaRxAsPJ5ROEnZ8hABkQ1Mp/g7H8UJjCGOMqvr1uA1GnkX0yfz4ccfoj4w6BwJXQsmutPzm9A2DNwT6D2J69pOqkHFPGVBV2pBv7MJdY6M8s6wd0Idn+/0kY6aWTvC/b5oN6BJ9u2POmdyZLqVPl2eGEwoekuRUs/Rhalu2P7v4tqC9fQ7L1JQZG6DLR1W8c9rZw8dlZjKZUixqmXT27yXOPy5Yrj+1LqfUf9ujKfBuBrpMel0iOqBNUhoaD8xx1nDIYI1GNtIZamuGXvEtMySDHGT73jTaTwZzTado8zRJkq0INnytCEwiqbyxAJ6L2oj/li5K10gDwSyN0UCeQO5CbGYTIj9vHl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:31.3024 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d36f04b4-d308-416e-edd4-08df4ee63ede
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000203.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8132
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

Extend mes_v12_api_def.h with the firmware-level data structures and
opcode needed to issue a host trap through the MES scheduler on GFX12.

Add MES_SCH_API_SEND_HOST_TRAP (opcode 21) to MES_SCH_API_OPCODE so
that the driver can identify the SEND_HOST_TRAP command in the MES
packet header.

Add struct SEND_HOST_TRAP, the payload carried inside the API frame:
  - process_context_addr: 64-bit GPU PA of the target process context.
    The MES firmware uses this to scope the trap to a specific process.
  - process_context_array_index: index into the firmware's process
    context array, reserved for firmware use.
  - cmd / mode / data: fields mapped directly to SQ_CMD.CMD, SQ_CMD.MODE
    and SQ_CMD.DATA (TrapID) respectively.
  - wave_hw_id: hardware wave ID to target; 0xffffffff broadcasts to all
    waves.
  - flags.broadcast_all_vmids_and_waves: when set (1), the firmware
    ignores process_context_addr and delivers the trap to all VMIDs and
    waves. Cleared (0) to scope the trap to the identified process.
  - flags.debugger_trap: distinguishes a GFX debugger host trap (1) from
    a non-debugger host trap (0) such as PC sampling.

Add union MESAPI__SEND_HOST_TRAP, the full API frame wrapper consisting
of a MES_API_HEADER, a MES_API_STATUS completion field, and the
SEND_HOST_TRAP payload, padded to API_FRAME_SIZE_IN_DWORDS.

-v2: split API definition from implementation
-v3: correct process_context_addr description which should be GPU PA

Signed-off-by: James Zhu <James.Zhu@amd.com>
Reviewed-by: Shaoyun Liu <Shaoyun.Liu@amd.com>
Reviewed-by: Vladimir Indic <Vladimir.Indic@amd.com>
---
 drivers/gpu/drm/amd/include/mes_v12_api_def.h | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/gpu/drm/amd/include/mes_v12_api_def.h b/drivers/gpu/drm/amd/include/mes_v12_api_def.h
index 090c9142674e..88e4c0dbe621 100644
--- a/drivers/gpu/drm/amd/include/mes_v12_api_def.h
+++ b/drivers/gpu/drm/amd/include/mes_v12_api_def.h
@@ -67,6 +67,7 @@ enum MES_SCH_API_OPCODE {
 	MES_SCH_API_SET_GANG_SUBMIT		= 18,
 	MES_SCH_API_SET_HW_RSRC_1               = 19,
 	MES_SCH_API_INV_TLBS                    = 20,
+	MES_SCH_API_SEND_HOST_TRAP              = 21,
 
 	MES_SCH_API_MAX = 0xFF
 };
@@ -976,6 +977,40 @@ union MESAPI__INV_TLBS {
 	uint32_t max_dwords_in_api[API_FRAME_SIZE_IN_DWORDS];
 };
 
+struct SEND_HOST_TRAP {
+	uint64_t process_context_addr;
+	uint32_t process_context_array_index;
+
+	/* Below fields are used to fill in SQ_CMD register */
+	uint32_t cmd;
+	uint32_t mode;
+	uint32_t data;
+	/* 0xffffffff indicates broadcast to all waves */
+	uint32_t wave_hw_id;
+	union {
+		struct {
+			/* 0 = check vmid and wave for a process
+			 * 1 = broadcast to all vmids and waves
+			 */
+			uint32_t broadcast_all_vmids_and_waves : 1;
+			/* 0 = non-gfx debugger host trap; 1 = gfx debugger host trap */
+			uint32_t debugger_trap       : 1;
+			uint32_t reserved            : 30;
+		};
+		uint32_t u32all;
+	} flags;
+};
+
+union MESAPI__SEND_HOST_TRAP {
+	struct {
+		union MES_API_HEADER    header;
+		struct MES_API_STATUS   api_status;
+		struct SEND_HOST_TRAP   send_host_trap;
+	};
+
+	uint32_t max_dwords_in_api[API_FRAME_SIZE_IN_DWORDS];
+};
+
 #pragma pack(pop)
 
 #endif
-- 
2.56.1

