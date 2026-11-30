Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190D3606A325
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uJAoBNrx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E91C10F009;
	Mon, 30 Nov 2026 13:31:53 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013002.outbound.protection.outlook.com
 [40.93.196.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FE5610F019
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZT3pHyTcE5SBhVXeGDT+jYqnoDVp7OVMka7vNuT2m8+riQtWHyYmWZDQqKCrhzXifzcpp7+nP0+3wHVLrFZ7tMyQczpEAee37hhm1c1qBd/CWrn8Fp9+4908Pqea5lrWWMD7GKqdGvhG7BSPtJB3exuGRmkbG6beM2YHRxvGXnDm6rTPwPzOpUZX8Dx4EJNE32huP4/dpEZgHWbzDmHbMgauJJGXx5SjlszdRMSXF/3mVtTHyfw0F+XK+SLRFD4D+LZXYXFziNDkMwSQNKZceFttDBa85S+grGYczzwaFiPd37ge6PCVMwycUjZKMCJhlktL4UHb/D3sEsNJHkFMDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YMkT08q5zF7TmbzD/vrcGo7Izg59UzFWKZsmzn9s8t0=;
 b=y9ozxKro4QkMB3PopiuEv0HIL6FSeY3VxEXSPBm9PpjsZghAuMxaZeJkK/HlsuNYtU4VuLX664neNdxBtsHrFjIjo8+iQ25YeF6Em8xKgXRp4QSQ+zVnpm0VhHwakMVDuHkZlMcfKpQjwnZPFbYCCR4l8XYNGJ4lb0Jzcwdjbm5XQ8uJMftzaBcFg92BRTbNv7JPsmKMny0/F94+ruY8QR3A2tLRu0/5WDd45kXX2uI5OP2FZtb/J0/XY2BeU7SCOy6waDtgnwuMFU4GSG4loBIgt0cKl4keQUFhVita+0SL4NkqM+vMv/j3qRXuH/VukGOkLbu9c04k9hE53xwCDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YMkT08q5zF7TmbzD/vrcGo7Izg59UzFWKZsmzn9s8t0=;
 b=uJAoBNrxdbRAm3p8bo0eUlI+1rf6BK18LYurojfN0lOts1X89VaEHJmxAtzhA6xYomyV7bBayS/KdZeNtw1mXyUgxbOk4XAmZqAsFPJD2wppOY0XtOG1+xestO/hdKsbLMFlxAd4YjtDLYEG/JGiI7dfRNZHYPwlLkROq7F5yc0=
Received: from SJ0PR03CA0289.namprd03.prod.outlook.com (2603:10b6:a03:39e::24)
 by SJ1PR12MB6028.namprd12.prod.outlook.com (2603:10b6:a03:489::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:31:44 +0000
Received: from SJ5PEPF00000206.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::3d) by SJ0PR03CA0289.outlook.office365.com
 (2603:10b6:a03:39e::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:44 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:43 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:43 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 25/28] drm/amdgpu: add a GFX callback and a trap flag for
 stochastic PC sampling
Date: Mon, 30 Nov 2026 08:31:14 -0500
Message-ID: <20261130133117.3281156-26-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000206:EE_|SJ1PR12MB6028:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c7f4dad-4220-47d2-9c85-08df4ee6466a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|10067099003|56012099006|5023799004|11063799006|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: O+FRUHEknu8Rojqv4qH2O27ZDvd2q2tZcWzOuDL/ES1o0ojx/KbnLXcLO16MThPgbvBKNG5UlLionhb1zSGS+P8nVHMpUvhziDLjnkHBk3iVNENpAd+D2HxTDehQIobMAkrSy1gSizOigdgztaJa6arAbrhpbnYxXkEKqDOqAVN7ljSqvUoapWl9DEyCrqwRMunz7TN4sXEERoL95BjQhncX3irnETMzH3QgV5ui7QTaSaqLEDcIrz+88K6MKOzOuHMa2Z0dZgPEniHjISp24tYlMds2x3UG9jaajDuOzbBY4oPBDn5Rn2hefxlDkdqWLHRQRotLVWvXlU9+BMLjPwaMSJrcDVz1aUNQet/L/ybkxLDufbSyNjEO52IyapOJU3mMw7gx3elFBuWq0J++jcnGILfu/eGMAAS1kx/Rkh/eXl9vqCo73FucGQ0BUDN1JCYXXAU3ZWEIA6GMifhNcP8ly4TTuDRO3NPfJ8h+uBr3rGXtIbRfKESbGS47eu5kjKH0SSCldIqJ1FFgFNrlO2ZZJFsETbZBA0NxdIP7/faxh/NCmdYktQUTZeu5Jv/xLo3behXeTHHoAqybqMStjsqB8LZ78yB7Cc8bjXfH3BTzx7Cq/xNoWCPF/Oo5D0nZX0jgoZU+amXcQtFRWFhuNJf9b8rnbVt9SS9uzMe03hNTw8U6SJdfH6CACoEcU1trxo3g2bSOGkiXarciTKnsmw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(5023799004)(11063799006)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NMlLDsHzqeXSURZ+478FGxgGvS0f+noHbO4WdC/ArKvmteh6kGS0iRVMQT5t+H6q+9ZZvnaH6ZCobv7FuM9yUYirAZJIUAr2Lln85dbJltJTrebHwdz+Chi13Kdh33UM/XACKplSm6xzB1MvQ4pcK2GzGaVVz8iT5JXZRdtHiyFiFfwGFYCW/Q/enp7ZagCrkEMRsQoEEtQHneqrV564R1OAFUcF6GxzgzQ3m/B89DaN0NmRBL6GoHvvqfxRQocbKh4hi3tu9fWRjVd4030eGBKpx9vA8ymmfL+Dv75dUbdOTe6oYC/TXjNpqVCn9Ee44Xbe/I6ozNnIh5R7ryqkQljup4y4o5tgm3PPBwR3tEEdYlwNZJeQY8twkBmWL0UEgCWFIB22WnTHk+Dosx39uByCnfN9LYKozlXh1OwzWvNQAaN+hGfxwJHadTnUTsZ4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:43.9797 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c7f4dad-4220-47d2-9c85-08df4ee6466a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000206.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6028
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

With stochastic PC sampling the hardware traps the running waves
itself, about every sampling interval, instead of the driver sending
host traps.

Add a setup_stoch_sampling callback to struct amdgpu_gfx_pcs_funcs,
which starts or stops the sampling on one GFX instance, and the flag
AMDGPU_TRAP_FLAG_PCS_STOCHASTIC, bit 2 of the flag word in the
first-level TMA, by which a GPUVM has its waves record the PC.

No GFX IP version provides the callback yet and nothing uses the flag.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h  | 18 ++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h |  1 +
 2 files changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index c93b3e2878b4..c602764d41ed 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -191,6 +191,24 @@ struct amdgpu_gfx_pcs_funcs {
 	int (*trigger_host_trap)(struct amdgpu_device *adev,
 				 u64 proc_ctx_gpu_addr,
 				 u32 *target_wave_slot, u32 inst);
+	/*
+	 * Start or stop stochastic PC sampling on an instance. While it is
+	 * started the hardware traps running waves about every @interval, in
+	 * the unit given by @type. It does so for the waves of all processes;
+	 * the trap handler of a wave whose GPUVM has not set
+	 * AMDGPU_TRAP_FLAG_PCS_STOCHASTIC ignores the trap. @type and
+	 * @interval are not used to stop. Stopping an instance that is not
+	 * started must succeed.
+	 *
+	 * The caller can hold the reset domain: for read or, to stop after
+	 * the soft reset of an IP block, for write with amdgpu_in_reset()
+	 * set. The callback must therefore not take the reset domain, wait
+	 * for a GPU reset or allocate memory, and must not skip a stop
+	 * because amdgpu_in_reset() is set.
+	 */
+	int (*setup_stoch_sampling)(struct amdgpu_device *adev, bool enable,
+				    enum amdgpu_pcs_type type, u64 interval,
+				    u32 inst);
 };
 
 /*
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h
index 8be2564f9edc..152b0ce71e65 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h
@@ -167,6 +167,7 @@ int amdgpu_trap_vm_clear_l2_trap(struct amdgpu_device *adev,
  */
 #define AMDGPU_TRAP_FLAG_DEBUG			BIT_ULL(0)
 #define AMDGPU_TRAP_FLAG_PCS_HOSTTRAP		BIT_ULL(1)
+#define AMDGPU_TRAP_FLAG_PCS_STOCHASTIC		BIT_ULL(2)
 
 /**
  * amdgpu_trap_set_flags - set or clear flags of the trap handler
-- 
2.56.1

