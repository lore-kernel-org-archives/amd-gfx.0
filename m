Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B851C606A698
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1MkYqKwd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5652A10F4B9;
	Mon,  7 Dec 2026 16:56:54 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012042.outbound.protection.outlook.com [52.101.53.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FBC510F4B9
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:56:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LbHF8cmtfNkbIv5NtCWTCKkF4BxJctqtQYqjMpecKdydEIhpK7iKAO2DAuQY12JeLVO3OqMzf18Ge5MWgYg879ywvLrbfSbpRlTO+mVsIZubE6jIMmap0im2G+NGwUiylQpraPfl6l88/BaoY6cUs1h6Vm3zrKiqTOmT7R4fnw9L3zE7o9GNK9vTUGDfosf539xTxw3uvcX1DJN+GGx5gZI7TeCXZhdqml3DLke2aeTKLhcZDosNIGJ7VCpLYhcYF0ocm5inzL0Ms+Bi1Q1NZaibkKXfGF/I0kCBeEnHTcNVcNHiJKk0Fp+nB3ex5OfTFoLG2hjeb1QNCBi/1727Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0NFwk5fmy6Jj0t3AZmnjrvhaPHNLrxHjovTi97OT2VA=;
 b=XwGKKw6JEV79BGx+SQZevBsqp5RKOpKA3eakkcawySD41nGSEMgA9cVrs/g7849nSvncqIkLzWBBdXYuMqlTUK2Qipq1f4FZUWKhSkIKB6pd7Ihqi3LInumqrPCvyBt5blpL5D/Wa0mSWxMkHLT7L6LFcZpKTSuuOA2HfbwhW9fwtVGskL6k8JnZJvrVaEwIrIxV8FE5CRU9zLOOf7QNvrAPZ/QIvvOFdRIx08raJX3aVOmpJEdRAig/vhLK+tpfKn/Xc+ZIh5xaRuRuAY3aFJFOp6+IalyMH2teYDwY9H42Ev1gsQ8AExCUMXA0IENuG9SCWkalD6rFsW2jsfBWKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0NFwk5fmy6Jj0t3AZmnjrvhaPHNLrxHjovTi97OT2VA=;
 b=1MkYqKwdJEsS+7yQdevAhZXrlGotxN8f0PX1HCD7JT10RbifhfrdIErnfGLWMcIH2P3pX2hJVAFDbTA2uJIkEuOLkxJgSvAZ3uE7h3YqxuaLnPc7Cw1Qyv22xiNzSbLg8ijRDWyk/e8uh87xnOQT3Ja7r9nnnlzOgqP8C2+mK6U=
Received: from CYZPR17CA0004.namprd17.prod.outlook.com (2603:10b6:930:8c::19)
 by SN7PR12MB6814.namprd12.prod.outlook.com (2603:10b6:806:266::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 16:54:36 +0000
Received: from CY5PEPF00000E78.namprd02.prod.outlook.com
 (2603:10b6:930:8c:cafe::8d) by CYZPR17CA0004.outlook.office365.com
 (2603:10b6:930:8c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 16:54:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E78.mail.protection.outlook.com (10.167.247.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 16:54:35 +0000
Received: from mukjoshi-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:54:34 -0600
From: Mukul Joshi <mukul.joshi@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Felix.Kuehling@amd.com>, <Harish.Kasiviswanathan@amd.com>,
 <philip.yang@amd.com>, Mukul Joshi <mukul.joshi@amd.com>
Subject: [PATCHv3] drm/amdgpu: reject UALink imports from peers outside the
 vPod
Date: Mon, 7 Dec 2026 11:53:45 -0500
Message-ID: <20261207165420.1108008-1-mukul.joshi@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E78:EE_|SN7PR12MB6814:EE_
X-MS-Office365-Filtering-Correlation-Id: f0178fc3-90ed-4ad0-2cd5-08df5482c609
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|82310400026|1800799024|261009223027099003|10067099003|56012099006|261021121427099003|261102130727099003|261022075727099003|261026121527099003|261102123227099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: KnZA2JwfS5D4a5kga9SMkmh57yDsZu+uWF9sNDNWk+hddjPZgmTn1h9V6IHAv0rqReM8lWlUCP30bxXA6KYkDMuSuKtO+VNwEOUsL8lFRo01KylVOl/NZVeJEBAJS9IEoBAHUmBgeaCzWjFIFpQM9m3I+fY9XBX/zZkZR3mLpSig831zj1qpSPGwYTJgLo9j408Yn/d2hDRccIjuJtTSv3lXRrRVtS7Dk9nAtVRhOYSDT/WhmUdykh4SDZL+M6Egw45Exac6v8wkWyoReKlLJdAybZUyE3uCdZoCojxJXH5QnqupYFSMG+fefjIIqglipmOsSGT0+Ip4s/0+mVbYkXLSQPEEv0fdD82Q8cfjLbGwsLAdeSAIevxRcPBIdHWUdyYet6yDXpJ74dSwl9c2h0yAWHMzKOSrO/oopwnAD0z22g7uLLNECn8SmBXnfpWcGvMmgYSYPX4m795mc6IM7LYR0j1na4MqdoWXMBBx+e9e8zXeb3FV2QTTxqiRmbDZiXog/5b3XP/jiIIFGR5FF5LTR0nDrtIJPvYTnva+E+z3PKqyACtiiRlu3dt7LQtR+3IuDKwIvd/gUyU4umavUmhvUReDPKKg8SXyCUtnyzphGNEqy9pv1AVaHMoIYjHLfGcqNXIKdkm2H1yc35uJp0VWCmPT18ZcmZpz2XPEiE92Ca59XQisWTTbQlu6YwqwaokaY8ydfGPJltakvayz0Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(261009223027099003)(10067099003)(56012099006)(261021121427099003)(261102130727099003)(261022075727099003)(261026121527099003)(261102123227099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MEITEcQYxl/3hfUpi5SuO4tNozxOOsV1onocLYP1qDk8UDSXEH3WRIeUiXytzXL0D/bV5BaLhYE9vebM63/EGd4l9QERiTlvPGObW+UUsvYP1ovoy3bDV6QO4ED62pW8zu3/1bIZgA1gtVv6qjReE5rx9Dydx7PdJhUvRsdABV9teF0TXYtBeCxwgrL+WJfgz0sSOWE4PW6lxihDtI5xDhP672yzbRWMRWsJv/DzmhNLAU/MeAahFy6miGO68+vKbhaUQAJfdbvoGjYyXBRNStOM1jMwXbPwYGDwJy0S1qWRYWVDN4s1K6lCvHRTQbwonMqSM8RHndm857KrtFU57dd9IeYJ1uooFb9PxP+XvLo3rk6R/i2UMkdDkMruNwQZHKMlxZw8Y9Fblpt3zPO7NE4mLGm3pl7NvTDY/kR3z1qiRq1HNCZdtEA4lG20Kvh3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:54:35.3988 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f0178fc3-90ed-4ad0-2cd5-08df5482c609
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E78.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6814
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

remote->peer[] is only set up for active vPod members, but the import
ioctl only range-checks the exporter's accelerator id. An unused id
makes connection setup run on a zeroed peer: an uninitialized mutex
and scheduler entity, and GPU address 0.

Reject such ids in the import ioctl.

Fixes: 8c583a03f24c ("drm/amdgpu: Implement UALink handle import ioctl")
Fixes: aa574f2570d6 ("drm/amdgpu: Resync UALink ring wptr after reboot")
Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
---
v1->v2:
- Add the Fixes tag.
v2-v3:
- Drop redundant checks.

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 942292c40dce..f3fad3fd4714 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -58,6 +58,8 @@ static void amdgpu_ualink_reset_peer_rings(struct amdgpu_device *adev,
 					   u32 remote_accel_id);
 static int amdgpu_ualink_ring_resync_ptrs(struct amdgpu_device *adev,
 					  u32 remote_accel_id);
+static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
+					 u32 accel_id);
 
 #define STRIP_NPA(addr)						\
 	(((u64)(addr) & ~AMDGPU_UALINK_NPA_ADDR_GPUID_MASK))
@@ -3899,6 +3901,13 @@ int amdgpu_ualink_import_handle(struct drm_device *dev,
 		return amdgpu_ualink_local_import(adev, remote_acc_id,
 						  &handle, fd_out);
 
+	if (!amdgpu_ualink_peer_is_set_up(adev, remote_acc_id)) {
+		dev_dbg(adev->dev,
+			"IMPORT: remote AccId:%u is not in the vPod\n",
+			remote_acc_id);
+		return -EINVAL;
+	}
+
 	xa_lock(&adev->ualink.imp_xa);
 	imp_xa_node = xa_load(&adev->ualink.imp_xa, handle.handle_lo);
 
@@ -4506,6 +4515,18 @@ static inline enum amdgpu_ualink_addr_mode ualink_addr_mode(struct amdgpu_device
 	return adev->ualink.info->vpod.addr_mode;
 }
 
+/*
+ * remote->peer[] (lock, scheduler entity, ring addresses and sizes) is only
+ * set up for members of the activation-time snapshot.
+ */
+static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
+					 u32 accel_id)
+{
+	struct amdgpu_ualink_remote *remote = to_remote(adev);
+
+	return remote && test_bit(accel_id, remote->active_accel_bits);
+}
+
 /*
  * address mode and NPA address for ring wptr, rptr, wb status, wb data
  *
-- 
2.56.0

