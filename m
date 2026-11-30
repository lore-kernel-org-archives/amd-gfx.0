Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF07606A32C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q7HoVFbM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FBE210F015;
	Mon, 30 Nov 2026 13:32:05 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012028.outbound.protection.outlook.com [52.101.53.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C710710F016
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ga9fRT4oGGe3ptYv1kIH3yad4XTh57p8PAqWq8majLfKtqaldx60VTxe0T/oI9z63cYX0CVSMQ0tBLZq/2UY2GWTSFI9DOb1vfz17DcHCD0eBfsnX7EU5N/9PXEdtC5WhmdrC1nJ8/iSgsRZ75ljtsLZQeFSOCryH/EjHNiNPofow5ozsUS/CAmYckVC8wdZSSTg2ymbMpMeYjEjTf7GbaXtnIGy9uJq6GyaEY9W8REPhC5oBxWhV7D/BI6yE4OEwSFsxcfYuVUXswB0KRc7VW9aPXLnEHPPPFYuLr8NSSR39TiEua5lniXGo7i55gLsUErI1qoy5qw1VK+9iYVytg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ehXK1MxH/1sYr+OWq50Bw13ss1fZjuZJXxapUw9zCfU=;
 b=iCqguR1Pyn4sdjh0oiwwoReozAZvOhRQtBHFy4NrgMvwg4hmoMjkrr9ze7oSEVJ8EpdJIEpgqE8ZJl9+/Rq2fy1wPYJ8oCGuRsErjBABuT8Fl9anFbiOZThAQpbQEipLd93OuZ9drw4deLFqP3jVBOik//vrJxpf9oJ1CoxNujzRmZCwJDbFzwHg5FOU/2NWVguDaOwjR+GSDBW/vlQ0Uj0mxpuO3NdjhGWz9CLtSUsIANZaKp+i6YxV3nCSTARVY2ZjIJYt168Oic+wwqj82/Plzddy9BwXnSvIpDym8DwpAvnqD1dXp34XJ5O/nahjFD1rROrPbuv5qS3fGNCCaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ehXK1MxH/1sYr+OWq50Bw13ss1fZjuZJXxapUw9zCfU=;
 b=q7HoVFbMxOa+3UAeW8/ATl+zXi9WeSc9AlCB60EPcEowZpSLJ6cxQOm9a/b7WYxmhkSg7LK8sAhsoCi1Yqyl0oZowORirh22iFSmudmLQv0Z9nCAEYgVS6auYFckRihp1l6KIKdJ2yDCCgQ3aJOJbD2SAnhPDDFH85De0t9MchY=
Received: from SJ0PR03CA0288.namprd03.prod.outlook.com (2603:10b6:a03:39e::23)
 by SA1PR12MB8859.namprd12.prod.outlook.com (2603:10b6:806:37c::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:41 +0000
Received: from SJ5PEPF00000206.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::38) by SJ0PR03CA0288.outlook.office365.com
 (2603:10b6:a03:39e::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000206.mail.protection.outlook.com (10.167.244.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:41 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:40 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 18/28] drm/amdgpu: add a GFX callback to trigger a PC sampling
 host trap
Date: Mon, 30 Nov 2026 08:31:07 -0500
Message-ID: <20261130133117.3281156-19-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000206:EE_|SA1PR12MB8859:EE_
X-MS-Office365-Filtering-Correlation-Id: c3823953-7e58-4af4-8bda-08df4ee644c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: GmN4U98DEPmlh19FgJP3Me+ETXZ+1m2jBLDkSUIiwwakUK0koZPxZrzm6y52/vvKv9itKxZufSh4hzMoyk+3D3hW1mLzYqaaKQmiJztuvc3mO+mX43QEYpuyOrIr8blCD74QieVKMyp1Yd23SnQkLEm0if12PmxAzRY8M8kB9L+aHkM/eZgQf2uV9Ohc+n5JutN49Neagn6YsHDlxL3iqqcdnLbKmUWN5HhfYRlHcpD5kP7Qydhbz6nBMZSbbxu+O4nnRGQbifAjt7objZUX8gpZWZ5HW9EpnnjbiIbUlW48nu7vqMvscy3I8HOoiYA3bEMPbpP4hbYDq5EUS10cJPc6OE1hwioUV7gHDegisFT83Stc6iNjgIkSUdELC17wLwu1cVz+spYJQwkGBr0C581xXXoP+hyQ6h2HxTNXItftz0RA+rmwlF26KAWlq2Xpq0tk1qAFmds7TA5viUFtb2LI3lNTRf3cKN6+tjPTwp7YuF61fh/MaR2B+MswCulsDz0OXbWMLzxT7ya/6S9mAqR9iGGdsJPCFo2wd4fxhpTdrirGSSPt9Ak3pvzuxpKkVHsf40kXea2ob5MF7WbyrNpJ2oTkalg4abP+cEwldDQwnJ23qN35FhydaUemt/WojwjVjEAgeDds+tpy40XjLVifDL4VzwXwoQS4MqmhvrXcTk/igzrCgP6DSAt09AgedL46Lqh6ieAZK19ifnn1sQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xCop+/Rlx87m7Ddi/3dQ6ccmGIjDB59uHBxoR6HMx237YmU8YxmaDeovYrPnr84aVjepxfiTlyx8G0FTRCB/ipLU8c9Isb8EW0ionSRACH9IaMBDP6b4DgyYju+TheX25S/J8WWd+hajo4JPt+WU37/isxGEg6y4IE9dd2VXfA5/1TBqFK0FSEyqj/3NG/Jc7n6gestLOezoSSwm25aMa+JpQkPAYH4JGuVzFja8AKHdepFhuNVWKlEtjDyijTID2uzgGUckmA1PvWmxuT+lc11fis06kgrt3Mol9cMdPsHXSR3pMNAjuN1rHD72wTfZ8py4pkp6UNA2Fqpz0rrTG03EDWxk7IL//v7ME06jINaVrfW+ID5xBFcZNdTkH04GMmUki9565oG7bp4CjXKp4mrDSsNqz4UDayx9j/VDMqLNE1J5rFt+jOrKauMGBeH9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:41.2335 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c3823953-7e58-4af4-8bda-08df4ee644c8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000206.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8859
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

Host trap PC sampling periodically sends a host trap to the running
waves, so that their trap handler records the program counter. How a
trap is sent depends on the GFX IP version.

Add struct amdgpu_gfx_pcs_funcs with a trigger_host_trap callback, and a
pointer to it in struct amdgpu_gfx. The callback sends one host trap to
a wave slot of a GFX instance and advances the slot. It takes the GPU
address of a process context to trap only the waves of that process; 0
traps the waves of all processes. The instance is the logical one.

No GFX IP version provides the callback yet.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index d218a06683d2..c93b3e2878b4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -174,6 +174,25 @@ struct amdgpu_kiq {
 	void			*mqd_backup;
 };
 
+/*
+ * What a GFX IP version provides for PC sampling.
+ *
+ * @inst is always a logical GFX instance, numbered from 0 without gaps also
+ * when XCCs are harvested. A callback that goes through MES passes it on as
+ * it is: amdgpu_mes_set_host_trap() takes the logical instance. A callback
+ * that accesses registers itself converts it with GET_INST().
+ */
+struct amdgpu_gfx_pcs_funcs {
+	/*
+	 * Send one host trap to wave slot *target_wave_slot of an instance and
+	 * advance it to the next slot. proc_ctx_gpu_addr selects the process
+	 * to trap; 0 traps the waves of all processes.
+	 */
+	int (*trigger_host_trap)(struct amdgpu_device *adev,
+				 u64 proc_ctx_gpu_addr,
+				 u32 *target_wave_slot, u32 inst);
+};
+
 /*
  * GFX configurations
  */
@@ -432,6 +451,8 @@ struct amdgpu_gfx {
 	struct amdgpu_mec_bitmap	mec_bitmap[AMDGPU_MAX_GC_INSTANCES];
 	struct amdgpu_kiq		kiq[AMDGPU_MAX_GC_INSTANCES];
 	struct amdgpu_imu		imu;
+	/* PC sampling callbacks of the GFX IP version; NULL if it has none */
+	const struct amdgpu_gfx_pcs_funcs	*pcs_funcs;
 	bool				rs64_enable; /* firmware format */
 	const struct firmware		*me_fw;	/* ME firmware */
 	uint32_t			me_fw_version;
-- 
2.56.1

