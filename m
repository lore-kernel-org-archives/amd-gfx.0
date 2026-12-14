Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F7B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RgKrgSCI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5629C10F981;
	Mon, 14 Dec 2026 18:50:48 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013041.outbound.protection.outlook.com
 [40.93.196.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7EA510F981
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 18:50:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RZfYhBKpofrLUX1RkvZZIyNF1QfWRezChUFw061oyTI2kOAvkkTVBVhIM9IloahnoXlvoPI4aEVSnbmc/sEnIFALz62lXOolqk54wVPk8Fj/53a8vxagEs9oX/Fd0bJZWU/xF+SwE/AO82yLiSa+KceNvQdipzdN2Uh8oW+valpqMvtDNH7efQlRGtUcu3BBpdMINKpSBQYAT2YnOQ55S77rKWFdgDzpFaouGy1vY/4XtCRlwxGYUOpgZGlt8Q9FJB5bSoeMbB8IRexcUi7TNzavka/wiJVc4dPcZxmfckk7wFVBcU8BK2iP9ydUC/0TlW4buYHdPeEeS0ZKd1/Iuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w89NxclunWrMEXAIARcKXwgN89JF2O7qwe3hnsHHKu4=;
 b=nSbs8E8M4s1nLY7MTbycBT/NC0zrPA+5ExbswV0e6cCqkRzgxtlq9bwt55mlpH2ZIagb4zzv3svSIhqIP+ZHv3X/2u+2WqXdq066mZgO7ygC2/7cO1rzvrm9xdk6udAcvC3mmIN3BvbYUd3b1CQEvthiId2sajwnojOs+ccIAA65Suh8VfhaPsZEjqV28ILtPebU+Cclo6+zJB587VAxF2uUdXGhaMBRVpWEShTvZ4rU/4E5mmRdqza8Siolf8sb1oG1duwsHtNelcZVvpZMjCqRltVB9g1ySv0YDErk05GUxxr+na/5dHLQHXm6/3XlYLbI/3Tg8ov9GWtZgKo85w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w89NxclunWrMEXAIARcKXwgN89JF2O7qwe3hnsHHKu4=;
 b=RgKrgSCIz3rPRUKc1Dm4rlRXogr5IDyTYR3sElBHk+O3+Ig1ZPtQoQ9qBhqgNQHL6CSYXM/gy44npF/hDBSrw2FJs1CFaLG1Sfi8mXpLKX7FaD8Gz917VyCJtZCOFWNMZb2/97GJ7V/gcpNUs/yQTLqtm9+pfmbV9dKMLfGx8lc=
Received: from DS7PR03CA0012.namprd03.prod.outlook.com (2603:10b6:5:3b8::17)
 by PH0PR12MB8128.namprd12.prod.outlook.com (2603:10b6:510:294::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 18:50:31 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:5:3b8:cafe::92) by DS7PR03CA0012.outlook.office365.com
 (2603:10b6:5:3b8::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 18:50:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:50:30 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 12:50:29 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 12:50:28 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v5 3/4] drm/amdkfd: ask for a contiguous CWSR buffer in VRAM
Date: Mon, 14 Dec 2026 13:50:26 -0500
Message-ID: <20261214185027.390012-4-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214185027.390012-1-James.Zhu@amd.com>
References: <20261214185027.390012-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|PH0PR12MB8128:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dd9205c-aa9f-45b7-ab7d-08df5a132054
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|18002099003|22082099003|10067099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: vj//XSar5Ze9xUkR1KZXaJy3t2ytkAKy+j1Vm5gN/QI95SHX49VtMJzV8Zu99vRtVruAH5hBOEz3To8eTZIzRU6M61dnGEfAS9LnOnPVQcMLA1O4YcYPLf4KlIVUcXZGqtVuWP1mhpw21SIKqaQiNve42IJz9xHyDEoeK+g5l+ETmweNkOag3MDgfNv4p8bpjjyrp2kyTZjkYa+3RSybDu4OB93TKoMxkzaquuvF4vin+DlZonL17O/+u5Ipqi0JDDTwe63gJjWuLH149/qQnucEGyNY+8yYvj9l7ZeBj9v3mA5ij/FvKqt1WuRy1V2r6x8ANCmATmWWCibmlz8/8ZnkdxRVO3cRnSl+J5zf4T4FCBRC4hqeRLlp8T89W6BH46U8dpf77iVa4i+XGNU8WyR7UAxnUuWRX4765gyS2QyBHQspNnE65acvIzqqnGlZF9P59mPUeXr84K7WXSc6x6xRGW4V3BmCXqToRlepFCi+db9bVVt6H7Ze4Yu2KXUlBf1rhcaYuBtlZJARTfkMILd5FbmbrlUx1WWVQKJpxvykZlmSCDxCUKnNztspRflGWc1SUMwk1xkRVrflr5JCP7ZY2GEIjtCTuV4aQN4kl8A9+5FXHm0xlrkKjUfGGiBmnw5dm/w3Rphh64FbkVtHeQZqq5zY4bjSU3lpZieVESkVZJFjkkFkyhAP1Gs+t4tuEvK1MjQIFeoVSTWf/DtRdA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IZ4v9ssft9+OTWReO7utTGk2d6908rE+IeFEaJkSVfJ9UY+k9D7tPTJ1vrlSpxFACuCUKljbqXW3T0rhgx1BT1iHgAC+OWx0pdsBwCkFx3ebBjQnvf82zkj2c9hM6zHd15guzflOfKPLf5q0IhZRt++GPD9NQ7dugESROys4yrO5UFIB9U6WyzJBKILTuHyvCCfDVHuoV7AEBjHnJfMnfdszTeAlYk7KSO9uL9yM0IaknMRL98ylHjpH2V69E6Z5qF0XSW+pXpvHg7L1m5jlfGdklfd5zh9ylF/+mcCjoN9ETRClGM0NGJHfL5cCVEyi+YVPBuMVuVFdYX3DV9kMzeF5V6wEn4V+X+h2gSXECfXYnhpIEpM5icIorVjP6kDUp4sUsc+ZLqULTmusRjRbAipcphPqdizDEap+SLHSvlcIUkbB049SnQQQJaxgkx19
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:50:30.2767 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dd9205c-aa9f-45b7-ab7d-08df5a132054
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8128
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

The kernel maps the CWSR TBA/TMA buffer in VRAM linearly from its first
block through the BAR. When VRAM is too fragmented for one 8 KB block the
VRAM manager splits the buffer into two separate pages, and the mapping
then covers an unrelated page: the trap handler can be written over
other VRAM, and one page of the buffer is never initialized.

Ask for a contiguous buffer. For a device BO the VRAM manager still
falls back to separate pages when no contiguous range is free, but
amdgpu_bo_pin(), which runs before the kernel mapping is made, then
moves the buffer to a contiguous range and evicts other buffers if
needed. The process has to be evicted and restored to fix up the GPU
mapping, as for a buffer that is moved into CPU visible VRAM.

If VRAM cannot give a contiguous range even then, the pin fails and the
buffer is placed in system memory instead of failing the process setup.

v4: new patch (sashiko-bot)
v5: ask for a contiguous buffer, instead of checking the result after
    the pin and always using system memory

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index c7296a0b284a..13aa33d5a0a5 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1693,11 +1693,29 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 		 * mapping was set up.
 		 */
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
+
+		/*
+		 * The kernel maps a VRAM buffer linearly from its first block,
+		 * so it must be one contiguous block. The pin for the kernel
+		 * mapping makes it contiguous if VRAM was too fragmented.
+		 */
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
 	}
 
 	/* Allocate CWSR TBA/TMA buffers */
 	ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
 				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);
+	if (ret && ret != -ERESTARTSYS &&
+	    (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM)) {
+		/* VRAM cannot give a contiguous buffer, use system memory */
+		flags &= ~(KFD_IOC_ALLOC_MEM_FLAGS_VRAM |
+			   KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
+			   KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS);
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
+		ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
+					      KFD_CWSR_TBA_TMA_SIZE, flags,
+					      &mem, &kaddr);
+	}
 	if (ret)
 		return ret;
 
-- 
2.56.1

