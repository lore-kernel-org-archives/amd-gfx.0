Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB35606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 05:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JOC9oiLS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F5BF10E0E0;
	Thu,  3 Dec 2026 05:25:38 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010057.outbound.protection.outlook.com
 [52.101.193.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1ED0E10E0E0
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 05:25:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A3M5sbmAuNOex49vfzhP6oI2nhgdt5XWzhs4JlM1sqGCzw9+C1CUuqd5dK9nfrRqdtp0lKJVop+KybgaPGqzBndANv/91OghpKZqZzCUOCrwDZ7kLq88fr8T5jocoJDzdRDp1kdtrNlMgH6CkdG8/2MxuRR/4s4BR62Be+W7tnH4h/I2o4Es3KE4xPjobhh6Quq6tC39PgWSwSYHW5AsYLmAOI0QJ86DtGPoxrwLJ3KJh3lK7yMPbTR6PbDfxlZWv2OilNQE6pZmlxQ0BLTn0xKCrSHayL159DPf61ebPMxR6g3olZIJP4rR/7cMisS3paXAyDlbTmA3GFkf4h9vTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dwotxFRjKHCM1t67qwZKGZ8mOytdT6EpJmprG+T3M5c=;
 b=oBh0nDD1f4ls7QwXSfv9F3pEKbG4KH3+WRH2+Ist2NeQL19XRNwr0o7lKyVl7jalxn9MWGpZ5Ev0s15O++vFufqPqDGovfaZaFZtT3wNkZE9gwAG6XbsisYFzP37fzSkeD5GmgCoWFgJ/j7feMXx33iUPmamm6riQLBZxRsYnNgGIjT6eVlsYYyLLrhX7aAJzntKnWaM4eOta7U24I6q44j+8xCEIQfI8LQUfjfUhNuOXiX2R8/RfINZ+F+onPh+2+ZHCL0egcUOZm17ZchJm+eHTiMnvgiGs+juOZhZ8bajRgM58cv6R2xMyGZbUXTN3IjxVoL7OSAMjOAg5/g6bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dwotxFRjKHCM1t67qwZKGZ8mOytdT6EpJmprG+T3M5c=;
 b=JOC9oiLSkvw9QZm8mvTr1CqmIVZcJc21poUM3TEBaSVCl2QGrJzGeImlJ3RF1QhRX0P5UQ7ptnJFfzV4tMQfQnsJ+uZFd5PjZNTSYw7jfDdjRTt/cXlzfSvU732958VI4dBpduN2Pr81h11JDk0Df/v4Bun01yZTYhgEHBIkp4s=
Received: from BN0PR04CA0208.namprd04.prod.outlook.com (2603:10b6:408:e9::33)
 by CH1PR12MB9647.namprd12.prod.outlook.com (2603:10b6:610:2b0::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 05:25:28 +0000
Received: from BN7PEPF00000096.namprd03.prod.outlook.com
 (2603:10b6:408:e9:cafe::32) by BN0PR04CA0208.outlook.office365.com
 (2603:10b6:408:e9::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 05:25:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF00000096.mail.protection.outlook.com (10.167.245.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 05:25:25 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 23:25:25 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 23:25:24 -0600
Received: from yubiwang-dev-linux.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Wed, 2 Dec 2026 23:25:23 -0600
From: YuBiao Wang <YuBiao.Wang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <lijo.lazar@amd.com>,
 <victor.skvortsov@amd.com>, YuBiao Wang <YuBiao.Wang@amd.com>
Subject: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the host
Date: Thu, 3 Dec 2026 13:25:17 +0800
Message-ID: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000096:EE_|CH1PR12MB9647:EE_
X-MS-Office365-Filtering-Correlation-Id: 869c45dd-a5d2-484f-36e9-08df50fdd5f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|56012099006|10067099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: /7Guqgwe6CNTkaCDo1BZtUiyXQqSBKFqWf8mkfwixP4Vy533To7KIHqN1foARmwJyzJzhKtd0JRwOp0mcvSPKjIc4piMtEADfWDrHvMmBJbgc5FRxXGQTqkOXiG+rjKyEaVHeEpLE8KSw+nW9Hcrgsy6mi//JGFgenrmlf0jWI+CJ2e8WDI3qVBkC2R005L8AoARoTNucrJnDatNKQoxdNZu3BQKXwIc/8NMzLj+GoHF7lKHsAeVwu1mXGRgsJ37byR6xkYfVTTNKlCadEPFaaQJRKCV6TGzmx+CUsF4ZYn6OrEIGXJ4iXIUHRRRdydH09QkQxzc6iXEyujhXJfbMJADfbSSIwj3aPthCPTJ1WumUCKLJmOQsRy4A9o8HW3XkcdO9zfkQPz+C1d9D3y36a/4MBByUWQQoFaxz7ZbCEAI/H9/UXxFdQsYtp7c8B3eLxQQRoJ8IGgbQRVZg4E+BoJPnE+QjQNgnqfCIiEaEP9gSSrrssNH2wwsGrxL8gtX0jkabFwMMzyqqw2ya84SjsZotVfYAPJ3Qyr0N+wwl5PedtKj5knRP/hkY6KECBgRdwS6AOUjyo+HKlS0QqIj36yswBoL5139gLndLtA+yawqAzahj0PkQadazI8KInM1l3GhvPhh62CEiDaiaRuNofdyw8GiPpMfQyijaCatLMPubrtJ/YUAnZo4KxXuz+ftyPM82zrWrDUlCyMHUtzGxw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(56012099006)(10067099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: negXntxPo4lr5/fwi1Ctnf+h15nDqo0gPSdpFPoLWrPTsaC0B1FJ6YFJ2ITgD+Zor3kOHWH7KCVYZ0B7DtfBQDbN0E23C59/d2Ao4o4lZSxwscKm2njMjzEdZrHRpXa3xgFfsvpMCqT9+9tfBQcIl6xK8vN1HCHRkylzCoQgynhmEwphGS0hkxTHgPWUe/Iv4z8yjkh8QR69V69ywHXtiJerHTFJZYxJlHGun+sx84SQLCPABP8Fk1yMVnItZdFMM3ZewXVYYNIbJfJ6rrMAMul+MYaFD/HdpheiPTYtineDj/4U14nn3r77Yhi5sOMb5aSFDvMqP+V5jOVJ6VQm5xMsYQGBbH7Cj6scp4nRS9ugkRd5Bz5pHyCWIroNz7NlayFWLQIzDgm4um9wZp5QZ2wwPUdO642Ee+Cg5T1G99nDBrCh4Qc7IknAQ5eRktDR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:25:25.6098 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 869c45dd-a5d2-484f-36e9-08df50fdd5f6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000096.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9647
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

The VF accepts a host message as soon as RCV_DW0 matches, without
checking RCV_MSG_VALID, and reads DW1-DW3 only after acking, by which
time the host may have cleared the buffer, so multi-dword replies such
as the CRIT_REGION_V3 size can be read as 0. Wait for RCV_MSG_VALID and
snapshot DW0-DW3 before sending the ack.

Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 45 ++++++++++++++++-----------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
index f6e99b07c074..3fa6212a2bf9 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
@@ -59,11 +59,14 @@ static enum idh_event xgpu_nv_mailbox_peek_msg(struct amdgpu_device *adev)
 
 
 static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device *adev,
-				   enum idh_event event)
+				   enum idh_event event, u32 *msg)
 {
 	int r = 0;
 	u32 reg;
 
+	if (!(RREG8(NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE) & 1))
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
-- 
2.34.1

