Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D431606A326
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JFVi+Du6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B01E10F17C;
	Mon,  7 Dec 2026 10:20:41 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013007.outbound.protection.outlook.com
 [40.107.201.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49EA410F174
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:20:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GcKCxj8lHWrSRinbIuhjZfeQB3kBOv85pxDK6hR0kgLpc1ueL0jM47EYSBwvVUzMJzyrsa4LPtXyrbVFBvxsKFeeWel2sk3fEHAWJgi4B+Mo93mjQ59YRUWa/mO59NxIguMe/EbF1IyWrI5dmTzAA2sIwJN398wKNk7sD6UCeA02S034ZURAoCBjDH2VT0PD8K1XWGtFN9tBxwE5kJf/VsaGI3GmFZ/Vzgf54Mjdp1o3jIXMoPlv4nbTKKlupbGOMgXXHMuJRR2Hx58tYhKSt56fOed3Zv+wwro4WQMRrgwn0/jPgqsLqpMufyIwUmhm7mcgEe84WbFychk3NpWKiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IvWiDrj6ppHBDQfhD7rHR4TjIoBjpqzFz47wP+LDXMI=;
 b=DWd/bHs0ky2eHCZTSLJH9l/EskY1HmSlhLqaYbHHsnMxxp7hyS/2zXmkft3t+ypMyBzIdweR1HcQ5kuaicgH3VaFRoov7c+yhqmtKajxOllf1jZWqqg8083blOBorVdZlAA9Nyiu6GAfHBlv3L3wJm0bHSuzmDLTqCMo+fkxaMtI4k2USExadEn63jPwpGe+1D7v2UXJzD/nxdX+FCwB3m+6Nxrtv4EQvg/ACTYpcpiZk4anljVAazA/grbP89h2IeioA1lItDVytVjshi/DQhtb8IsctC/XI0J/8HMcRJgZ5ExSGgZm2MSkFKgjlLMQp+QvQZ3fIwIZCQqP9YZi8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IvWiDrj6ppHBDQfhD7rHR4TjIoBjpqzFz47wP+LDXMI=;
 b=JFVi+Du6Y6O/FPY08dsowAob6zGQzocBs+EKrtBaeJQFPi4TyB2feP29FIHEfe/27KjXBYJypd8oj2paP0DiFFxyAVIkgIqHtW5eZJDMwE+1yzG+7NPHlHrDTeVHUWt3GHTlGLsCvhzUeBaGqyLpGsK3h3kj4GcuiD86vikcfgk=
Received: from DS7PR03CA0161.namprd03.prod.outlook.com (2603:10b6:5:3b2::16)
 by CY8PR12MB7563.namprd12.prod.outlook.com (2603:10b6:930:96::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:20:28 +0000
Received: from DS1PEPF00053453.namprd04.prod.outlook.com
 (2603:10b6:5:3b2:cafe::7f) by DS7PR03CA0161.outlook.office365.com
 (2603:10b6:5:3b2::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:20:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF00053453.mail.protection.outlook.com (10.167.23.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:20:28 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:20:27 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:20:26 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 28/69] drm/amdgpu: fix SDMA instance mapping in
 IP discovery
Date: Mon, 7 Dec 2026 18:20:25 +0800
Message-ID: <f81aeee29d51820f50dd3cf77e5d3428ac41cd82.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053453:EE_|CY8PR12MB7563:EE_
X-MS-Office365-Filtering-Correlation-Id: 41118c4c-e8e1-4142-83d7-08df544bb726
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: IrA3L6gqOfzWijOjRC3kEFAO/ju1k39iWoo2pOHVoD9RqxleYLAP53vtgIwKMpU1HEFORUNHn2Mb03ImFTuWv8TmrJDLl8ZeKJXjocf0NPSHSavyJA3y/LY673Xz6p914m+24NGVNuQ/EezmHMM3CFnTlZpcqckHTEm2VewtlanumdIJ/t01tvFPs7+vslZ8XRj45EW1IMDs3FqDCHPI98LlVxR++TfL47lVFgr+MWq050IrRAodM4Dj4JAbWJnkeiRtMmCvXcQbGQ2uxkVpTFLVrnhCQVG1PlIWy2r42U/hOkXdzG2YT9/Hp2/HmpfEGY0P4VugC1uXW1zxEFK/yBXPvAZDK1kpWhPJEDFfWEn66K9ykGhqH9NOgxksf4RuyjflvuISqCU3LEAKwZGb1UpzDjadtuXSfjusEFD6bLQOM6K++Xa4T8aWrPcdi8L4ENrURV3euCnFSk+CMOc/++10eynXfsvypXF6POWE/UcR5af60YYYaSRokTkYtPnL/wNb510Rqdd2qLiGAK184mFFuLReJfAmeLQXo5zevl5xPiCnCNVQq91pC9KwvSyCbwvR/Dnb0oCskc29lIUs5xiSs6gbEHguYgm45p8DJk8FssTTnNn2XWDvJ0ipvIoAiZb2cZ94klsMKfJsFIfXcT+d4r/angHGYJ3r8FTNE8xOTMSsl9VUGhYjOSCO/yzn
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vTe2E8/Q1KSSZeuzdPsE4xqJXzeoHNc/hS9pe+YNAcxNIDx3zgXoBuZ/4QwRe3fS19KIvnf4t5Nj8bd9K73ztyGNmGULLfBm/xypjzkFbz9fYBt6ey3uFyZxhdnYpDmEl1Z2aVYZwqE6IP3XPJgzAl/6Pfjp2HryrJfXvsl42+MZ7sV32E39x74e4jROkD8sSgrYGModhUSJNJoddNZ5TZRRMKoLZPhTQJu/rfHJg9KCXuTMSwDx3scyfbfWA+cwdBt3DafwxjHdoK0ijIZGBCD0Q0x06n3v4uQnQxR1MkWDyBsjDQmTgPlT720zq3Nj3WozEESxl6sRSKxHPF/by3CzyDnVWm+TW8vYVGBO3erJFxUp90oS/Z5rsSK6RHbvZoaX75k3DUMWFgkoH94KoVyeTboBbuazHnqk7oqu9J6JM8QLvj1Z3fCmewyCMPxG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:20:28.1186 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 41118c4c-e8e1-4142-83d7-08df544bb726
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053453.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7563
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
IP discovery lists SDMA0..SDMA3 under separate hw_ids, each with
instance_number 0. Building sdma_mask from instance_number alone sets
only bit 0 for every engine, so the host under-programs the NBIO SDMA
doorbell range and guest queues on engines 1-3 hang.

[how]
Map (hw_id, instance_number) to a logical SDMA instance from the IP
list layout and use it when setting and clearing sdma_mask bits,
including harvest for SDMA0..SDMA3.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 107 ++++++++++++++++--
 1 file changed, 100 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index 18aca3380286..5499178fedfa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -930,6 +930,81 @@ static void amdgpu_discovery_read_harvest_bit_per_ip(struct amdgpu_device *adev,
 	}
 }
 
+/*
+ * Map an SDMA (hw_id, instance_number) pair to its logical instance, i.e. its
+ * bit in sdma_mask.
+ *
+ * SDMA engines can be listed under up to four hw_ids (SDMA0..SDMA3_HWID), each
+ * with one or more instances. Logical instances are numbered hw_id by hw_id, so
+ * every pair maps to a distinct bit:
+ *
+ *   logical = instance slots of all lower SDMA hw_ids + instance_number
+ *
+ * A hw_id has as many slots as its highest instance_number + 1 in the IP list.
+ * Returns -1 if the pair is not in the IP list or does not fit in sdma_mask.
+ */
+static int amdgpu_discovery_sdma_logical_inst(struct amdgpu_device *adev,
+					      uint16_t hw_id,
+					      uint8_t instance_number)
+{
+	static const uint16_t sdma_hwid[] = {
+		SDMA0_HWID, SDMA1_HWID, SDMA2_HWID, SDMA3_HWID
+	};
+	uint8_t *discovery_bin = adev->discovery.bin;
+	struct ip_discovery_header *ihdr;
+	struct table_info *info;
+	struct die_header *dhdr;
+	struct ip_v4 *ip;
+	uint32_t slots[ARRAY_SIZE(sdma_hwid)] = { 0 };
+	uint32_t base = 0;
+	uint16_t die_offset, ip_offset, num_dies, num_ips;
+	int i, j, k;
+
+	if (amdgpu_discovery_get_table_info(adev, &info, IP_DISCOVERY))
+		return -1;
+
+	ihdr = (struct ip_discovery_header *)(discovery_bin +
+					      le16_to_cpu(info->offset));
+	num_dies = le16_to_cpu(ihdr->num_dies);
+
+	for (i = 0; i < num_dies; i++) {
+		die_offset = le16_to_cpu(ihdr->die_info[i].die_offset);
+		dhdr = (struct die_header *)(discovery_bin + die_offset);
+		num_ips = le16_to_cpu(dhdr->num_ips);
+		ip_offset = die_offset + sizeof(*dhdr);
+
+		for (j = 0; j < num_ips; j++) {
+			ip = (struct ip_v4 *)(discovery_bin + ip_offset);
+
+			for (k = 0; k < ARRAY_SIZE(sdma_hwid); k++) {
+				if (le16_to_cpu(ip->hw_id) == sdma_hwid[k] &&
+				    slots[k] <= ip->instance_number)
+					slots[k] = ip->instance_number + 1;
+			}
+
+			if (ihdr->base_addr_64_bit)
+				ip_offset += struct_size(ip, base_address_64,
+							 ip->num_base_address);
+			else
+				ip_offset += struct_size(ip, base_address,
+							 ip->num_base_address);
+		}
+	}
+
+	for (k = 0; k < ARRAY_SIZE(sdma_hwid) && sdma_hwid[k] != hw_id; k++)
+		base += slots[k];
+
+	if (k == ARRAY_SIZE(sdma_hwid) || instance_number >= slots[k] ||
+	    base + instance_number >= 8 * sizeof(adev->sdma.sdma_mask)) {
+		dev_warn(adev->dev,
+			 "SDMA hw_id %u instance %u is outside the IP list or sdma_mask, ignoring it\n",
+			 hw_id, instance_number);
+		return -1;
+	}
+
+	return base + instance_number;
+}
+
 static void amdgpu_discovery_read_from_harvest_table(struct amdgpu_device *adev,
 						     uint32_t *vcn_harvest_count,
 						     uint32_t *umc_harvest_count)
@@ -938,7 +1013,7 @@ static void amdgpu_discovery_read_from_harvest_table(struct amdgpu_device *adev,
 	struct table_info *info;
 	struct harvest_table *harvest_info;
 	u16 offset;
-	int i;
+	int i, sdma_inst;
 	u64 umc_harvest_config = 0;
 
 	if (amdgpu_discovery_get_table_info(adev, &info, HARVEST_INFO))
@@ -986,7 +1061,14 @@ static void amdgpu_discovery_read_from_harvest_table(struct amdgpu_device *adev,
 			adev->gfx.xcc_mask &= ~BIT(inst);
 			break;
 		case SDMA0_HWID:
-			adev->sdma.sdma_mask &= ~BIT(inst);
+		case SDMA1_HWID:
+		case SDMA2_HWID:
+		case SDMA3_HWID:
+			sdma_inst = amdgpu_discovery_sdma_logical_inst(adev,
+								       hw_id,
+								       inst);
+			if (sdma_inst >= 0)
+				adev->sdma.sdma_mask &= ~BIT(sdma_inst);
 			break;
 		case MMHUB_HWID:
 			adev->mmhub.inst_mask &= ~BIT(inst);
@@ -1259,6 +1341,7 @@ static uint8_t amdgpu_discovery_get_harvest_info(struct amdgpu_device *adev,
 						 uint16_t hw_id, uint8_t inst)
 {
 	uint8_t harvest = 0;
+	int sdma_inst;
 
 	/* In early init mode (adev == NULL), harvest info is not available */
 	if (!adev)
@@ -1282,7 +1365,13 @@ static uint8_t amdgpu_discovery_get_harvest_info(struct amdgpu_device *adev,
 		harvest = ((1 << inst) & adev->gfx.xcc_mask) == 0;
 		break;
 	case SDMA0_HWID:
-		harvest = ((1 << inst) & adev->sdma.sdma_mask) == 0;
+	case SDMA1_HWID:
+	case SDMA2_HWID:
+	case SDMA3_HWID:
+		sdma_inst = amdgpu_discovery_sdma_logical_inst(adev, hw_id,
+							       inst);
+		if (sdma_inst >= 0)
+			harvest = (BIT(sdma_inst) & adev->sdma.sdma_mask) == 0;
 		break;
 	case MMHUB_HWID:
 		harvest = (BIT(inst) & adev->mmhub.inst_mask) == 0;
@@ -1858,6 +1947,7 @@ static int amdgpu_discovery_reg_base_init(struct amdgpu_device *adev)
 	uint8_t inst;
 	int hw_ip;
 	int i, j, k;
+	int sdma_inst;
 	int r;
 
 	r = amdgpu_discovery_init(adev);
@@ -1962,12 +2052,15 @@ static int amdgpu_discovery_reg_base_init(struct amdgpu_device *adev)
 			    le16_to_cpu(ip->hw_id) == SDMA1_HWID ||
 			    le16_to_cpu(ip->hw_id) == SDMA2_HWID ||
 			    le16_to_cpu(ip->hw_id) == SDMA3_HWID) {
-				if (adev->sdma.num_instances <
+				sdma_inst = amdgpu_discovery_sdma_logical_inst(
+					adev, le16_to_cpu(ip->hw_id),
+					ip->instance_number);
+				if (sdma_inst >= 0 &&
+				    adev->sdma.num_instances <
 				    AMDGPU_MAX_SDMA_INSTANCES) {
 					adev->sdma.num_instances++;
-					adev->sdma.sdma_mask |=
-						(1U << ip->instance_number);
-				} else {
+					adev->sdma.sdma_mask |= BIT(sdma_inst);
+				} else if (sdma_inst >= 0) {
 					dev_err(adev->dev, "Too many SDMA instances: %d vs %d\n",
 						adev->sdma.num_instances + 1,
 						AMDGPU_MAX_SDMA_INSTANCES);
-- 
2.34.1

