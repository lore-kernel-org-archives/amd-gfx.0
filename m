Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E4D606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 16:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OU39rKON
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD35E10F277;
	Mon, 30 Nov 2026 16:48:23 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012067.outbound.protection.outlook.com [52.101.43.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 161B810F277
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 16:48:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J1ikiEiI496AAUKGMujJrlUNPQChGp0CcTFS/XK0FgRFbc15coEllrUWnPI5GrduoVPJadbcbjNI3BYAyK5Fj+sY66PNq09sJbXkRK6Q5H7Z9F5zMqM9BAp90WdjgJSqLOSm/rHWfvpvK4H5AKg0elgVgEFaxAkT1DsydaRX8Z2sV2cgYogQlcEsHn6PBB6n8Ja3+XnR0NCquGDhwyNhrxVJQQk+5kwZMz3u/0i1CEIVHouyMJCXF5d8YXLVF0Xpg7deQMCbJrvtChZXVWomHaD077QUvJWiKKWaXsV2W5TNFmskcWWBvagDlWdxvLNQKVmDC5IhRc3Q9TI28w/cwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C7/lOdsv1vZybrcvM1npSSKFnEPjYJmRouIgHHd2L4c=;
 b=y1Xg2x4g2qtJ2eblRICarwq6Afqhzh1MoCk1W2OgfPSZeaFHBvhffKG5RgpfPRwrpA3IN56lGsgtU3hn/f1CNQFufbXrtme1Henqod9LWAV6sUo/JqjKnF4UnhyiF2Pbb4r3keL213yKojnc97zoTjutUuWoiKobT3vGns022Sd2/SGMw9CR9lpMxm4D5ZvbdWo3kzSbDgjNwB/IqCGNQkYU67eLINkPEyBxLcmQUFlnsTTdwxtU8CTRyCIhHtATFC1pnVR1iizlolu++FkAiE/zD0/jtLAyV1uqFkilyCL0KqyHJKOz9IQc8zFAFIH68BGdNhCHjdhh5zho28fWkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C7/lOdsv1vZybrcvM1npSSKFnEPjYJmRouIgHHd2L4c=;
 b=OU39rKONDHOwO0Z21PdAINrpkZvGZE8/RBqTM7Erh2T+q0TJnoD5cs0GtiWv8OgpkHwOEvza4Acvp45lI5DNJ0b6sGeoE03poo4YcAgxFTwhfMQUDFUUc3BOFcBy4ASs6YuzPWVs11Q8Ubhswo79ee/yPejg3vHwZLXmpeDkegY=
Received: from CH0P220CA0013.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::9) by
 CYXPR12MB9338.namprd12.prod.outlook.com (2603:10b6:930:e5::13) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Mon, 30 Nov 2026 16:48:14 +0000
Received: from BN7PEPF000000AA.namprd05.prod.outlook.com
 (2603:10b6:610:ef:cafe::15) by CH0P220CA0013.outlook.office365.com
 (2603:10b6:610:ef::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Mon, 30
 Nov 2026 16:48:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN7PEPF000000AA.mail.protection.outlook.com (10.167.245.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 16:48:14 +0000
Received: from mukjoshi-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 10:48:11 -0600
From: Mukul Joshi <mukul.joshi@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Felix.Kuehling@amd.com>, <Harish.Kasiviswanathan@amd.com>,
 <philip.yang@amd.com>, Mukul Joshi <mukul.joshi@amd.com>
Subject: [PATCH] drm/amdgpu: allow sparse UALink accelerator IDs in pPod
 validation
Date: Mon, 30 Nov 2026 11:47:46 -0500
Message-ID: <20261130164746.479120-1-mukul.joshi@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AA:EE_|CYXPR12MB9338:EE_
X-MS-Office365-Filtering-Correlation-Id: c82bf022-ab6c-4e6c-d88c-08df4f01b9d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261009223027099003|261102123227099003|18002099003;
X-Microsoft-Antispam-Message-Info: 0Dq4NABo8FY3C/gNDqqCZE8lbkR1anL6XNIM9kcBMN2m7+Id9yo+9JzpMCu8SpHMfYPQZWtxOh8i1hfsvms7wC+s4rFMPkBiLsj3jnPgsqedevPePcxxDHLXo69KXl/SvLiu8I4AA93XNQTxsgwTVmmHSrSj8Xq5m5/NSRt4v3zbDiD9v3QXxmGrmS9Ngsc2hZt6EYATfOIypdEiiW8cZRfGixnJGa9K/RgmmC6W1aK8EcuDrP/enFz/LzI800Pi1Fbl3sB+6+B4jSFC/m2KsQe24MxSGY+lzDGu4x1vbgufoGqftdlLaX1W13j8NBf2Gz7qgIPl8ovZMecf1nRMuzHwkyJ3ygf8lPBEQVbXOT5c8GeG617E5ORCL5InqDVNeVqvznIjferFFo6NL39NHDDSqfdXhoxLXvcaNF7jpjjs0Se2KzPZCK8i4dItt3Pd6ToeonFU6oHDol/c9hfciJHLz974w+pvwB2Gs7LnTmEDxKkddhzosYF+feDh3I1q5PWgs2uAePeteMC7neMn6vzQ/s5opWhC4O14OZoAnBPssQfQixUc+URCE7efV/KDbSjBD4o7I8sldKXouWgysUOVXZU+rgJ0acW5d4uFXtvEWHq5xzr2Anf0SigvdqMYdxokLC5qngvoPvCDcyzQwzK1zb6UH/4unG1+NoYMy7CPZQDopHyYRJ8I98ELwzv/H3z4db3k8e03fqQFZuoZ4g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QN05CBKLicYFRw4N5SWjZ8m5sKJN+AWGc+BG+bItW8xjGW1xZ4EzMDV37Q2wBWblCSFcp3RuP45VUSWxSAFosOovSihROApuKoLCdrWv2yA72NpoFJCr1c+w5baG96xN81xlXuWt4PXOx+DfU4HmxkEdmXrBDGWGaqsP5ndubA8H91+dNqHNGP3J6w8kd4BX58UMGwLFcL1pcKzU4aTHhTtgOf9VGVefRvnDNvOBKIQf5w6DlXc0Nfhl79IwY33oKn4BbGmAXpemKmOLjnrWr10ARDJs0P1fo0VumdgNlBxd/DsKQPHtduAMUZWj+0eoyM7lrFa/ktNYNACr9UDNekthW8cFYhAQ+6G/F64f415lT0rqdt7IdU3YEsvxqmTIhthTkLZjUkVFcowe3YR8RWLQdQyV9GX2X8OFETPi91Lpcwuhl4rFjq2ek/t5gYBn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:48:14.0772 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c82bf022-ab6c-4e6c-d88c-08df4f01b9d4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000AA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9338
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

The pPod size reported by PSP is the number of GPUs in the physical
pod, not an upper bound on accelerator IDs. Accelerator IDs can be
sparse, e.g. a 1-plane/2-GPU-per-node AFM config reports a pPod size
of 4 for accelerator IDs 0, 1, 4 and 5.

Both __check_ppod_info() and check_ppod_state() rejected any
accelerator ID >= pPod size, leaving accelerators 4 and 5 stuck in
the unconfigured state. Bound the accelerator ID by
AMDGPU_UALINK_ACCEL_MAX instead, which matches the size of the
per-accelerator bitmaps.

Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 941e482a6fcd..3d83dba3a408 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -115,10 +115,11 @@ static bool __check_ppod_info(struct amdgpu_device *adev,
 			ppod->size, AMDGPU_UALINK_ACCEL_MAX);
 		return false;
 	}
-	if (ppod->accel_id >= ppod->size) {
+	/* pPod size is a GPU count; accelerator IDs may be sparse. */
+	if (ppod->accel_id >= AMDGPU_UALINK_ACCEL_MAX) {
 		dev_dbg(adev->dev,
-			"Accelerator ID %u greater or equal pPod size %u\n",
-			ppod->accel_id, ppod->size);
+			"Accelerator ID %u out of range [0..%u)\n",
+			ppod->accel_id, AMDGPU_UALINK_ACCEL_MAX);
 		return false;
 	}
 
@@ -977,9 +978,9 @@ check_ppod_state(struct amdgpu_device *adev,
 			setup->ppod.size, AMDGPU_UALINK_ACCEL_MAX);
 		return AMDGPU_UALINK_ACCEL_STATE_UNCONFIGURED;
 	}
-	if (setup->ppod.accel_id >= setup->ppod.size) {
-		dev_dbg(adev->dev, "Accelerator ID %u greater or equal pPod size %u\n",
-			setup->ppod.accel_id, setup->ppod.size);
+	if (setup->ppod.accel_id >= AMDGPU_UALINK_ACCEL_MAX) {
+		dev_dbg(adev->dev, "Accelerator ID %u out of range [0..%u)\n",
+			setup->ppod.accel_id, AMDGPU_UALINK_ACCEL_MAX);
 		return AMDGPU_UALINK_ACCEL_STATE_UNCONFIGURED;
 	}
 	return AMDGPU_UALINK_ACCEL_STATE_PPOD_CONFIGURED;
-- 
2.56.0

