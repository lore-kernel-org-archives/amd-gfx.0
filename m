Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E337606A33E
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oYEVhFRQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30D35112EB1;
	Fri,  4 Dec 2026 10:55:30 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010044.outbound.protection.outlook.com [52.101.46.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82D68112EAE
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:55:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YeXa/yAp5OEudXbeUtCmolj+XMhVvoh4NxnkRgH+o9KQ6Tf4r0nnEvvY7ohnSEktbEprs8Ysi/LUUW7iCJyt6oUdnQyR6HJU3Txoy3AMFdz+Mq/i0sRZWdx3gROzUfzSIwvmOvd/SZdVpkUucTxDpbfCkqD8jZWU7Tb/DeNewypqq2gneIxRQ5KfPlDlP+yvOcx2s8xT0eBh1pKs/wMNl5DEyT/P0kGd71EFQLp5D+MrHygizTz9eQkNuxSeIz7wCEdbRFSvw1oxT1vrOSt6cYzniIKu0Yh0SUNt3NzU1WW/DtMTE+7NFRJh90PnbN93pY9BbIPm7epe1FpwlULQ0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tfIW43kyJSSA3XD7tc0DmeBVRpaup4GNvwddvxcyey4=;
 b=K26lWCuM9iuBbtxJCt75olkIQr0BiGfSEpmTy+SHoz1oWwcd8kWYGqy/ciVqd5bAHRDDlzN+7jhCmDE1myz4wdtFvP2MtLQ5H/BFQCw3ChCaFs8q+DWspJ/Riw3miTNHk4JobZpWRkr2GDNB6d2ww5Y4A6Aiv9vr8yoe2m2lBc99fz3Ii5TD5YH+o/XaISqD+D8SwRtWES/23UIpWdF+qwjjeiAcFmjWqQvoWlQ0LiFQ0AQgp0x09QP+INzcZhn6Jzb7asc5J+2/yRg7jotQQ0RosS/lWgG9N3eGfACOMV/dWvwjbbEtdzcECE1wHF4gWV0zfjTVNFCSV4kD+zD1YA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tfIW43kyJSSA3XD7tc0DmeBVRpaup4GNvwddvxcyey4=;
 b=oYEVhFRQugqJYP+HIDtlGLE2BbwEsTbhrtAXwLuShLKJjaApEmc+B2OJsLOH99QndSRf/2N55BEBZJjsYHBrn7XvLpQW+DMcBWn//ig0nSqkfDAwCFFOQJDk7J+DP5qneITxOoe7vFvTC7DvmIS3LBmVKKHaKfNudVtklb4sSIA=
Received: from MW4PR04CA0105.namprd04.prod.outlook.com (2603:10b6:303:83::20)
 by LV3PR12MB9233.namprd12.prod.outlook.com (2603:10b6:408:194::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:55:20 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:303:83:cafe::1) by MW4PR04CA0105.outlook.office365.com
 (2603:10b6:303:83::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:55:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:55:19 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:55:14 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:55:14 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:55:13 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 19/34] drm/amd/sriov: add NBIF 7.10.0 PF mailbox backend
Date: Fri, 4 Dec 2026 18:55:12 +0800
Message-ID: <f8bf975dc152d280cb3af387bcfe90dfdc6b1221.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|LV3PR12MB9233:EE_
X-MS-Office365-Filtering-Correlation-Id: d58085f6-b8d1-498c-dafb-08df51f51657
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261022115727099003|261028144727099003|261102123227099003|261021123027099003|261022113327099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Qro5MzqAkpVhYhrJXmhFmnzHyNxckgVQ2schylgk4AGQokOXM/dFo1KgSeGaV/qdLrsuRQNJ04IBPlYRlOEQPFzW0YTGcxh7DAD4Ca31UFyz6AZa81Lp473voyAhw8rcRCtWwxlhTvoIqvQN8qdPPFOiZuL2/Q0HCKQHvzH7Xt+JRvwwhFVedi01JQzgl2JtIGziIvn+X1jpwchE468UtIB2SdhiM70Kn75iC6ADSwevUJFDM30ZJyVrpH1uvB588LSzgNaONNqhWHMbiGfKTWCTafhzV2Ywm1kabnIYPnrdL9Ztnxe1vCEo2tcpYszAcCNEfP9PWSsERu8MiBki2KC94+VbgthCatoPbHw8VRlEduOpZD1rIA1hXh06NjuO/Kx5dVoh02o/uvX/yXo1tHin3XeMZMYbyFCtQjb+szWyX/TEpKxcwVX85yA1O9fR0vaTUx/C3xyRzMpRjsfw8EIjnCNZE4BSYSwLhneOdzVe/rQXva75XbazByf63/mk9PJPPsdAA0grymkqqAG5d8c+IQYW/v/GlfWaCTeRFcKS4sBrbvjJvfU+SFuPxNTrLgJU4oENg6xEN0kEstQ5hWq4VBd+/NHGsHF7O3DSQle8ufmvAfoQSX+n3tO4QlD868/QaVOAZVrQWIl3abylyeqaYhMEYaf9+wTlLnyzPho9CPxhINOypqT+TB+hfafoAPdO3l/BzBBPbxqnoGtTkw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261022115727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022113327099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4WeC26Z6/HZGENcAX3SzeLcD4hmyu8Pg7A8fvSdaadVCoek3OQ70UhIsyapmTgAG6WEtxW+ykHAqQFVZKLfnhgJHQnLm1FKk0dxGOxRWoeuhGAvlWxy70jF6itgU0TKAUtqucq4mESgcZR7Q4gX+LDNsJYo3lc3lVMG4Py5MvWBFmzr3ROnARMF4+4OL6D8lQu5iWbfGfE5picgC913OQOEP/D5lGOIVUED9WYOhhtE7KC/blTQlVPYWV7oOV+taFOojqrL8ITG/RLpdJIwgaTzxNmsZgQh2mbo/TT2xs5tbs/uPn9PuNjEBBBR/uemSxXtfq5sMPx53AHExglb+HwGRgS+0bHzxHQKFRd4bLl+jEKUHOJzy8HTKoYTOQC/bSxx7eP73t/gx36rcQFQOTpl/DL7/WOpQWNf/nusbB2cU+eznsRBcMQMKpCW56zFI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:55:19.2323 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d58085f6-b8d1-498c-dafb-08df51f51657
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9233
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the NBIF PF mailbox backend with interrupt handling, direct IRQ
dispatch and SR-IOV host interrupt routing.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c      |   4 +
 drivers/gpu/drm/amd/sriov/Makefile           |   1 +
 drivers/gpu/drm/amd/sriov/sriov.c            |  17 +
 drivers/gpu/drm/amd/sriov/sriov.h            |  18 +
 drivers/gpu/drm/amd/sriov/sriov_mailbox.c    | 501 +++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_mailbox.h    |   2 -
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c | 221 ++++++++
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.h |  32 ++
 8 files changed, 794 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.h

diff --git a/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c b/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
index 3cdbb7990647..c7e17384ab2b 100644
--- a/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
@@ -233,6 +233,10 @@ static void nbif_v7_10_ih_control(struct amdgpu_device *adev)
 	/* BIF_BX0_INTERRUPT_CNTL__IH_REQ_NONSNOOP_EN_MASK=1 if ring is in non-cacheable memory, e.g., vram */
 	interrupt_cntl = REG_SET_FIELD(interrupt_cntl, BIF_BX0_INTERRUPT_CNTL,
 				       IH_REQ_NONSNOOP_EN, 0);
+	if (amdgpu_sriov_pf(adev))
+		interrupt_cntl = REG_SET_FIELD(interrupt_cntl,
+					       BIF_BX0_INTERRUPT_CNTL,
+					       GEN_IH_INT_EN, 1);
 
 	WREG32_SOC15(NBIO, 0, regBIF_BX0_INTERRUPT_CNTL, interrupt_cntl);
 }
diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
index e97fb0fcb56a..6d032f9bceac 100644
--- a/drivers/gpu/drm/amd/sriov/Makefile
+++ b/drivers/gpu/drm/amd/sriov/Makefile
@@ -31,3 +31,4 @@ AMD_SRIOV_FILES += ../sriov/sriov_gpuiov.o
 AMD_SRIOV_FILES += ../sriov/sriov_gfx_v13_0.o
 AMD_SRIOV_FILES += ../sriov/sriov_gmc_v13_0.o
 AMD_SRIOV_FILES += ../sriov/sriov_mailbox.o
+AMD_SRIOV_FILES += ../sriov/sriov_nbif_v7_10.o
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 9dc8bfe0cc96..d122bb615d5f 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -29,6 +29,7 @@
 #include "sriov.h"
 #include "sriov_gfx_v13_0.h"
 #include "sriov_gmc_v13_0.h"
+#include "sriov_nbif_v7_10.h"
 
 #define SRIOV_PCI_SRIOV_CAP_VF_10BIT_TAG	BIT(2)
 #define SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG	BIT(5)
@@ -61,6 +62,17 @@ static int sriov_set_gfx_funcs(struct amdgpu_device *adev)
 	}
 }
 
+static int sriov_set_nbio_funcs(struct amdgpu_device *adev)
+{
+	switch (amdgpu_ip_version(adev, NBIO_HWIP, 0)) {
+	case IP_VERSION(7, 10, 0):
+		adev->sriov->nbio_funcs = &sriov_nbif_v7_10_nbio_funcs;
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
 static int sriov_set_gmc_funcs(struct amdgpu_device *adev)
 {
 	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
@@ -75,6 +87,7 @@ static int sriov_set_gmc_funcs(struct amdgpu_device *adev)
 static int sriov_set_init_funcs(struct amdgpu_device *adev)
 {
 	sriov_init_func_add(adev, &sriov_gpuiov_func);
+	sriov_init_func_add(adev, &sriov_mailbox_func);
 	return 0;
 }
 
@@ -101,6 +114,10 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 	if (r)
 		goto err_fini;
 
+	r = sriov_set_nbio_funcs(adev);
+	if (r)
+		goto err_fini;
+
 	r = sriov_set_gmc_funcs(adev);
 	if (r)
 		goto err_fini;
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 2473046d553a..11d1e6fd0d14 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -72,6 +72,23 @@ struct sriov_gmc_funcs {
 				u64 fb_size);
 };
 
+struct sriov_nbio_funcs {
+	int (*mailbox_irq_enable)(struct amdgpu_device *adev,
+				  bool valid_enable, bool ack_enable);
+	int (*mailbox_get_index)(struct amdgpu_device *adev,
+				 unsigned int *vf_idx);
+	int (*mailbox_update_index)(struct amdgpu_device *adev,
+				    unsigned int vf_idx);
+	int (*mailbox_rcv_msg)(struct amdgpu_device *adev, unsigned int vf_idx,
+			       int offset, u32 *msg_data);
+	int (*mailbox_trn_msg)(struct amdgpu_device *adev, unsigned int vf_idx,
+			       int offset, u32 msg_data);
+	int (*mailbox_trn_msg_valid)(struct amdgpu_device *adev,
+				     unsigned int vf_idx, bool valid);
+	int (*mailbox_ack_msg)(struct amdgpu_device *adev, unsigned int vf_idx);
+	int (*mailbox_reset)(struct amdgpu_device *adev);
+};
+
 #define SRIOV_MAX_INIT_FUNCS	16
 
 #define SRIOV_VF_FB_ALIGNMENT	SZ_16M
@@ -81,6 +98,7 @@ struct sriov_gmc_funcs {
 struct amdgpu_sriov {
 	struct amdgpu_device *adev;
 	const struct sriov_gfx_funcs *gfx_funcs;
+	const struct sriov_nbio_funcs *nbio_funcs;
 	const struct sriov_gmc_funcs *gmc_funcs;
 	u64 flags;
 	struct sriov_gpuiov gpuiov;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
index 4ee962abdee5..23c0b9a5c79f 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.c
@@ -26,6 +26,59 @@
 #include "sriov.h"
 #include "amdgv_sriovmsg.h"
 
+#define SRIOV_MAILBOX_DATA_LEN	4
+
+static int sriov_mailbox_select_vf(struct amdgpu_device *adev,
+				   unsigned int vf_idx);
+static void sriov_mailbox_handle_vf2pf_valid(struct amdgpu_device *adev,
+					     u32 vf_idx, u32 src_id);
+static void sriov_mailbox_handle_pf2vf_ack(struct amdgpu_device *adev,
+					   u32 vf_idx, u32 src_id);
+
+static int sriov_mailbox_clear_trn_msg_locked(struct amdgpu_device *adev,
+					      unsigned int vf_idx)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	int r;
+	int i;
+
+	if (!adev->sriov->nbio_funcs ||
+	    !adev->sriov->nbio_funcs->mailbox_trn_msg ||
+	    !adev->sriov->nbio_funcs->mailbox_trn_msg_valid)
+		return -EOPNOTSUPP;
+
+	for (i = 0; i < SRIOV_MAILBOX_DATA_LEN; i++) {
+		r = adev->sriov->nbio_funcs->mailbox_trn_msg(adev, vf_idx,
+							     i, 0);
+		if (r)
+			return r;
+	}
+
+	r = adev->sriov->nbio_funcs->mailbox_trn_msg_valid(adev, vf_idx,
+							   false);
+	if (r)
+		return r;
+
+	if (mailbox->state_vf) {
+		for (i = 0; i < SRIOV_MAILBOX_DATA_LEN; i++)
+			mailbox->state_vf[vf_idx].msg_trn_dw[i] = 0;
+		WRITE_ONCE(mailbox->state_vf[vf_idx].trn_msg_valid, false);
+	}
+
+	return 0;
+}
+
+static bool sriov_mailbox_is_valid_src(u32 src_id)
+{
+	switch (src_id) {
+	case SRIOV_MAILBOX_SRCID_VF_PF_VALID:
+	case SRIOV_MAILBOX_SRCID_PF_VF_ACK:
+		return true;
+	default:
+		return false;
+	}
+}
+
 enum sriov_sched_event_id
 sriov_mailbox_get_valid_vf_event(struct amdgpu_device *adev, u32 event)
 {
@@ -48,3 +101,451 @@ sriov_mailbox_get_valid_vf_event(struct amdgpu_device *adev, u32 event)
 		return SRIOV_EVENT_INVALID;
 	}
 }
+
+static int sriov_mailbox_clear_valid_msg(struct amdgpu_device *adev,
+					 unsigned int vf_idx)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	unsigned long flags;
+	int r;
+
+	if (vf_idx >= adev->num_vfs || !mailbox->hw_init)
+		return -EINVAL;
+	if (!adev->sriov->nbio_funcs ||
+	    !adev->sriov->nbio_funcs->mailbox_trn_msg ||
+	    !adev->sriov->nbio_funcs->mailbox_trn_msg_valid)
+		return -EOPNOTSUPP;
+
+	spin_lock_irqsave(&mailbox->lock, flags);
+	r = sriov_mailbox_select_vf(adev, vf_idx);
+	if (r)
+		goto out_unlock;
+
+	r = sriov_mailbox_clear_trn_msg_locked(adev, vf_idx);
+
+out_unlock:
+	spin_unlock_irqrestore(&mailbox->lock, flags);
+	return r;
+}
+
+static void sriov_mailbox_handle_vf2pf_valid(struct amdgpu_device *adev,
+					     u32 vf_idx, u32 src_id)
+{
+	enum sriov_sched_event_id sched_event;
+	u32 msg_data[SRIOV_MAILBOX_DATA_LEN] = { 0 };
+	u32 event;
+	int r;
+
+	r = sriov_mailbox_receive_msg(adev, vf_idx, &msg_data[0],
+				      &msg_data[1], &msg_data[2],
+				      &msg_data[3]);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: VF%u receive VF->PF msg failed r=%d\n",
+			 vf_idx, r);
+		return;
+	}
+
+	event = msg_data[0];
+	sched_event = sriov_mailbox_get_valid_vf_event(adev, event);
+	if (sched_event == SRIOV_EVENT_INVALID) {
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: VF%u invalid mailbox event 0x%x\n",
+			 vf_idx, event);
+		return;
+	}
+
+	if (sched_event == SRIOV_EVENT_LOG_VF_ERROR) {
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: VF%u logged error data=[0x%08x 0x%08x 0x%08x]\n",
+			 vf_idx, msg_data[1], msg_data[2], msg_data[3]);
+		return;
+	}
+}
+
+static void sriov_mailbox_handle_pf2vf_ack(struct amdgpu_device *adev,
+					   u32 vf_idx, u32 src_id)
+{
+	int r;
+
+	r = sriov_mailbox_clear_valid_msg(adev, vf_idx);
+	if (r)
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: VF%u clear PF->VF msg failed r=%d\n",
+			 vf_idx, r);
+}
+
+static int sriov_mailbox_irq_set(struct amdgpu_device *adev,
+				 struct amdgpu_irq_src *source,
+				 unsigned int type,
+				 enum amdgpu_interrupt_state state)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	bool enable = state == AMDGPU_IRQ_STATE_ENABLE;
+
+	if (source == &mailbox->rcv_irq)
+		mailbox->rcv_irq_enabled = enable;
+	else if (source == &mailbox->ack_irq)
+		mailbox->ack_irq_enabled = enable;
+	else
+		return -EINVAL;
+
+	if (!adev->sriov->nbio_funcs ||
+	    !adev->sriov->nbio_funcs->mailbox_irq_enable)
+		return -EOPNOTSUPP;
+
+	return adev->sriov->nbio_funcs->mailbox_irq_enable(adev,
+							   mailbox->rcv_irq_enabled,
+							   mailbox->ack_irq_enabled);
+}
+
+static int sriov_mailbox_select_vf(struct amdgpu_device *adev,
+				   unsigned int vf_idx)
+{
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+	if (!adev->sriov->nbio_funcs ||
+	    !adev->sriov->nbio_funcs->mailbox_update_index)
+		return -EOPNOTSUPP;
+
+	return adev->sriov->nbio_funcs->mailbox_update_index(adev, vf_idx);
+}
+
+static int sriov_mailbox_irq_process(struct amdgpu_device *adev,
+				     struct amdgpu_irq_src *source,
+				     struct amdgpu_iv_entry *entry)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	u32 src_id = entry->src_id;
+	unsigned long flags;
+	unsigned int vf_idx;
+
+	if (!sriov_mailbox_is_valid_src(src_id)) {
+		mailbox->dropped_invalid_src_cnt++;
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: dropped invalid src=0x%x dropped_src=%llu\n",
+			 src_id, mailbox->dropped_invalid_src_cnt);
+		return 0;
+	}
+
+	vf_idx = entry->src_data[0];
+	if (vf_idx >= adev->num_vfs) {
+		mailbox->dropped_invalid_vf_cnt++;
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: dropped invalid vf_idx=%u num_vfs=%u dropped_vf=%llu\n",
+			 vf_idx, adev->num_vfs, mailbox->dropped_invalid_vf_cnt);
+		return 0;
+	}
+
+	mailbox->last_src_id = src_id;
+	mailbox->last_vf_idx = vf_idx;
+
+	spin_lock_irqsave(&mailbox->lock, flags);
+	if (src_id == SRIOV_MAILBOX_SRCID_VF_PF_VALID)
+		mailbox->vf2pf_valid_cnt++;
+	else
+		mailbox->pf2vf_ack_cnt++;
+	spin_unlock_irqrestore(&mailbox->lock, flags);
+
+	if (src_id == SRIOV_MAILBOX_SRCID_VF_PF_VALID)
+		sriov_mailbox_handle_vf2pf_valid(adev, vf_idx, src_id);
+	else
+		sriov_mailbox_handle_pf2vf_ack(adev, vf_idx, src_id);
+
+	return 1;
+}
+
+static const struct amdgpu_irq_src_funcs sriov_mailbox_irq_funcs = {
+	.set = sriov_mailbox_irq_set,
+	.process = sriov_mailbox_irq_process,
+};
+
+static int sriov_mailbox_sw_init(struct amdgpu_device *adev)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	int r;
+
+	mailbox->sw_init = true;
+	mailbox->hw_init = false;
+	mailbox->irq_registered = false;
+	mailbox->irq_enabled = false;
+	mailbox->rcv_irq_enabled = false;
+	mailbox->ack_irq_enabled = false;
+	mailbox->last_src_id = 0;
+	mailbox->last_vf_idx = 0;
+	mailbox->vf2pf_valid_cnt = 0;
+	mailbox->pf2vf_ack_cnt = 0;
+	mailbox->dropped_invalid_src_cnt = 0;
+	mailbox->dropped_invalid_vf_cnt = 0;
+	spin_lock_init(&mailbox->lock);
+	mailbox->state_vf = kcalloc(adev->num_vfs, sizeof(*mailbox->state_vf),
+				    GFP_KERNEL);
+	if (!mailbox->state_vf)
+		return -ENOMEM;
+
+	mailbox->ack_irq.num_types = 1;
+	mailbox->ack_irq.funcs = &sriov_mailbox_irq_funcs;
+	mailbox->ack_irq.enabled_types = NULL;
+	mailbox->rcv_irq.num_types = 1;
+	mailbox->rcv_irq.funcs = &sriov_mailbox_irq_funcs;
+	mailbox->rcv_irq.enabled_types = NULL;
+
+	r = amdgpu_irq_add_id(adev, SOC15_IH_CLIENTID_BIF,
+			      SRIOV_MAILBOX_SRCID_VF_PF_VALID,
+			      &mailbox->rcv_irq);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: add vf2pf valid irq failed r=%d\n", r);
+		goto err_free_state;
+	}
+
+	r = amdgpu_irq_add_id(adev, SOC15_IH_CLIENTID_BIF,
+			      SRIOV_MAILBOX_SRCID_PF_VF_ACK,
+			      &mailbox->ack_irq);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: add pf2vf ack irq failed r=%d\n", r);
+		goto err_free_state;
+	}
+
+	mailbox->irq_registered = true;
+
+	return 0;
+
+err_free_state:
+	kfree(mailbox->state_vf);
+	mailbox->state_vf = NULL;
+	mailbox->sw_init = false;
+	return r;
+}
+
+static int sriov_mailbox_sw_fini(struct amdgpu_device *adev)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+
+	mailbox->sw_init = false;
+	mailbox->irq_registered = false;
+	mailbox->irq_enabled = false;
+	mailbox->rcv_irq_enabled = false;
+	mailbox->ack_irq_enabled = false;
+	mailbox->last_src_id = 0;
+	mailbox->last_vf_idx = 0;
+	mailbox->vf2pf_valid_cnt = 0;
+	mailbox->pf2vf_ack_cnt = 0;
+	mailbox->dropped_invalid_src_cnt = 0;
+	mailbox->dropped_invalid_vf_cnt = 0;
+	kfree(mailbox->state_vf);
+	mailbox->state_vf = NULL;
+
+	return 0;
+}
+
+int sriov_mailbox_receive_msg(struct amdgpu_device *adev,
+			      unsigned int vf_idx, u32 *dw0, u32 *dw1,
+			      u32 *dw2, u32 *dw3)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	u32 *msg[SRIOV_MAILBOX_DATA_LEN] = { dw0, dw1, dw2, dw3 };
+	unsigned long flags;
+	int r;
+	int i;
+
+	if (vf_idx >= adev->num_vfs || !mailbox->hw_init)
+		return -EINVAL;
+	if (!dw0 || !dw1 || !dw2 || !dw3)
+		return -EINVAL;
+	if (!adev->sriov->nbio_funcs ||
+	    !adev->sriov->nbio_funcs->mailbox_rcv_msg ||
+	    !adev->sriov->nbio_funcs->mailbox_ack_msg)
+		return -EOPNOTSUPP;
+
+	spin_lock_irqsave(&mailbox->lock, flags);
+	r = sriov_mailbox_select_vf(adev, vf_idx);
+	if (r)
+		goto out_unlock;
+
+	for (i = 0; i < SRIOV_MAILBOX_DATA_LEN; i++) {
+		r = adev->sriov->nbio_funcs->mailbox_rcv_msg(adev, vf_idx, i,
+							     msg[i]);
+		if (r)
+			goto out_unlock;
+	}
+
+	if (mailbox->state_vf) {
+		for (i = 0; i < SRIOV_MAILBOX_DATA_LEN; i++)
+			mailbox->state_vf[vf_idx].msg_rcv_dw[i] = *msg[i];
+	}
+
+	r = sriov_mailbox_clear_trn_msg_locked(adev, vf_idx);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: VF%u clear_trn before rcv ack failed r=%d\n",
+			 vf_idx, r);
+		goto out_unlock;
+	}
+
+	r = adev->sriov->nbio_funcs->mailbox_ack_msg(adev, vf_idx);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: VF%u write RCV_MSG_ACK failed r=%d\n",
+			 vf_idx, r);
+		goto out_unlock;
+	}
+	if (mailbox->state_vf)
+		mailbox->state_vf[vf_idx].rcv_msg_acked = true;
+
+out_unlock:
+	spin_unlock_irqrestore(&mailbox->lock, flags);
+	return r;
+}
+
+static int sriov_mailbox_send_msg_valid(struct amdgpu_device *adev,
+					unsigned int vf_idx,
+					const u32 *msg,
+					unsigned int msg_len,
+					bool need_valid)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	unsigned long flags;
+	int r;
+	int i;
+
+	if (vf_idx >= adev->num_vfs || !mailbox->hw_init)
+		return -EINVAL;
+	if (!msg || !msg_len || msg_len > SRIOV_MAILBOX_DATA_LEN)
+		return -EINVAL;
+	if (!adev->sriov->nbio_funcs ||
+	    !adev->sriov->nbio_funcs->mailbox_trn_msg ||
+	    !adev->sriov->nbio_funcs->mailbox_trn_msg_valid)
+		return -EOPNOTSUPP;
+
+	spin_lock_irqsave(&mailbox->lock, flags);
+	r = sriov_mailbox_select_vf(adev, vf_idx);
+	if (r)
+		goto out_unlock;
+
+	for (i = 0; i < msg_len; i++) {
+		r = adev->sriov->nbio_funcs->mailbox_trn_msg(adev, vf_idx, i,
+							     msg[i]);
+		if (r)
+			goto out_unlock;
+	}
+
+	if (need_valid) {
+		r = adev->sriov->nbio_funcs->mailbox_trn_msg_valid(adev, vf_idx,
+								   true);
+		if (r)
+			goto out_unlock;
+	}
+
+	if (mailbox->state_vf) {
+		for (i = 0; i < SRIOV_MAILBOX_DATA_LEN; i++)
+			mailbox->state_vf[vf_idx].msg_trn_dw[i] =
+				i < msg_len ? msg[i] : 0;
+		WRITE_ONCE(mailbox->state_vf[vf_idx].trn_msg_valid,
+			   need_valid);
+	}
+
+out_unlock:
+	spin_unlock_irqrestore(&mailbox->lock, flags);
+	if (r)
+		return r;
+
+	return 0;
+}
+
+int sriov_mailbox_send_ready_to_access(struct amdgpu_device *adev,
+				       unsigned int vf_idx)
+{
+	u32 msg[3] = { MB_RES_MSG_READY_TO_ACCESS_GPU, 0, 0 };
+	int r;
+
+	r = sriov_mailbox_send_msg_valid(adev, vf_idx, msg,
+					 ARRAY_SIZE(msg), true);
+
+	return r;
+}
+
+int sriov_mailbox_send_init_data(struct amdgpu_device *adev,
+				 unsigned int vf_idx)
+{
+	u32 msg[4] = { MB_RES_MSG_GPU_INIT_DATA_READY, GPU_CRIT_REGION_V1,
+		       0, 0 };
+	int r;
+
+	r = sriov_mailbox_send_msg_valid(adev, vf_idx, msg,
+					 ARRAY_SIZE(msg), true);
+
+	return r;
+}
+
+static int sriov_mailbox_hw_init(struct amdgpu_device *adev)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+	int r;
+
+	if (!mailbox->sw_init)
+		return -EINVAL;
+
+	if (!mailbox->irq_registered)
+		return -EINVAL;
+
+	r = amdgpu_irq_get(adev, &mailbox->rcv_irq, 0);
+	if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: enable vf2pf valid irq failed r=%d\n", r);
+		return r;
+	}
+
+	r = amdgpu_irq_get(adev, &mailbox->ack_irq, 0);
+	if (r) {
+		amdgpu_irq_put(adev, &mailbox->rcv_irq, 0);
+		dev_warn(adev->dev,
+			 "SR-IOV mailbox: enable pf2vf ack irq failed r=%d\n", r);
+		return r;
+	}
+
+	if (adev->sriov->nbio_funcs &&
+	    adev->sriov->nbio_funcs->mailbox_reset) {
+		r = adev->sriov->nbio_funcs->mailbox_reset(adev);
+		if (r) {
+			amdgpu_irq_put(adev, &mailbox->ack_irq, 0);
+			amdgpu_irq_put(adev, &mailbox->rcv_irq, 0);
+			dev_warn(adev->dev,
+				 "SR-IOV mailbox: mailbox_reset failed r=%d\n", r);
+			return r;
+		}
+	}
+
+	mailbox->irq_enabled = true;
+	mailbox->hw_init = true;
+
+	return 0;
+}
+
+static int sriov_mailbox_hw_fini(struct amdgpu_device *adev)
+{
+	struct sriov_mailbox *mailbox = &adev->sriov->mailbox;
+
+	if (mailbox->irq_enabled) {
+		amdgpu_irq_put(adev, &mailbox->ack_irq, 0);
+		amdgpu_irq_put(adev, &mailbox->rcv_irq, 0);
+		mailbox->irq_enabled = false;
+	}
+
+	mailbox->hw_init = false;
+	mailbox->rcv_irq_enabled = false;
+	mailbox->ack_irq_enabled = false;
+	mailbox->last_src_id = 0;
+	mailbox->last_vf_idx = 0;
+
+	return 0;
+}
+
+const struct sriov_init_func sriov_mailbox_func = {
+	.name = "mailbox",
+	.sw_init = sriov_mailbox_sw_init,
+	.sw_fini = sriov_mailbox_sw_fini,
+	.hw_init = sriov_mailbox_hw_init,
+	.hw_fini = sriov_mailbox_hw_fini,
+};
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
index b225d91b057b..05d1ca96f8dc 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
@@ -53,7 +53,6 @@ struct sriov_mailbox_vf_state {
 	u32 msg_trn_dw[4];
 	bool rcv_msg_acked;
 	bool trn_msg_valid;
-	bool pending_pf2vf_ack;
 };
 
 struct sriov_mailbox {
@@ -71,7 +70,6 @@ struct sriov_mailbox {
 	u64 dropped_invalid_vf_cnt;
 	/* Serializes mailbox register access and the counters. */
 	spinlock_t lock;
-	struct work_struct work;
 	struct sriov_mailbox_vf_state *state_vf;
 	struct amdgpu_irq_src ack_irq;
 	struct amdgpu_irq_src rcv_irq;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
new file mode 100644
index 000000000000..94dd37110c7a
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
@@ -0,0 +1,221 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include <linux/pci.h>
+
+#include "amdgpu.h"
+#include "sriov.h"
+#include "nbif/nbif_7_10_0_offset.h"
+#include "nbif/nbif_7_10_0_sh_mask.h"
+
+#define NBIF_V7_10_0_MAILBOX_DATA_LEN	4
+
+#define SOC15_REG_OFFSET_NBIO_BLOCK(ip, inst, idx_vf, blk, reg_name) \
+	((idx_vf) == 0 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF0_0_##reg_name) : \
+	((idx_vf) == 1 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF1_0_##reg_name) : \
+	((idx_vf) == 2 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF2_0_##reg_name) : \
+	((idx_vf) == 3 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF3_0_##reg_name) : \
+	((idx_vf) == 4 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF4_0_##reg_name) : \
+	((idx_vf) == 5 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF5_0_##reg_name) : \
+	((idx_vf) == 6 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF6_0_##reg_name) : \
+	((idx_vf) == 7 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF7_0_##reg_name) : \
+	SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF0_0_##reg_name)))))))))
+
+static int sriov_nbif_v7_10_mailbox_irq_enable(struct amdgpu_device *adev,
+					       bool valid_enable,
+					       bool ack_enable)
+{
+	struct sriov_gpuiov *gpuiov = &adev->sriov->gpuiov;
+	u32 gpuiov_enable;
+	u32 gpuiov_mailbox_mask = 0;
+	u32 tmp;
+	unsigned int idx_vf;
+	unsigned int num_vfs = min_t(unsigned int, adev->num_vfs, 8);
+	int r;
+
+	tmp = RREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_INT_CNTL));
+	tmp = REG_SET_FIELD(tmp, BIF_BX_PF0_MAILBOX_INT_CNTL,
+			    VALID_INT_EN, valid_enable ? 1 : 0);
+	tmp = REG_SET_FIELD(tmp, BIF_BX_PF0_MAILBOX_INT_CNTL,
+			    ACK_INT_EN, ack_enable ? 1 : 0);
+	WREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_INT_CNTL), tmp);
+
+	tmp = RREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_INT_CNTL));
+	for (idx_vf = 0; idx_vf < num_vfs; idx_vf++)
+		WREG32(SOC15_REG_OFFSET_NBIO_BLOCK(NBIO, 0, idx_vf, BIF_BX,
+						   BIF_VMHV_MAILBOX), tmp);
+
+	if (!gpuiov->vsec_pos)
+		return 0;
+
+	r = pci_read_config_dword(adev->pdev,
+				  gpuiov->vsec_pos + SRIOV_PCI_GPUIOV_INTR_ENABLE,
+				  &gpuiov_enable);
+	if (r)
+		return r;
+
+	if (valid_enable)
+		gpuiov_mailbox_mask |= SRIOV_PCI_GPUIOV_INTR_MAILBOX_VALID;
+	if (ack_enable)
+		gpuiov_mailbox_mask |= SRIOV_PCI_GPUIOV_INTR_MAILBOX_ACK;
+
+	gpuiov_enable &= ~(SRIOV_PCI_GPUIOV_INTR_MAILBOX_ACK |
+			   SRIOV_PCI_GPUIOV_INTR_MAILBOX_VALID);
+	gpuiov_enable |= gpuiov_mailbox_mask;
+
+	r = pci_write_config_dword(adev->pdev,
+				   gpuiov->vsec_pos + SRIOV_PCI_GPUIOV_INTR_ENABLE,
+				   gpuiov_enable);
+	if (r)
+		return r;
+
+	return 0;
+}
+
+static int sriov_nbif_v7_10_mailbox_get_index(struct amdgpu_device *adev,
+					      unsigned int *vf_idx)
+{
+	u32 tmp;
+
+	if (!vf_idx)
+		return -EINVAL;
+
+	tmp = RREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX0_MAILBOX_INDEX));
+	*vf_idx = REG_GET_FIELD(tmp, BIF_BX0_MAILBOX_INDEX, MAILBOX_INDEX);
+
+	return 0;
+}
+
+static int sriov_nbif_v7_10_mailbox_update_index(struct amdgpu_device *adev,
+						 unsigned int vf_idx)
+{
+	u32 tmp;
+
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	tmp = RREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX0_MAILBOX_INDEX));
+	tmp = REG_SET_FIELD(tmp, BIF_BX0_MAILBOX_INDEX, MAILBOX_INDEX, vf_idx);
+	WREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX0_MAILBOX_INDEX), tmp);
+
+	return 0;
+}
+
+static int sriov_nbif_v7_10_mailbox_rcv_msg(struct amdgpu_device *adev,
+					    unsigned int vf_idx, int offset,
+					    u32 *msg_data)
+{
+	if (!msg_data)
+		return -EINVAL;
+	if (offset < 0 || offset >= NBIF_V7_10_0_MAILBOX_DATA_LEN)
+		return -EINVAL;
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	*msg_data = RREG32(SOC15_REG_OFFSET(NBIO, 0,
+					    regBIF_BX_PF0_MAILBOX_MSGBUF_RCV_DW0) +
+			    offset);
+
+	return 0;
+}
+
+static int sriov_nbif_v7_10_mailbox_trn_msg(struct amdgpu_device *adev,
+					    unsigned int vf_idx, int offset,
+					    u32 msg_data)
+{
+	if (offset < 0 || offset >= NBIF_V7_10_0_MAILBOX_DATA_LEN)
+		return -EINVAL;
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	WREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_MSGBUF_TRN_DW0) +
+	       offset, msg_data);
+
+	return 0;
+}
+
+static int sriov_nbif_v7_10_mailbox_trn_msg_valid(struct amdgpu_device *adev,
+						  unsigned int vf_idx,
+						  bool valid)
+{
+	u32 offset;
+
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	offset = SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_CONTROL) * 4;
+	WREG8(offset, valid ? 1 : 0);
+
+	return 0;
+}
+
+static int sriov_nbif_v7_10_mailbox_ack_msg(struct amdgpu_device *adev,
+					    unsigned int vf_idx)
+{
+	u32 offset;
+
+	if (vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	offset = SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_CONTROL) * 4 + 1;
+	WREG8(offset, 2);
+
+	return 0;
+}
+
+static int sriov_nbif_v7_10_mailbox_reset(struct amdgpu_device *adev)
+{
+	unsigned int vf_idx;
+	unsigned int i;
+	u32 offset;
+	int r;
+
+	for (vf_idx = 0; vf_idx < adev->num_vfs; vf_idx++) {
+		r = sriov_nbif_v7_10_mailbox_update_index(adev, vf_idx);
+		if (r)
+			return r;
+
+		offset = SOC15_REG_OFFSET(NBIO, 0, regBIF_BX_PF0_MAILBOX_CONTROL);
+		WREG32(offset, 0);
+
+		for (i = 0; i < NBIF_V7_10_0_MAILBOX_DATA_LEN; i++) {
+			r = sriov_nbif_v7_10_mailbox_trn_msg(adev, vf_idx, i, 0);
+			if (r)
+				return r;
+		}
+	}
+
+	return 0;
+}
+
+const struct sriov_nbio_funcs sriov_nbif_v7_10_nbio_funcs = {
+	.mailbox_irq_enable = sriov_nbif_v7_10_mailbox_irq_enable,
+	.mailbox_get_index = sriov_nbif_v7_10_mailbox_get_index,
+	.mailbox_update_index = sriov_nbif_v7_10_mailbox_update_index,
+	.mailbox_rcv_msg = sriov_nbif_v7_10_mailbox_rcv_msg,
+	.mailbox_trn_msg = sriov_nbif_v7_10_mailbox_trn_msg,
+	.mailbox_trn_msg_valid = sriov_nbif_v7_10_mailbox_trn_msg_valid,
+	.mailbox_ack_msg = sriov_nbif_v7_10_mailbox_ack_msg,
+	.mailbox_reset = sriov_nbif_v7_10_mailbox_reset,
+};
diff --git a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.h b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.h
new file mode 100644
index 000000000000..5c6656428ff7
--- /dev/null
+++ b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __SRIOV_NBIF_V7_10_H__
+#define __SRIOV_NBIF_V7_10_H__
+
+#include "sriov.h"
+
+extern const struct sriov_nbio_funcs sriov_nbif_v7_10_nbio_funcs;
+
+#endif
-- 
2.34.1

