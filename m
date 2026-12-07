Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC04D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0Jp/ze0x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BFE110F171;
	Mon,  7 Dec 2026 10:20:34 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011007.outbound.protection.outlook.com [52.101.57.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95A7A10F171
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:20:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W21uIQfkUnS5/N7DLjgMhpttSEte5MJVKmyV7vs0GSm8g2zxjmjEu0eBFaBqeBXGbzeLRi9biU1Ruia0hrp5lHb4wEMiLpVjDTelxeeyVRVYYU0HTGoaXqtJueATXpd1BPEOVuklBztd/d2GNrd4loj33IshTfaMHLnGvDPN3XPncuUhJg98/7SWHyETwmz+ZqJBQm+HCCCO4YUk0vmmXfgQfMfgKr4reCFKz/fMm5vZ4v8xyyM3OVRV0hluTdXj+O1IfcES6K1iSC6+hJfOhtE3SQcmCoIWHUQH/gG2vNhrrWCG1WqdpJ5X9PmVhAmyohGh5B3hRm8TjKvHIpNVtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Sep2SqG433dXWy53GRIn8C7blwvLvi+dKDLGTOvQn8=;
 b=uSkOE+wwkCp2Ytxt2i2tI5kh6DK5GPPahjD22iATXZ8HZchTNXYGc9fhmCHj1GpL7vy17EYIxHs92cpvCoiC3Z2jHI7tvXYiASUCITCR9N2nL0VvE1LnCmLq05POZbIQZluL+0iouYNXjePy6d3wwJ6gdW+ixQz5ZTYhwIXKrJBllZJmQruNnlDnf6hoB2PR7/tmm5n8Xlg6DrEjoFfg5Rp2Hrz7W25yMZ6vJvHtLk7ntkgmgD/ObH1G2Msk30bILaCiooTFEeRkgULj7bo/A1wdY/UB2u2wssZyCfzs3ALUG83yoFy1IYqGzTMwU5yv8CjcSkXz/I0wvzjvbWqLqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Sep2SqG433dXWy53GRIn8C7blwvLvi+dKDLGTOvQn8=;
 b=0Jp/ze0x2MhqB4H54EQWP7XwMuvJ2jgJzyac22dW7PCyb2bD+kJA6uT9Nc1rSBHao1EW+WNCB9aJS5X33zS6Ko1TulPavfRXpzf2MZ0+9t7DAc/IDCUCgdr9FrpSw2XLv8VbaEk93tKDcX0zPct6MRiNQp69SUfyvkv22WnvYuM=
Received: from MN2PR18CA0024.namprd18.prod.outlook.com (2603:10b6:208:23c::29)
 by SJ2PR12MB9007.namprd12.prod.outlook.com (2603:10b6:a03:541::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:20:21 +0000
Received: from MN1PEPF00079400.namprd05.prod.outlook.com
 (2603:10b6:208:23c:cafe::12) by MN2PR18CA0024.outlook.office365.com
 (2603:10b6:208:23c::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:20:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF00079400.mail.protection.outlook.com (10.167.249.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:20:20 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:20 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:20:19 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 27/69] drm/amd/sriov: load DFC firmware on
 SR-IOV PF for psp 15.0.3
Date: Mon, 7 Dec 2026 18:20:18 +0800
Message-ID: <85797abade482234eb6e0358ecd9f624ddb699d5.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF00079400:EE_|SJ2PR12MB9007:EE_
X-MS-Office365-Filtering-Correlation-Id: b61bf476-466d-428d-6829-08df544bb2a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 2GtyDeau0SmFH+czgoHNTwxLIM8Ja0jlYmwknvG75rihX7veIZUA16jmCQhLLnE7XImZDz5DrciPnK6ChjzMnpdgeg4pi49h85rOkdO21upnyfPButcPKhTaPS4r66DBmnuVbBQzEdY5NrtOwYlHyEgOprxUlqY6u638TvQLm9Xso34oFLRB/EGmpJoNHoGGiU0oSHzHHSuK5kwINv7EDVFygdcn5gAX7nL7OftaE07Qq/08QGP70WZjBmNPTHhXa1tY3jzl4U+PY2waW5jeS2K2tR47NHpzuBHfzx8b3hAW5hhBQektK5SRrGgExiS/eCpiXKeCfY9TLgTWt6rL+TADO0NPmEohyUu5PWysDZ+uX1nCSReLYN8U0dVjRDmUKM5cYzWOSt3Mlg5T8T6dfJy2cMJOnTd7JojuEnBrNns5W3Rxko11hrhmj+bRHCJlTkBqWCVwZznS4c68vT4gMFydhte/50qTztk59Rsnc6pKf1+CoZy1RukYzllkA/gzsF0WPgEfKIl537R/tfw7OkNVNyuL93pRu3xBIDMsdnigzQj1Ondf6vxC16wHZs4t+h+8jGy1HF5Kkuente7P+AB3w4D9rnuSsWqZr+RgaDGHV3QdC5nY6FrzumCedMHxz3i7r9WwdSP2HdtY/g9iTQjqF37dfIMpoDjdSH3BgAafDtQJA/2pDZnMy77Fbkz+CBIZB2SQJRBshenUi4d9jA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XHiam7I/+P7AYWZAmyCSke5k1bYMGbmumbMtQRQ2rt4iE+8cYzbHnIoOvJz5CTcFbRxjbMVCoHEExbbM97tFOIz2jHhN62wxXU5Ot+3nq+B8TOVIR1NamGY+xL+3cc/NDGK1hX73uCTPv419kryHcOuvJz5BaunYBMTrgxefRuY4i6bCrVOarP4Aeq9uWJSRWOmwrJn5xqnWZV9fcf12YbCqNNPzFyBPngYfcC9R2YX4ELjlumeM93VnQAwGi+vY0dJpgYjYbBVCu/2ibehJEwCDzjO4g6g1P7znuFvR0l9VD7O7GfSRiE8LxyDhIPtIV0NiBp5VKZI3envHZH6dYw9bA9ECx0gd5R93M2ts5oLJiz4AaW3CBgSR6p8ZVBJBZAGeTTqoXORUTYr3NWTVFNiXermwSmTwSZP/ilvmD7CGgL1pQlFzbIqIsqRl5RNp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:20:20.5838 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b61bf476-466d-428d-6829-08df544bb2a4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF00079400.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9007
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

[why]
The psp 15.0.3 PF needs the signed DFC compatibility table loaded
through PSP so guest firmware policy is in place before SR-IOV
services run. Without it, PF init has no DFC package on the existing
IP FW path. The psp 15.0.3 DFC package wraps the signed PSP blob
with a common_firmware_header so amdgpu_ucode_request can validate
size_bytes.
Treating the whole file as the PSP image would submit the amdgpu header.

[how]
Add GFX_FW_TYPE_DFC_FW (61) and AMDGPU_UCODE_ID_DFC. On SR-IOV PF,
psp_v15_0_3 requests amdgpu/psp_15_0_3_dfc.bin as REQUIRED and submits
the payload via LOAD_IP_FW after non-PSP firmware (and again on
resume). Parse ucode_size_bytes and ucode_array_offset_bytes like other
IP firmware and deliver only the signed payload to PSP.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c   | 58 ++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h   |  5 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c |  7 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h |  1 +
 drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h   |  1 +
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c  |  9 ++++
 6 files changed, 80 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index 9138095a3bd7..c73bf1950007 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -769,6 +769,7 @@ static int psp_sw_fini(struct amdgpu_ip_block *ip_block)
 	amdgpu_ucode_release(&psp->asd_fw);
 	amdgpu_ucode_release(&psp->ta_fw);
 	amdgpu_ucode_release(&psp->cap_fw);
+	amdgpu_ucode_release(&psp->dfc_fw);
 	amdgpu_ucode_release(&psp->toc_fw);
 	amdgpu_ucode_release(&psp->iovm_drv_fw);
 	memset(&psp->iovm_drv, 0, sizeof(psp->iovm_drv));
@@ -3694,6 +3695,9 @@ int amdgpu_psp_get_fw_type(struct amdgpu_firmware_info *ucode,
 	case AMDGPU_UCODE_ID_CAP:
 		*type = GFX_FW_TYPE_CAP;
 		break;
+	case AMDGPU_UCODE_ID_DFC:
+		*type = GFX_FW_TYPE_DFC_FW;
+		break;
 	case AMDGPU_UCODE_ID_SDMA0:
 		*type = GFX_FW_TYPE_SDMA0;
 		break;
@@ -4253,10 +4257,30 @@ static int psp_load_non_psp_fw(struct psp_context *psp)
 	return 0;
 }
 
-static int psp_load_fw(struct amdgpu_device *adev)
+static int psp_load_dfc_fw(struct psp_context *psp)
 {
+	struct amdgpu_device *adev = psp->adev;
+	struct amdgpu_firmware_info *dfc_ucode;
 	int ret;
+
+	if (!amdgpu_sriov_pf(adev))
+		return 0;
+
+	dfc_ucode = &adev->firmware.ucode[AMDGPU_UCODE_ID_DFC];
+	if (!dfc_ucode->fw)
+		return 0;
+
+	ret = psp_execute_ip_fw_load(psp, dfc_ucode);
+	if (ret)
+		dev_err(adev->dev, "PSP load DFC failed!\n");
+
+	return ret;
+}
+
+static int psp_load_fw(struct amdgpu_device *adev)
+{
 	struct psp_context *psp = &adev->psp;
+	int ret;
 
 	if (amdgpu_sriov_vf(adev) && amdgpu_in_reset(adev)) {
 		/* should not destroy ring, only stop */
@@ -4279,6 +4303,10 @@ static int psp_load_fw(struct amdgpu_device *adev)
 	if (ret)
 		goto failed1;
 
+	ret = psp_load_dfc_fw(psp);
+	if (ret)
+		goto failed1;
+
 	ret = psp_asd_initialize(psp);
 	if (ret) {
 		dev_err(adev->dev, "PSP load asd failed!\n");
@@ -4482,6 +4510,10 @@ static int psp_resume(struct amdgpu_ip_block *ip_block)
 	if (ret)
 		goto failed;
 
+	ret = psp_load_dfc_fw(psp);
+	if (ret)
+		goto failed;
+
 	ret = psp_asd_initialize(psp);
 	if (ret) {
 		dev_err(adev->dev, "PSP load asd failed!\n");
@@ -5219,6 +5251,30 @@ int psp_init_cap_microcode(struct psp_context *psp, const char *chip_name)
 	return err;
 }
 
+int psp_init_dfc_microcode(struct psp_context *psp, const char *chip_name)
+{
+	struct amdgpu_device *adev = psp->adev;
+	struct amdgpu_firmware_info *info;
+	int err;
+
+	if (!amdgpu_sriov_pf(adev))
+		return 0;
+
+	err = amdgpu_ucode_request(adev, &psp->dfc_fw, AMDGPU_UCODE_REQUIRED,
+				   "amdgpu/%s_dfc.bin", chip_name);
+	if (err) {
+		dev_err(adev->dev, "fail to initialize dfc microcode\n");
+		return err;
+	}
+
+	info = &adev->firmware.ucode[AMDGPU_UCODE_ID_DFC];
+	info->ucode_id = AMDGPU_UCODE_ID_DFC;
+	info->fw = psp->dfc_fw;
+	adev->firmware.fw_size += ALIGN(psp->dfc_fw->size, PAGE_SIZE);
+
+	return 0;
+}
+
 int psp_config_sq_perfmon(struct psp_context *psp,
 		uint32_t xcp_id, bool core_override_enable,
 		bool reg_override_enable, bool perfmon_override_enable)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
index 1ed66754c9bf..252ae2949fde 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
@@ -468,6 +468,9 @@ struct psp_context {
 	/* cap firmware */
 	const struct firmware		*cap_fw;
 
+	/* dfc firmware (SR-IOV PF) */
+	const struct firmware		*dfc_fw;
+
 	/* rl firmware */
 	const struct firmware		*rl_fw;
 
@@ -701,6 +704,8 @@ int psp_init_ta_microcode(struct psp_context *psp,
 			  const char *chip_name);
 int psp_init_cap_microcode(struct psp_context *psp,
 			  const char *chip_name);
+int psp_init_dfc_microcode(struct psp_context *psp,
+			   const char *chip_name);
 int psp_get_fw_attestation_records_addr(struct psp_context *psp,
 					uint64_t *output_ptr);
 int psp_update_fw_reservation(struct psp_context *psp);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
index ea829284b04f..714ef1b69eda 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
@@ -719,6 +719,8 @@ const char *amdgpu_ucode_name(enum AMDGPU_UCODE_ID ucode_id)
 		return "DMCUB";
 	case AMDGPU_UCODE_ID_CAP:
 		return "CAP";
+	case AMDGPU_UCODE_ID_DFC:
+		return "DFC";
 	case AMDGPU_UCODE_ID_VPE_CTX:
 		return "VPE_CTX";
 	case AMDGPU_UCODE_ID_VPE_CTL:
@@ -1044,6 +1046,11 @@ static int amdgpu_ucode_init_single_fw(struct amdgpu_device *adev,
 			ucode->ucode_size = ucode->fw->size;
 			ucode_addr = (u8 *)ucode->fw->data;
 			break;
+		case AMDGPU_UCODE_ID_DFC:
+			ucode->ucode_size = le32_to_cpu(header->ucode_size_bytes);
+			ucode_addr = (u8 *)ucode->fw->data +
+				le32_to_cpu(header->ucode_array_offset_bytes);
+			break;
 		case AMDGPU_UCODE_ID_IMU_I:
 			ucode->ucode_size = le32_to_cpu(imu_hdr->imu_iram_ucode_size_bytes);
 			ucode_addr = (u8 *)ucode->fw->data +
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
index d0ded2c784b8..c750b5ade567 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
@@ -555,6 +555,7 @@ enum AMDGPU_UCODE_ID {
 	AMDGPU_UCODE_ID_P2S_TABLE,
 	AMDGPU_UCODE_ID_JPEG_RAM,
 	AMDGPU_UCODE_ID_ISP,
+	AMDGPU_UCODE_ID_DFC,
 	AMDGPU_UCODE_ID_MAXIMUM,
 };
 
diff --git a/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h b/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h
index 7b8fc65423fc..5eb9523c7c8a 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h
+++ b/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h
@@ -289,6 +289,7 @@ enum psp_gfx_fw_type {
 	GFX_FW_TYPE_SDMA6                           = 56,   /* SDMA6                    MI      */
 	GFX_FW_TYPE_SDMA7                           = 57,   /* SDMA7                    MI      */
 	GFX_FW_TYPE_VCN1                            = 58,   /* VCN1                     MI      */
+	GFX_FW_TYPE_DFC_FW                          = 61,   /* DFC_FW                   SRIOV   */
 	GFX_FW_TYPE_CAP                             = 62,   /* CAP_FW                           */
 	GFX_FW_TYPE_SE2_TAP_DELAYS                  = 65,   /* SE2 TAP DELAYS           NV      */
 	GFX_FW_TYPE_SE3_TAP_DELAYS                  = 66,   /* SE3 TAP DELAYS           NV      */
diff --git a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
index 9aa5d9e6bfdf..b685e6ef21d8 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
@@ -34,6 +34,7 @@
 MODULE_FIRMWARE("amdgpu/psp_15_0_3_sos.bin");
 MODULE_FIRMWARE("amdgpu/psp_15_0_3_sos_sriov.bin");
 MODULE_FIRMWARE("amdgpu/psp_15_0_3_ta.bin");
+MODULE_FIRMWARE("amdgpu/psp_15_0_3_dfc.bin");
 
 /* For large FW files the time to complete can be very long */
 #define USBC_PD_POLLING_LIMIT_S 240
@@ -68,6 +69,11 @@ static int psp_v15_0_3_init_microcode(struct psp_context *psp)
 		err = psp_init_ta_microcode(psp, ucode_prefix);
 		if (err)
 			return err;
+		if (amdgpu_sriov_pf(adev)) {
+			err = psp_init_dfc_microcode(psp, ucode_prefix);
+			if (err)
+				return err;
+		}
 		break;
 	default:
 		BUG();
@@ -716,6 +722,9 @@ static int psp_v15_0_3_get_fw_type(struct amdgpu_firmware_info *ucode,
 	case AMDGPU_UCODE_ID_CAP:
 		*type = GFX_FW_TYPE_CAP;
 		break;
+	case AMDGPU_UCODE_ID_DFC:
+		*type = GFX_FW_TYPE_DFC_FW;
+		break;
 	case AMDGPU_UCODE_ID_SDMA_RS64:
 		*type = GFX_FW_TYPE_SDMA0;
 		break;
-- 
2.34.1

