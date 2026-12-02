Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12510606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HOoGirfI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A388C11237C;
	Wed,  2 Dec 2026 15:52:32 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012031.outbound.protection.outlook.com
 [40.93.195.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32E3511237C
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kZtoiGxsal7V0IAplqBclFjNOlZfsuWWl6FyH+x/9TWvgqgDJ5Q7H1h8dZIDZVSbMP2x1QtISzfgWl1h1pB450cbW7QI9shs+m3MoAr09LfL2P1bg8oept0F4rTO+SO1GjOZwcYTcCO+zCB2mDkLZCquSBaCrC4Gdf3eNXDVmLyVsFAF+M5/k8PHSAlbSSEkPxf2S/c4b3zV79jiD66mjdVzODF4aNWI+TYcsM0i2x7Ea1xQsbh3LVk/0nvpmYRPjtQdjMgxyWOKaq/C52hz5ns/j6ena12LCkyIL5I4bErOFg+U+0FEwPvlk1598odKZxGRQqp9QtBqK2b03GHtLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KWxNg9Ne4n4ncsfrLtESnhSHnq1CQ0+xgYGemiTBo4A=;
 b=hjkVWIZo7WuOIWbrNk3h4prn6TxrTT7dJKdLPeOYbPzW0ujhE7/4Gdr4cwRXOs7jolj/AJv8+0ApZ+qGJehcbIpaTmhAeUBLoZ5rN7RCPVRScofTfOIGZC/fHcPNXi8DJEmkOb3ZtTTiY76Tygll4xX3zEnoaPQ36SiMMu9eFEXwjKZhZZJnM/yup0K3MUcJhxL9FHrS0lA31s0QX6HrNmUYEB0J1y3NbMtxVZVmB8iShG/prd9DnD/9v3vFfw1VwPiEjKWWL1yjL/Nt92I3ORKyZ9MTHdwggmS3HMtaBF2dvLHqMs/bD1DzMtkNS0Z1QWBOkUi679K27iql/zTCdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KWxNg9Ne4n4ncsfrLtESnhSHnq1CQ0+xgYGemiTBo4A=;
 b=HOoGirfI6PvludVHjB0N1jPfxZFWNeMt1ceqhF14lthLIU05Jyf5/VPQGTNUQAUuPZMk92GGfUEYuYTT3EVBQhMCgITtzK/0z3AdMH0qyDszVYN72jTC7OvLNigwJboGp9obX1ELmqFBjfIdeALoTIKVpma0oGcTtH6pcdPDm3k=
Received: from BY5PR03CA0011.namprd03.prod.outlook.com (2603:10b6:a03:1e0::21)
 by SA3PR12MB9198.namprd12.prod.outlook.com (2603:10b6:806:39f::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:52:17 +0000
Received: from SJ1PEPF00002310.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::a7) by BY5PR03CA0011.outlook.office365.com
 (2603:10b6:a03:1e0::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:52:14 +0000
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
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:13 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:05 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:05 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Yogesh Mohan Marimuthu
 <yogesh.mohanmarimuthu@amd.com>
Subject: [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gangs
Date: Wed, 2 Dec 2026 10:51:35 -0500
Message-ID: <20261202155137.1102730-9-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002310:EE_|SA3PR12MB9198:EE_
X-MS-Office365-Filtering-Correlation-Id: aca4cbfb-c8e8-4db7-88c2-08df508c3bf0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|22082099003|18002099003|3023799007|56012099006|261022105027099003|11063799006|10067099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: DdhbtpDzlA1Zx2K9lXDMtvmnH2gI7BeU11mXW/VVZkC9t3kqmesOAFMDsZ0P80VLlPqM8+DMy20FSVHH0E496EeGGQJsJURB96HXPN1+WHjEZfHiI2TWh51crBQ5mR+KIM9dQmGYHZ+oqK+6loSybu8gUAw7zw6cW/ou4JMZljDG/ESoNTFFhOOFW5EYyURcJUrteLYPnACsguX0/Rhck9V4mW2MNKUN+AhdFiNhCpHUMvhgtfOPwx65UdWjD1V8r9mZRPrBkeOvBjCZ9LtcoC14zcL7He2X6KFmeGNiI0S6hR0T0UkGeFElVPE3nhRXMs4ESyyGlrBfpWFX799B6MzjWECmSHcwn3rC2DO81WHTDBY33YOQxkJQf8YWyaM1TM/h2mkK+KLVPkPW8C+mPe2JZH/xHr82sVvfDuVtlKrpmXe81Ij3cE735G2kjK7tXYoElo/jZqNJd+OGzQDfsr8AoEk4OfakwMvHVfuXxo4kU1xBrfyPFnwIQmDWi0DMSfFBvwSK4dgx+Md06+KcOO4TFD9J6tj5J28IGJ/xU2E+aSjUmvXAhfB4rbhus5LtxbOsQkntjdeSpHbINoVIH+V3FF6YJ/yZqrfpdiD4AyKrZsw+/+1csXaSI4533Ysoj1Vbmb0Dvn4hFvZMay6Ydt+mxdF8NdHoPJLAOB9NFMGZZXTXRkcyKNvXFqmfbdoS47x5IJhdgcfQbbjiBDt6gw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(22082099003)(18002099003)(3023799007)(56012099006)(261022105027099003)(11063799006)(10067099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SqebExZbtVNziZ8BP4l1DaQr4Mii36iQNqIjv4vIYP6g6/jKRnLIj0XAgOScxooJ5KCYEA0ZEhTGS14jgrywxgPPAFhkzsxVYtw3wca9ZzbJf978fShXXxTZCJRGRPpqnQ0dmPbOuc7LYsgu0f3N6Uqa6Fagj1irkzM6SvhzId21s+j6eQ01c85av6HnG7WkGMkaOw5BFERWOweCdEa6pd3IRGJvRhdx14sp61xwXfTpN38HHAz6LoNazACenOokDXUy+9t9VaSBiwHjKbh9nxS1PldNYL+pIEgjoi09FtTCUrQgVc4CLnEYrh47aFBstr03fTtzdOmgdFm8v1D0N2+Xfljf18/G+Okl43rJxQM2dCo8MXbleX3NTtr+pfg4kAXw2EAxc24C2/jgNyIhLCo+02NHMxVrxYBwY4n/3l9I9AieR/usLMzX34VOYt4Q
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:13.9906 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aca4cbfb-c8e8-4db7-88c2-08df508c3bf0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002310.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9198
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

Queues in a gang will schedule together.

v2: leader/follower rename

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 include/uapi/drm/amdgpu_drm.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 2379618f5df1f..b805b05e9e45e 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -340,6 +340,7 @@ union drm_amdgpu_ctx {
 /* user queue IOCTL operations */
 #define AMDGPU_USERQ_OP_CREATE	1
 #define AMDGPU_USERQ_OP_FREE	2
+#define AMDGPU_USERQ_OP_CREATE_GANG	3
 
 /* queue priority levels */
 /* low < normal low < normal high < high */
@@ -422,6 +423,15 @@ struct drm_amdgpu_userq_in {
 	__u64 mqd_size;
 };
 
+struct drm_amdgpu_userq_in_create_gang {
+	/** AMDGPU_USERQ_OP_* */
+	__u32	op;
+	__u32	pad;
+	/** Queue ids passed for operation USERQ_OP_CREATE_GANG */
+	__u32	leader_queue_id;
+	__u32	follower_queue_id;
+};
+
 /* The structure to carry output of userqueue ops */
 struct drm_amdgpu_userq_out {
 	/**
@@ -435,6 +445,7 @@ struct drm_amdgpu_userq_out {
 
 union drm_amdgpu_userq {
 	struct drm_amdgpu_userq_in in;
+	struct drm_amdgpu_userq_in_create_gang in_cg;
 	struct drm_amdgpu_userq_out out;
 };
 
-- 
2.56.1

