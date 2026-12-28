Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67989606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=16EqnKWF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E38AE10EAF6;
	Mon, 28 Dec 2026 02:54:06 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012003.outbound.protection.outlook.com
 [40.93.195.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4677510EAEC
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:54:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PPDkL9FDItPTB19QVV4LVPY/qYFqG4DWf4SRfdeGzU4QAYFv2DrJg/mBZ/46MTV+2ircI/HJB8VLV4wWo1c0BNgVvr2uXLrO3OHq/mJ/iPTVnamJNyLjKYUluwFNzyFJEtfNDPwou7YqyCoNz7blDW3T/3S1GQxxarApOhpmVrwT/KHVh0SR8L5f1J8rpoTOteqsEeHqTVS/Jg16nTmpzW2wU7gsO3iVJQL/ZeL2dnjwxdkcTQZhDqINyMR6Z3oJYKOEy8JKfBi/AxADDqmEICQKb0zrL4PhQ3kuZ9J7ThHCH//QkHCwTjQTg3+TbNtIVRQOPNU4ZM9uvWRudN/szQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EVJMinRBn435IMjOANUIQFhrBPYkmlJBzo29drSEeCk=;
 b=wDKH8V4TdZMXOPK2spliB4fm0+g+lFS9fQO187Ui7WddqagmloX7BZzghHjVApLh7fOKEfBEYnUqWw9V5+oMydxZcXnOfQJz9Rx821ax96aNA/GhFA+t+lge5qypugngLUGAIWjhOJJ5s3zaQ0OBu/jRYlKkdq0ktO+77V56fT7G8PZByIhNQwoWs4BL4jCLvYlElMcXZqRQMPKVD20nEkMi2RYhpaBXJ9xKdFZ61vvJ0CAzjnq3MVKnWhh7TgAhPg5MOD0DbarYtGne9rYia+rzJPybNeonSSq66g8jX9vYU8N/c7FdKm9ervfIxIC6r5SLyd2+OtjOmFQFiVjU5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EVJMinRBn435IMjOANUIQFhrBPYkmlJBzo29drSEeCk=;
 b=16EqnKWFawD2jbJXiwpiK6nTcjtAB3tUk/1KN87jUutnfd4XpIQA5jsUS29zDsEnzZVuOOkfsLkrLPZsmkYMAEwPQd5fRWkCysJoyuPTlgdf+hQHn3D/ikziUqGay5QkNycx/f1yJ8a1d9FaS6fQ5MmFeZ/677aKJbpTj42CYpA=
Received: from MW4PR04CA0099.namprd04.prod.outlook.com (2603:10b6:303:83::14)
 by PH7PR12MB9176.namprd12.prod.outlook.com (2603:10b6:510:2e9::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:53:56 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:83:cafe::17) by MW4PR04CA0099.outlook.office365.com
 (2603:10b6:303:83::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 02:53:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 02:53:55 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:53:50 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 16/38] drm/amd/ras: report the PLDM bundle version in ACA v5
 CPER
Date: Mon, 28 Dec 2026 10:51:14 +0800
Message-ID: <20261228025136.2488454-16-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|PH7PR12MB9176:EE_
X-MS-Office365-Filtering-Correlation-Id: 14e18cc8-a393-447f-3064-08df648dd07e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261026130827099003|261026135527099003|261026121527099003|261026140227099003|261102123227099003|261022115727099003|261028144727099003|261022075727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022105027099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: WTfHQjZvV3wQBOzsTjgho1Od7/J2HAxPGiuureS7bLDei3TRadXoG+txKuPwJQHBGL6klioSV5aGexk5vtQx9UzgOyQumFUMvwSuKEWWEyggC7NSN2dPchKUPw5QBGzsqpvhH8jeqElrRNopZjW4fjL7NvjcfeiJJ7A/9vNqhBNlL+Y3iJ+KrvHVECzXx8n0UvW1gWuwszKJ+U0tDkmCo9SI9kVhFW+Pf9GXDbuzMYcC3Bf2IFCehNDu8uU668lzwYp499vYtTFlovV7PoMOVmkiWc0bAIpvDBK8lNPaQfjG0syPWzyWE4NDCviTBaLz/1RQBIIwGnD0YgVEwr4BwLFAhGSZj/pdd9XugjlG82J8bHnKmRACOuFZluf5Pj8AdHiTXyVrsBZKWf0unZuHmALvS2HhET2j+ELjEToMso8SBjlgQA5JVmojteH0ju9F7nIaqZFnEVkEv+/IuqPShg+jnIJ2Or0KGsk3QaFpEEVriCuI5wHEdiFM/AwJxqfG9BN3hz0/tNPFdGYcbdyl5wC/E4Lb4XwWSMjmIqj5i6y2f3F9hp3nhmCyPdHErJyCjQHrJfVH48kRR6ztbBUKhLwPT/Y05NttxzwP5UECiDBDrVRw2AYYr4zFH49l0hM86E2yCF1HN831faSCne/HqxKEx1UcOunDgjPyzW2ZB4dBE3HxSWdf3N758laXUwyvQvYo+pTp6qc1HwzF6pCmCg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261026130827099003)(261026135527099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: r9HEL65P6PELKJEOOgXOB4DCxURCRf7eBkrjZ2w3nqUw2o2Ec86bl9vwu6D+veVFWL2JODjuEELZSd2jjL42eUhyh+mheZ0j/Qhi0sFMD+W93Y7vUUzAvWbdBqotvP87t8fm4SEkGN7yoULpmRxbe649XPOvNLng6UzkWDVbINDhZyjB/ubycSsN3KZdTSSAwZD+/+ai5+0OThpySuyiCQK6i9f4np/hNJT+NmsCIcz5I+UDoJbN8fJA8hl8MIRYpYRX+aKWCMgGaDSmrrGhsFI1JoOyLFg0I+DboUHS94U23J7KegxflXgoHr81a2hYbUTv9kVr2DYkKj9Nl6+/iY24eV4BalGPe6+jGCBX4DY8wfXCX2pfaEeJ9U+n3W6vXGrVew8I5fiTjV6gfSbBi8BImWm0tg1HlXRjJSSqn4jCPj01dPFNGRAuXCKzB6tL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:53:55.9620 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 14e18cc8-a393-447f-3064-08df648dd07e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9176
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xiang Liu <xiang.liu@amd.com>

Fill the PLDM_BNDL field of the GPU section header from the PLDM firmware
version reported by PMFW and mark it valid when non-zero.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras.h               | 1 +
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c     | 6 ++++++
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c | 1 +
 3 files changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index cf0c034be371..8b854aab551a 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -261,6 +261,7 @@ struct device_system_info {
 	u8 smbios_uuid[16];
 	bool smbios_uuid_valid;
 	u8 fru_part_number[16];
+	u32 pldm_version;
 };
 
 enum gpu_mem_type {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
index ea999674fc31..b177c8812247 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -27,6 +27,7 @@
 #define CPER_V5_0_SEC_FLAG_LATENT_ERR	BIT(5)
 
 #define CPER_V5_0_VALID_PCIE_DEVID		BIT_ULL(14)
+#define CPER_V5_0_VALID_PLDM_BNDL		BIT_ULL(15)
 #define CPER_V5_0_ERR_INFO_VALID_CHECK_INFO	BIT_ULL(0)
 #define CPER_V5_0_ERR_INFO_VALID_FRU_PN		BIT_ULL(5)
 #define CPER_V5_0_MS_CHECK_ERR_TYPE_UNCLASSIFIED	(1ULL << 16)
@@ -137,6 +138,11 @@ static void cper_v5_0_fill_section_hdr(struct ras_core_context *ras_core,
 	       sizeof(section->hdr.pcie_device_id));
 	section->hdr.valid_bits |= CPER_V5_0_VALID_PCIE_DEVID;
 
+	if (dev_info.pldm_version) {
+		section->hdr.pldm_bundle = dev_info.pldm_version;
+		section->hdr.valid_bits |= CPER_V5_0_VALID_PLDM_BNDL;
+	}
+
 	memcpy(section->error_info.fru_part_number, dev_info.fru_part_number,
 	       sizeof(section->error_info.fru_part_number));
 	if (dev_info.fru_part_number[0])
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
index 6e0c24201628..3376a405d084 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_sys.c
@@ -244,6 +244,7 @@ static int amdgpu_ras_sys_get_device_system_info(struct ras_core_context *ras_co
 		memcpy(dev_info->fru_part_number, adev->fru_info->product_number,
 		       strnlen(adev->fru_info->product_number,
 			       sizeof(dev_info->fru_part_number)));
+	dev_info->pldm_version = adev->firmware.pldm_version;
 
 	return 0;
 }
-- 
2.43.0

