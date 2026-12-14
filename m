Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECCB606A69A
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aNa+YBze
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EFF010F7E8;
	Mon, 14 Dec 2026 16:29:26 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012029.outbound.protection.outlook.com [52.101.53.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FA8910EC13
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:29:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R5CwW8mIjC6hxKyfz+MrxmAa0o3tw+0LGw+ES2AVIxPb1aOOAHZN7tg4LBUlhaAapxzXdZkLEodhpTHESXF4usDXchD7N+7ItvQAe1pKjx2AhPKpsGD+mMNYDDE+IVp0C7oH2fW8p0zD/8kuWKiq48225we8b4PqVf25CD4QN66sy8hJnqKvrpej60nKc0kd8rQG+UbTfHtgtV1A8AeJGSp4+h6CdvY+qBQMKqr6bd9aY3qbE2oPKvCfcIJojh3k3TdSYq4CD6QmAKy7FsWNbEoXhfqK1NZNN0PR4r98eDVP/pXBaOqX6MqENuc0IRs18kNb6R2ktBYbliKis5ynvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=pKUcR7whTHEhQStvdUSfWu/u/jT1JYOglg30sRKHXq3l3FLzyo/v1s+rx3jh5k5oGg19h0yHbHdtjCxcsf0U3/Te/C9HQ5U0QW3uaUMjyIKvCQwCOlKBnLCbBle4Ij+JIJNM50ya9O4zlZGtqMa8pbsy8RcGGdYBKxWiTTil482wF1MHtPf5GL23GSLhe3YPFVAwFFEgcwTvZmHdK70h5b932xz3rQgTWXY1WkK7xGcboV/TvfpfEUGgexpfzJUVMQ0LEcbM5RzvY1B+9D8IhZsyJGLqjrrtfj95LVQr11H2JUA1N9yySm9e1kiwHUAi2kagzvz6njOfvwnM6Indsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JuCQFBClDvZKAcD+y1yIyB9xji8N//AcXeENgG2YLV8=;
 b=aNa+YBze8detAezZaJ+yaTHfZ29/RHSzOXBg76jspzezhv7TwQP4Mg60qRutaeOzVz4hRFX3BbiFnayGSHdOlt/hqJ9bS9O7a7dxgoHmjAodnwTZye6sZLCsfvqW3ql9OUfwC05DKr2Y54MtupoFbf0UZWObnSGhmQGQlhapw/U=
Received: from DS7PR03CA0175.namprd03.prod.outlook.com (2603:10b6:5:3b2::30)
 by PH7PR12MB6882.namprd12.prod.outlook.com (2603:10b6:510:1b8::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 16:29:07 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:5:3b2:cafe::9b) by DS7PR03CA0175.outlook.office365.com
 (2603:10b6:5:3b2::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 16:29:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:29:07 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 10:29:01 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Subject: [PATCH v6 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Date: Mon, 14 Dec 2026 11:28:41 -0500
Message-ID: <20261214162845.961970-6-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261214162845.961970-1-ruijing.dong@amd.com>
References: <20261214162845.961970-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|PH7PR12MB6882:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b687641-b470-4043-bc83-08df59ff5fea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: ObZiuNON5wtnx+kl+B+OptehvgkkiN+A7b0Da33nsNzT0HSGH4vhdrFnXu90e07aYpPrbOp494N/BfY+PAtAW535mc6mktZUiXTCCs7B9Gzy4kQq/KwzQAc0wQ+xgYyxe8QvBFa/KWOTxMikL9IFNihESNHRqEABTqjJt8MabbVaC0TJMmO3vdqzyz7Kna5nmxiU7VBOWN3HQ3mnn4mrsJwvz5jf6s+hGwFxYfXFVPYxSTmMdIfUyDVcQDPd4Iifhy9LG5g4c2T78u2s6rThlRq+j5PF40c53TJGIxdddqILUclVqEXccDD/ehRaTRRFFc5lOuZNiyx9gMZaRU7xLGk2U1TjY2e7m7E+liyWq5EYD1J1g5sfdzvydbeypj8Wn2HbUf2HmJCOSPuxdmgcHa7hoZ3xN7U51VgpFN3H09pbrc+WQNZc/DH5fTWMi3ErrIgErP+TZ+6J7E6otNUyggf9+SbvqFGouzo0gubOFq/GrSMbCfRpe6GxgY6d+/7Q9uMLWOI9INHIlHSV0bPKVgSW9L+fFdO/b5gxBNKM014jYypezAcLqZTuJzS6hHatEa/IQhgwOoI/bVuKChamQUdlunMM2IQhEsCUDbj0OsIbpzueoomb7B/1niMfDWM8gqWrEHBggbggdGEEVneyxZWb5haIjUzaxeIWIfb7jRrRWClJBRxKeMvVmYP6XYJMxZMaOMWnYpCSHj6TAoePHA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HVhKe8Es0NnNZAhEzvYkYPIly6o5Jbb4ZCvHl0+e/PSeIJ/cN9mm798rQmeaGTiiTmWq5vwWaOiU4Ob/6JJCtL7KXZVJVVX9sgbAQpeSRcDcWLKKck9Bcbgf4AMch8dmZVocumX2pKIsKEhnRcDLHMnL3/pk3IiKzZt+dEfveovnns5BWbvE8rjGc3Mi+XNXPPjGLohD8CR8lEdiD2+B787n8W+WDZ7iukGm1U8IwTvfgMOGpGvrTKsHyCHwBuFhv3BhLH7QAUYzp/rhDdGu9dC96BsqgLngulsUo2UkEBWMgJd4Xhxxc7OXewYB35tYotpzmOAOJJuCvYWHjlxt+RM8lMLy9AQShl/j5INx313yZrGRK7PpIDOG5y+wx6iSJ/MjMdDED6KRDU+YI5naYY6iJMhmaLdcfkGJHVpwuL3Z180v6PC2c47vHFAP+DGF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:29:07.0089 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b687641-b470-4043-bc83-08df59ff5fea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6882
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add optional ib_begin()/ib_end() ring callbacks, invoked from
amdgpu_ring_ib_begin()/amdgpu_ring_ib_end(), so a ring can emit
engine-specific packets around a submission's IB sequence. ib_begin()
also takes the job's vmid for per-job state.

No ring implements these yet; NVE wires them up in a later change.

Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 8 +++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h | 5 ++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c   | 2 +-
 4 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
index ae028eeacaed..5df89cbe7e21 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
@@ -204,7 +204,7 @@ int amdgpu_ib_schedule(struct amdgpu_ring *ring, struct amdgpu_job *job,
 
 	/* IB sequence */
 	af->ib_wptr = ring->wptr;
-	amdgpu_ring_ib_begin(ring);
+	amdgpu_ring_ib_begin(ring, vmid);
 
 	if (ring->funcs->insert_start)
 		ring->funcs->insert_start(ring);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 411c74802d20..ba09c8760bf8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -861,14 +861,20 @@ int amdgpu_ring_init_mqd(struct amdgpu_ring *ring)
 	return mqd_mgr->init_mqd(adev, ring->mqd_ptr, &prop);
 }
 
-void amdgpu_ring_ib_begin(struct amdgpu_ring *ring)
+void amdgpu_ring_ib_begin(struct amdgpu_ring *ring, unsigned int vmid)
 {
+	if (ring->funcs->ib_begin)
+		ring->funcs->ib_begin(ring, vmid);
+
 	if (ring->is_sw_ring)
 		amdgpu_sw_ring_ib_begin(ring);
 }
 
 void amdgpu_ring_ib_end(struct amdgpu_ring *ring)
 {
+	if (ring->funcs->ib_end)
+		ring->funcs->ib_end(ring);
+
 	if (ring->is_sw_ring)
 		amdgpu_sw_ring_ib_end(ring);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 78fddae54f1d..60779b9cc12d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -269,6 +269,9 @@ struct amdgpu_ring_funcs {
 	int (*test_ib)(struct amdgpu_ring *ring, long timeout);
 	/* insert NOP packets */
 	void (*insert_nop)(struct amdgpu_ring *ring, uint32_t count);
+	void (*ib_begin)(struct amdgpu_ring *ring,
+			 unsigned int vmid);
+	void (*ib_end)(struct amdgpu_ring *ring);
 	void (*insert_start)(struct amdgpu_ring *ring);
 	void (*insert_end)(struct amdgpu_ring *ring);
 	/* pad the indirect buffer to the necessary number of dw */
@@ -463,7 +466,7 @@ struct amdgpu_ring {
 
 unsigned int amdgpu_ring_max_ibs(enum amdgpu_ring_type type);
 int amdgpu_ring_alloc(struct amdgpu_ring *ring, unsigned ndw);
-void amdgpu_ring_ib_begin(struct amdgpu_ring *ring);
+void amdgpu_ring_ib_begin(struct amdgpu_ring *ring, unsigned int vmid);
 void amdgpu_ring_ib_end(struct amdgpu_ring *ring);
 void amdgpu_ring_ib_on_emit_cntl(struct amdgpu_ring *ring);
 void amdgpu_ring_ib_on_emit_ce(struct amdgpu_ring *ring);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 592a018598ba..04b39cdf8d9c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -868,7 +868,7 @@ void amdgpu_vm_flush(struct amdgpu_ring *ring, struct amdgpu_job *job,
 	if (!emit_fence)
 		return;
 
-	amdgpu_ring_ib_begin(ring);
+	amdgpu_ring_ib_begin(ring, job->vmid);
 
 	/* There is no matching insert_end for this on purpose for the vm flush.
 	 * The IB portion of the submission has both.  Having multiple
-- 
2.55.0.193.g27ea71069a

