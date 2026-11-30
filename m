Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CED606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 19:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kg+zIjAY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7DB410F403;
	Mon, 30 Nov 2026 19:56:46 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011029.outbound.protection.outlook.com
 [40.93.194.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 245B910F40C
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 19:56:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wL4EHVshCbGLfiCPTjAqbWHECkYWph3qiEyYHSsxLkjmUeVCcSxABeiIDMilujsl98U9chBV7zUeQnhJVZdLjtH3p67VM3jNUtMET+36V/impzOhJmJB0ruhNh6nY/VamjUszMYF9qrCspUmolH81ZLOU5CnKcNkIHF/hc1STcm6JJuvBPUkbB6MEma6HAISFipWbjI61WpXecAi/n50WlBtSmZggN7DwHSdImpkpB6i4M6Et20YCGpjVvizMu5aKef3a5Crow4KL8dgC7lP0fXT38rfjSGoRoPzXSFsE89kfLW7Ds+ZR2YAzZta5g24dw7idBnJdV7hm3dChnMDSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cJ+u2fWIYILHD2RXZoREIv9gnwkzRie0GkFrT6v1qvA=;
 b=fDJxh/3CDaBUpB1B8MYyNJioqJYfM8uljA698WMQN9avCDNTZ69uhAkGqY5T5lmzmbFidYVXOtLbQ2UFQJJ7Cp9LV/Dr3JhRxOoBSqgL0R3nj4hvtWiUK6+ar6iNjgeokMow67mMtlhdHBjzyz3wHYZWGzaaw2dRwzC5QRRT9PI/BaABzshtGrrHQXR/ctcGFdeceRhKs4yRGb7UxFiI/2BG7WCGbbmF4QHgBgOZVXocb0GEv5c7i4JoOLffNrUmtx+ufCH3IkiW5+R9k93B7ZUcSdk6tzo2mRVTlkASLC2YCTjsMqYUDuid8GvUyxiUskVvMqB+H4jQ0GHJD5fr5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cJ+u2fWIYILHD2RXZoREIv9gnwkzRie0GkFrT6v1qvA=;
 b=kg+zIjAY4N/B8U0GWxB+NljT5xKDByc7hqqu5lIGuUGtDBn5YwAVVd+8dAC+dPMfdR7KHgunPyWs410zrT1CMkREEFp+9RPuxEj6f90Qodkx2Cg5gKbac3/DvTlm/KRCpk1rSr5diAVR6UmTSx2P/BoyKevXQOdhkwcOnnUvGBI=
Received: from BN9PR03CA0341.namprd03.prod.outlook.com (2603:10b6:408:f6::16)
 by LV8PR12MB9420.namprd12.prod.outlook.com (2603:10b6:408:200::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 19:56:31 +0000
Received: from BN7PEPF000000A9.namprd05.prod.outlook.com
 (2603:10b6:408:f6:cafe::79) by BN9PR03CA0341.outlook.office365.com
 (2603:10b6:408:f6::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 19:56:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN7PEPF000000A9.mail.protection.outlook.com (10.167.245.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 19:56:31 +0000
Received: from mukjoshi-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 13:56:30 -0600
From: Mukul Joshi <mukul.joshi@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Felix.Kuehling@amd.com>, <Harish.Kasiviswanathan@amd.com>,
 <philip.yang@amd.com>, Mukul Joshi <mukul.joshi@amd.com>, Sashiko-bot
 <sashiko-bot@kernel.org>
Subject: [PATCHv2] drm/amdgpu: reject errored peers in UALink local vPod
 integrity check
Date: Mon, 30 Nov 2026 14:55:48 -0500
Message-ID: <20261130195618.524940-1-mukul.joshi@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A9:EE_|LV8PR12MB9420:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a23b356-62e3-441d-44f3-08df4f1c076d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|82310400026|23010399003|11063799006|261009223027099003|18002099003|261026140227099003|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: /9YJG8ttgVlkc4dT6WhQoPnEuwiqfKDPJyLRTCUS7ISwySkbYrGKl4wpcQACsO1Voz49hlaQBHZW3LrEvsm+fnP3afR1jOQYilMwdEYHl4ff/6Nx6c87R12NoNV6EdhmHNVkbKz/QD0mUTvoN6rf4q+uEp3bwLcm/1dHWIOkSCTs3IDQferG/givb0W8ZoU7vq0i8uWORfn8SLo6d7HY3g8HwvgxczM9gNnvJRj1mCn3OuM3AFIHeWNdcoy3kDy3EagMnoF8lOPB/0gwzFRrKGaPrUTF/js33doEEp3NwANdbfqhjoP4WngUEdJMy5ikWBkoOXFBM8NouOWg21RKRrinffxyCwZnnaKjQRztLU5ZfoAk0gzB0wjXmnYO3pX/NchJlaoKjm5kGsRN5Jq3zVGk+8vFzpxuhrejHHu4lcPkcj/MjBV5J/8GKKn4mJH+oJxTVwdw0k9uddf2FN4oTR2wIIe8djaPDOS0G0Lz/NKryUWdvAeVQ4hKuKEtUm+DO87O4zbUQ/tOhGU2jOu/GIWXeHarth8EF0to/rhwxVsPLat9JGel6u8zAeRflJuvCZ4dxr51UmppjghR852dII+bCK2WIf6N09Y0IbpgBPIvKlB0L8O1HttLTTZHz2C82JiFkOF52SABYZsifhfGNbZzTUqZXcpTcsdX+W9N3FtuQUYgbEORDJ1pLFD2ruMK8eS+chr7ex9JCVxhGxQrgw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(82310400026)(23010399003)(11063799006)(261009223027099003)(18002099003)(261026140227099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UpPaXyLrZbKE6LifdJLzqQman7bvjmrh1pbaeUzxf+4HC1X+l/niQEVnuZj26Ov8NvS6DPRL7P6MpY/3ANv6+O0/HWH4m3Ex5CAhzrlrAp61AQfqAxt/o6A00IsB76tbCgq5i3HNTSj2UR479TEEijfR6mnPo/E5TNNmQWAzfLFiGLIU54jQRVym40jmO96Q5IBI3jOqhV0JKQXOGE8BroHt3rFPFxTdfoJPLbX9bmRqoBKicIg8i/F9y/MiB0zjFMCLAdHqvLKYmsupJhagE4R1j3Q82AY5jeRAiXu2L+ssCKUh4a5Rj6ATcPn/CVXMK2nBRMNbfKKxNZ2TEZJPTLtgr2iTFPRUgkXhdkkk2aJ+MnBrcDrBBJjBUpFUy5aXWsS0H1YTddOTY5KyZuZspCSxG+XxF0LmBM0NSocqLGxljsBqthNNBeqFVoOMxsJt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:56:31.1757 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a23b356-62e3-441d-44f3-08df4f1c076d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9420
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

AMDGPU_UALINK_ACCEL_STATE_ERROR sorts above every configured state, so
a local peer in the error state passes both the "pPod configured" and
"vPod configured" checks in __check_local_vpod_integrity() and is
treated as a healthy vPod member. The local vPod is then activated
around an accelerator that cannot participate.

The error state is also entered when pPod validation fails, in which
case the peer's accel_id is unvalidated firmware data and is used to
index vpod.active_accel_bits without a bounds check.

Handle errored peers explicitly: fail the integrity check if the peer
is a member of this vPod, and skip it otherwise. If the peer's
accel_id is out of range, its membership cannot be determined, so
treat it as a member and fail the check rather than risk activating
the vPod without it.

Fixes: 448a35158bee ("drm/amdgpu: Assign accel state based on ASP config")
Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
---
v1->v2:
- Ensure invalid accel_id peer fail VPOD activation.

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 0982d8455b0c..3adb12bd9df5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -1180,6 +1180,20 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
 		}
 
 		accel_id = peer_info->ppod.accel_id;
+		/* An errored peer's accel_id may have failed validation, in
+		 * which case its vPod membership is unknown: treat it as a
+		 * member.
+		 */
+		if (peer_info->accel_state == AMDGPU_UALINK_ACCEL_STATE_ERROR) {
+			if (accel_id >= AMDGPU_UALINK_ACCEL_MAX ||
+			    test_bit(accel_id, info->vpod.active_accel_bits)) {
+				dev_warn(adev->dev,
+					 "UALINK: integrity fail: errored peer accel_id=%u is or may be a vpod member\n",
+					 accel_id);
+				return -EINVAL;
+			}
+			continue;
+		}
 		if (!test_bit(accel_id, info->vpod.active_accel_bits))
 			continue;
 		/* peer device vpod not configured */
-- 
2.56.0

