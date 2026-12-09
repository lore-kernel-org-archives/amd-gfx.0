Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE95A606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 03:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oFyzQqSm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81E2010E4FD;
	Wed,  9 Dec 2026 03:34:18 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012005.outbound.protection.outlook.com [52.101.48.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D95A410E32F
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 03:34:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CwZbALEeXaMqVrlbJZ96YYVQiW7mWNO1M35a3mTCjs73A3dEPwyw2rV6H5uCydtV1eq2+MGPs88EincbtZWadw+5SCwAJUhox96A5btdFvA/uivJAO/d4lJPJByPF852TykmhamSC0NndJBSot8ODostk22ECRiTQ9gYD/zIMQECX3CAryoppKtgiQArHrCkG5zEMLR++xkZmdzU/zlEZ0UzBQEkqO5IsDvfYq1uanGVOx1iH505vPqpI82B1tswPlS3Jk8/szApYYYKPqR/AjEbX1lVHYw+5JGFsghsJSJQ0UEHpeu4/zC5BFMKLtTfIY+XE2eWiktvK7qlkYl8sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wS0nBMB001rmkFGFgODJgNJS43kUoHpX9shT+vUyNRM=;
 b=ozNI0WxSr8udxi+kS0mfcqjHIVsmmQVwoI/N4PYWiMUZCMuUJE+ywZCFQl/s2W7Rn82tDqfzeV6+8b2KGnbZhT5Y8zUsDadQG20fH0HlnV0cxW8FgcvvJHNaAgTwkhNMr+tUGlptiwZdnkao6bsjgQDI1pRqhr6Vim2ZPyCBu5TZMEbLxArex1jKzqHjGdwZXbf6wEcZUgzvtGKelS0Ad5dLLAJrd8aHk5c/l7dJ5ZZnfS77kL5Bf3qAPe1wif04+CHoVRdJbT+vViEkI/eX4M/abqYHO+tmLqdXGPK0r1MZ6OJIhL4WcXOcZqUkpoKgFmj1a+UTZ6GO5nRR23r0iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wS0nBMB001rmkFGFgODJgNJS43kUoHpX9shT+vUyNRM=;
 b=oFyzQqSmY4jc8WF9pPP1SwBbPanO/DqcRbDiMNrpIxA1+1urdiKNARIGFb6fjNPsTwHYwKsg0bUsHj03DHfZS6TvQQKxw4sjU9cKVq+nzgce1smn9LfaNM4YpguSAyIhbHsUTGe6GSC/9Mj1+B6ZfoUemyTj17RXJyu1hoswMWY=
Received: from BN9PR03CA0491.namprd03.prod.outlook.com (2603:10b6:408:130::16)
 by BL1PR12MB5849.namprd12.prod.outlook.com (2603:10b6:208:384::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 03:34:06 +0000
Received: from BN7PEPF000000A2.namprd04.prod.outlook.com
 (2603:10b6:408:130:cafe::a1) by BN9PR03CA0491.outlook.office365.com
 (2603:10b6:408:130::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 03:34:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN7PEPF000000A2.mail.protection.outlook.com (10.167.248.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 03:34:06 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 21:34:04 -0600
Received: from yubiwang-dev-linux.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Tue, 8 Dec 2026 21:34:02 -0600
From: YuBiao Wang <YuBiao.Wang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Emily.Deng@amd.com>, <Lijo.Lazar@amd.com>
CC: <Christian.Koenig@amd.com>, <Victor.Skvortsov@amd.com>, YuBiao Wang
 <YuBiao.Wang@amd.com>
Subject: [PATCH v2] drm/amdgpu: Read nv mailbox payload before acking the host
Date: Wed, 9 Dec 2026 11:34:02 +0800
Message-ID: <20261209033402.3214463-1-YuBiao.Wang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
References: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A2:EE_|BL1PR12MB5849:EE_
X-MS-Office365-Filtering-Correlation-Id: cf59828e-72c4-445e-d0aa-08df55a5472a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261009223027099003|56012099006|18002099003|22082099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4nRXZpoAAqSoHjWSJO0fauPsOPM/C+0p7plVpJ4HGuC3Ti3iX5XTrnQQAcZ2pivSat1FnEVTkR9yWqSaIWISike90usNDl842eJA6CcdHt98K367CA7GE7PykzIjSoKWw2JFzHoDSHMemoFGE/hX75U/+j4KyUtw7wudDrqv12Hi3lfHDn3oQjKEZaDhrZwUsv0pX/R99jcbAAKEgvr1dWna945pB0dAh28mAvFYEZ+ZRWdsbXzRdfHBGMxS6JTSXEN8THnGNpJdsReozX1P83BgXLzlBCOhaGBTkLr9l7OM5JD1KeZvr0jWbU9+ksoQOwm7fjS/E5nTVq/P+iXtXenFIsMgBTSXjum/k7wy1u7YYA6OS+E5PtlIgHZUuc6DNQCyC++G/EtIjrvOajdTW8DyKIsOrr4AG192FKv4xlWoK2fmZyZoDS9uvoja/lz4kF600oeTNSpL8bFfly6PihMUx1KZphPtDZqeElJqoh4bO90TapMQtl6+d/Ioe4mAfqLQS5OCCSj7g0ZHYMyRS5zDoF59LO7R0Ey/nwOllYf9H9d1MplNuIQ3WOk0VFPNOT7F6yyJX/+WQU+Q92UF6qTKsiMQTMCirL4DniTazi1RhrHYxnU8aeN4S6nxxOsr62NqlnQW1+94KRZaVI7AioiQkAc+kBKJ+2SBYdl4SPuZsFMSA9O3Dil9Kn6EGO6o0/TlbLA+lT6Mmww5FUuCdA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(56012099006)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cuLTSbv+UyOEcMI4ahSj7Ng0pjy6OUghziVI+o1mwyQCQWM2Cx89QhH8Zq1HJPAvGBgD2u9AubUfE9BA7nSDKD4N67kTdBra2tkYxBsq3IZvx/Rt5BlqKCX6a7Xzuzofm3nkPISBhSJMG817X1SRdTuTExEJ5oQ758uYmxIT8CqNZ4m846wc4cUh4NMxKvqiIu4KyqeL8CTnGngb9FnIn2cTI5XCUe4NnmU7Finofc65Xw7zgi8BPMdOxhZxwwrH1PpUQe+CxNJtWcLgg1SOQMwOV9nqnKfaPSRCCr8m5ZE5ckRx8yB8cwjseWLk6wvsrGuigugWbPvGuLGnTyO+WRdTgDIe9q1HexWE6RVNbNF09tv0qRR+K4AhYUl0Yot2JPFBt8Zz9vjavSr7FPfb9FFsTYiuPdzakd81AOlvGISCc9VIFbiQFmv/iuclXCFz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 03:34:06.1422 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cf59828e-72c4-445e-d0aa-08df55a5472a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5849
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

The VF accepts a host message as soon as RCV_DW0 matches, without
checking RCV_MSG_VALID, and reads DW1-DW3 only after acking, by which
time the host may have cleared the buffer, so multi-dword replies such
as the CRIT_REGION_V3 size can be read as 0. Wait for RCV_MSG_VALID and
snapshot DW0-DW3 before sending the ack.

Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
---
v2: add NV_MAILBOX_RCV_MSG_VALID define for the RCV_MSG_VALID bit (Lijo, Emily)

 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 45 ++++++++++++++++-----------
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h |  1 +
 2 files changed, 27 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
index f6e99b07c074..0ced170cd1ca 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
@@ -59,11 +59,14 @@ static enum idh_event xgpu_nv_mailbox_peek_msg(struct amdgpu_device *adev)
 
 
 static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device *adev,
-				   enum idh_event event)
+				   enum idh_event event, u32 *msg)
 {
 	int r = 0;
 	u32 reg;
 
+	if (!(RREG8(NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE) & NV_MAILBOX_RCV_MSG_VALID))
+		return -ENOENT;
+
 	reg = RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW0);
 	if (reg == IDH_FAIL)
 		r = -EINVAL;
@@ -72,6 +75,12 @@ static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device *adev,
 	else if (reg != event)
 		return -ENOENT;
 
+	/* host clears the msg buffer once it sees the ack */
+	msg[0] = reg;
+	msg[1] = RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1);
+	msg[2] = RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
+	msg[3] = RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
+
 	xgpu_nv_mailbox_send_ack(adev);
 
 	return r;
@@ -123,7 +132,8 @@ static void xgpu_nv_set_unrecov_err(struct amdgpu_device *adev)
 	dev_err(adev->dev, "VF is in an unrecoverable state. Runtime Services are halted.\n");
 }
 
-static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event event)
+static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event event,
+			    u32 *msg)
 {
 	int r;
 	uint64_t timeout, now;
@@ -132,7 +142,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event event)
 	timeout = now + NV_MAILBOX_POLL_MSG_TIMEDOUT;
 
 	do {
-		r = xgpu_nv_mailbox_rcv_msg(adev, event);
+		r = xgpu_nv_mailbox_rcv_msg(adev, event, msg);
 		if (!r) {
 			dev_dbg(adev->dev, "rcv_msg 0x%x after %llu ms\n",
 					event, NV_MAILBOX_POLL_MSG_TIMEDOUT - timeout + now);
@@ -197,6 +207,7 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 {
 	struct amdgpu_virt *virt = &adev->virt;
 	int r = 0, retry = 1;
+	u32 msg[4] = {0};
 	enum idh_event event = -1;
 
 	mutex_lock(&virt->access_req_mutex);
@@ -249,7 +260,7 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 	}
 
 	if (event != -1) {
-		r = xgpu_nv_poll_msg(adev, event);
+		r = xgpu_nv_poll_msg(adev, event, msg);
 		if (r) {
 			if (retry++ < 5)
 				goto send_request;
@@ -261,15 +272,15 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 				adev->virt.xchg.req_init_data_ver = 0;
 		} else {
 			if (req == IDH_REQ_GPU_INIT_DATA) {
-				switch (RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1)) {
+				switch (msg[1]) {
 				case GPU_CRIT_REGION_V2:
 					adev->virt.xchg.req_init_data_ver = GPU_CRIT_REGION_V2;
-					adev->virt.xchg.header.offset = RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
-					adev->virt.xchg.header.size_kb = RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
+					adev->virt.xchg.header.offset = msg[2];
+					adev->virt.xchg.header.size_kb = msg[3];
 					break;
 				case GPU_CRIT_REGION_V3:
 					adev->virt.xchg.req_init_data_ver = GPU_CRIT_REGION_V3;
-					adev->virt.xchg.size = RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
+					adev->virt.xchg.size = msg[2];
 					break;
 				default:
 					adev->virt.xchg.req_init_data_ver = GPU_CRIT_REGION_V1;
@@ -279,12 +290,10 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 				}
 			}
 			if (req == IDH_REQ_GPU_INIT_XCHG_REGION) {
-				switch (RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1)) {
+				switch (msg[1]) {
 				case GPU_CRIT_REGION_V3:
-					adev->virt.xchg.header.offset =
-						RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
-					adev->virt.xchg.header.size_kb =
-						RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
+					adev->virt.xchg.header.offset = msg[2];
+					adev->virt.xchg.header.size_kb = msg[3];
 					break;
 				default:
 					break;
@@ -293,15 +302,13 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 		}
 
 		/* Retrieve checksum from mailbox2 */
-		if (req == IDH_REQ_GPU_INIT_ACCESS || req == IDH_REQ_GPU_RESET_ACCESS) {
-			adev->virt.xchg.checksum_key =
-				RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
-		}
+		if (req == IDH_REQ_GPU_INIT_ACCESS || req == IDH_REQ_GPU_RESET_ACCESS)
+			adev->virt.xchg.checksum_key = msg[2];
 
 		/* Retrieve PTL response from mailbox */
 		if (req == IDH_REQ_PTL_UPDATE) {
-			u32 dw1 = RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1);
-			u32 dw2 = RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
+			u32 dw1 = msg[1];
+			u32 dw2 = msg[2];
 			u32 status = AMD_SRIOV_PTL_UNPACK_STATUS(dw1);
 
 			if (status == AMD_SRIOV_RESP_UNSUPPORTED) {
diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
index 39a0284c3c9c..601a062382d0 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
@@ -86,6 +86,7 @@ void xgpu_nv_mailbox_put_irq(struct amdgpu_device *adev);
 
 #define NV_MAIBOX_CONTROL_TRN_OFFSET_BYTE (mmMAILBOX_CONTROL * 4)
 #define NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE (NV_MAIBOX_CONTROL_TRN_OFFSET_BYTE + 1)
+#define NV_MAILBOX_RCV_MSG_VALID BIT(0)
 
 #define mmMAILBOX_MSGBUF_TRN_DW0 0xE56
 #define mmMAILBOX_MSGBUF_TRN_DW1 0xE57
-- 
2.34.1

