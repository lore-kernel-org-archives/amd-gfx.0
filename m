Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F55606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 06:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WFFXAUgE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C76FE10E61E;
	Wed,  9 Dec 2026 06:30:27 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011034.outbound.protection.outlook.com [52.101.52.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E66910E61E
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 06:30:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oDDFMdlc4Yzyu9dQUMkkubXG1rdjKelUFZm2Q5WzsVC95Nmv1FGGMOMQWZI95+gRhzq0F975wG+7Ba2Memno9/m3rIWNbunNLUzEi1ipJAMtrCKNI/WNDtqoLK10+rafW/pj+l2+4RNwgJ0djcmCV0jLJ1Z/HtmuZO6ci20Ga6S/ZK/3zJmmozvThE8TGQq3s0Hw45wqKxICq8soDSCACeBWOul60Eoi2p4378MSxatXyY9o6c1N91OcG4reDBypXAiB7noVt4OyXF7YXmDfJ++dJRBQVwxcl1iP1U+Re1eb51qYwVm8ckwRwXTeIPyf3CBSvJ6/32E2zcRXjQ5GfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DoHqUJDq3T3a3I40IZssiTSpnsWRk0tSjYZL5jHfHn4=;
 b=v9pRtHohnEJNZcg/RORaaExG8vxzSAsNbxSm4kpaSn7rKYcswqzEuzR+SBEsJKYlQ6LQ0rF0FwZThyxyTV7MJ1hH7s2nKPySwFQSiKNDrFrSJkxGXYRAhGASjAWBT3PaYXgOTXMC2IcC8SmJHnA1rw9FWcJ0vnYh39SGi3w8ANNhW9MlbhN8iSE92pIar5uGOL5/v0EFjOxSlCtFRWL8GxqYarsf8H83IoKhloo2Bouyv5O+4SKGqgoqqCEkeD/hdVza1KM5Pyy7+sJ2aTSMI07tucp50tjOJLhc4XL2dSrEIBcy63B1LlHiWiRjmrMcNKqdLHj+7sBX0m1VPZ+k7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DoHqUJDq3T3a3I40IZssiTSpnsWRk0tSjYZL5jHfHn4=;
 b=WFFXAUgEC8UWJv1W6eOjVtZOAJBU5K5HBVLghm3aKyU6GUo/N2AdujhvRRE1WHUL9FfU+ORZoGzzUXJchk7oqubcZS3auNQ0gB57bP7uwPGIFs5iqQOMWwhKkWYvO6jwzM61/D1Ck6NQCgCAYNKr+NIebZe4In1NBBTowu1CAMA=
Received: from DS1P223CA0015.NAMP223.PROD.OUTLOOK.COM (2603:10b6:8:44e::19) by
 CY8PR12MB7682.namprd12.prod.outlook.com (2603:10b6:930:85::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 9 Dec 2026 06:30:11 +0000
Received: from DM3PEPF000265B1.namprd02.prod.outlook.com
 (2603:10b6:8:44e:cafe::62) by DS1P223CA0015.outlook.office365.com
 (2603:10b6:8:44e::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 06:30:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B1.mail.protection.outlook.com (10.167.23.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 06:30:11 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 00:30:09 -0600
Received: from yubiwang-dev-linux.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Wed, 9 Dec 2026 00:30:08 -0600
From: YuBiao Wang <YuBiao.Wang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Emily.Deng@amd.com>, <Lijo.Lazar@amd.com>
CC: <Christian.Koenig@amd.com>, <Victor.Skvortsov@amd.com>, YuBiao Wang
 <YuBiao.Wang@amd.com>
Subject: [PATCH v3] drm/amdgpu: Read nv mailbox payload before acking the host
Date: Wed, 9 Dec 2026 14:30:02 +0800
Message-ID: <20261209063002.3255021-1-YuBiao.Wang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
References: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B1:EE_|CY8PR12MB7682:EE_
X-MS-Office365-Filtering-Correlation-Id: f5513624-c9c1-44a5-6ec7-08df55bde067
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|261022105027099003|10067099003|261028144727099003|261021123027099003|56012099006|261102123227099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: s/OmT1odv8gRJEeBwI+NTawLwKUvDFjLA26V4pPTcVS07OmFSMW6Htkiytdr7kfvdhJ5sqXAn8nj1npc52AP6w3YyDNw4zDGk0A6XZPmLqtnu4EVs+WVjM9LT9CGl4I3ftzOs0+hIOOlO8YwwSIxXLBjQGQc3rAUsVlYh3jwGviNNMMPeWznjsACtu1a1hyTmMOL5DEr6obpd2DuPavoqGasub76Ayrn3IgC5Ci3iQRICIqKAFHnPJgfcoISmnjvIMD98pueJrBFk0N5zDxXsADvSwb1CQs+uIzB/HEftqVTYkBFNOwYv+hzuGRcOW3+r94wgIozoWtSalJrE0eSXk1JWdX0p2u9ysJSnccgXTlSYSxy6VNEQNxGmNX2ZGH5fiC6oEXqoNSz4/5c+aHx4P3n+Uoj1kMESaB5Y6cJmbJbsdqxWdc456+oObHCJNCVIWbAcwQ63kvsmuxSIPrQIO3aZGcKPWC8F/9I+QP6ZjZi79oblLpZXG5JQy4AZaPJ3AJxq5wm9afdy4GrNyMatAKRaxA8q4dA0Qc9S3OQ1KetKRNvQjUNHAhVuA6P5I5ZzshrpsQZvepOUi6kOEvSsgUqUGbeQILy3riIRumbKjb07xTPAcbS4yOaiv2EtqfkzUNRMDYYXV50uZSuvZEubxxt8vfl7yg2crPUaJ5aQrZmVjMW+tig6Z5Z9S1ywSD4jwGdvZvhyTlN98CNEUPWaQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(261022105027099003)(10067099003)(261028144727099003)(261021123027099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aEuU+s154k4OhlObg1PWkPoG/jjxoGwtvqVJTsxV0wmFitS5pMwbCEG2ynP2oAs2r+yTfiEUfZhmG0Qd035C04wD3MNaklUVLLgJp2y+ut1obcbAxXQ0kLaoCLpieZuW2u2klRGPeYK3AuIJbepOn48GZ4NiCg7ocNJQgIdc6/gAYYh3U9eriMwDkB3UrfyoCE++DQektJnEZd3yjhbWquEME5EsnSCrtrDdQUjB5k1F2GVapWGZ2TEmvccPsrkimUAhvhPLHo/ImTYBZk0SToLHp1b13LUoVYUeCXoVqWARySCUF/JbxJdtaHv12ML+ovCqG+56TUpLbZHQG62X2SuOBXoLI5LFHyCtK1V660hUzpOvrlOqNTCkajdC8ENwW7HO0wQ2Vx1GIhi2bcIpJONnrHWnRWRrUio5UMwW4FjWEhQsYcQjxXWMiAdIsA8d
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 06:30:11.1214 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f5513624-c9c1-44a5-6ec7-08df55bde067
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7682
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
v3: drop the dw1/dw2 locals in the PTL path
v2: add NV_MAILBOX_RCV_MSG_VALID define for the RCV_MSG_VALID bit (Lijo, Emily)

 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 51 +++++++++++++++------------
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h |  1 +
 2 files changed, 29 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
index f6e99b07c074..9aff187acad3 100644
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
@@ -293,25 +302,21 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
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
-			u32 status = AMD_SRIOV_PTL_UNPACK_STATUS(dw1);
+			u32 status = AMD_SRIOV_PTL_UNPACK_STATUS(msg[1]);
 
 			if (status == AMD_SRIOV_RESP_UNSUPPORTED) {
 				r = -EOPNOTSUPP;
 			} else if (status == AMD_SRIOV_RESP_FAIL) {
 				r = -EIO;
 			} else {
-				adev->virt.ptl_state = AMD_SRIOV_PTL_UNPACK_STATE(dw1);
-				adev->virt.ptl_pref_format1 = AMD_SRIOV_PTL_UNPACK_FMT1(dw2);
-				adev->virt.ptl_pref_format2 = AMD_SRIOV_PTL_UNPACK_FMT2(dw2);
+				adev->virt.ptl_state = AMD_SRIOV_PTL_UNPACK_STATE(msg[1]);
+				adev->virt.ptl_pref_format1 = AMD_SRIOV_PTL_UNPACK_FMT1(msg[2]);
+				adev->virt.ptl_pref_format2 = AMD_SRIOV_PTL_UNPACK_FMT2(msg[2]);
 			}
 		}
 	}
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

