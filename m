Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8E7606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5MDweqSn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A98D10FCEC;
	Tue,  8 Dec 2026 16:29:40 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010070.outbound.protection.outlook.com [52.101.201.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D23810FCEC
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:29:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJ/tEKcFrostbTvdSMNu5QqVIMtd6od5dWxH4cV70Y5iC05/S17TmYVOMThCfj5fTyIiCfGB5TZOnhjLAKua/OJlr3seuZpv+0Cgs9lGtmbcX4Zsq5chTSvotCmLSVIgqk8QLHeUpRY37+ZiUrLfhiFjr/FbgGypWGwkcOO48o5PY97edEzKUrbP6EW7sjDn2ajib2VhlBBjbdKrKxu7sQksjF5pgalwc2w+oO5sYU92ftGuRIP4N2fOONe9ygCqkkRWqoJkxFgid/4DC2/H6f+q0WgU7QgX5qihMKy2sUXxgJaICAGGTWM7QmwLcdvh9OEdqgLcemEsRscRHCY2Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zvWxfZSWnHqENzabgDqM28xEF71gHBaQ4z1NZ+tR3/g=;
 b=ck3I30JMMW50idPzb7F6mMlELh/aFw9zWzX2Vm8sXZp3SUIp+h4gZMoLAXk/8/ncwXD1X+rRHzd8uDTZMfx4niflDi+snpsxC42r2FZjZMCg70Ue4aH7yitS4DQWLga70Yv5cWSQad2kGDnOlrjggL6fJyJX2xQ0w42zCSBTaOZ+f7zAefc1NEWfyZEGvfnFzD3durC9iDSSFMlL+hslAf2zstY82D1bBLFBTMqIzAwmWPAnqQ8thvU7eEctdiX/20Kgwd3PXE2LK0W+1S0SaxOfEo+bosrIeJrPjN3m1IBre6Wmo2WG89c2DiWf6+iNUA1kmtBmieSbE5iYmti2ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zvWxfZSWnHqENzabgDqM28xEF71gHBaQ4z1NZ+tR3/g=;
 b=5MDweqSnukXIPgegpBnEzoniFIXyGRxHgwcLJdz7tpLSLKrMi4eINLwQVuForIRpmNvzf4pGKpZifuPrpFw5lZydJsfbYAPKUW2v28TDXdqpGe25De2LD19U3qAEp9t8gVzd0/xPg7wBVsaCJ67K5hPA4cXe9wi/+uwGxPaI3Ko=
Received: from BL8PEPF00000096.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6c7) by SA3PR12MB8048.namprd12.prod.outlook.com
 (2603:10b6:806:31e::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:29:27 +0000
Received: from LV8PEPF0000005C.namprd02.prod.outlook.com
 (2603:10b6:40f:fc02::184) by BL8PEPF00000096.outlook.office365.com
 (2603:10b6:20f:fc04::6c7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:29:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF0000005C.mail.protection.outlook.com (10.167.245.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:29:26 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:29:26 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:29:25 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 10:29:24 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Subject: [PATCH 3/5] drm/amdgpu: update table info retrieval from discovery
 binary
Date: Wed, 9 Dec 2026 00:29:19 +0800
Message-ID: <20261208162921.1228495-3-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208162921.1228495-1-Frank.Min@amd.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005C:EE_|SA3PR12MB8048:EE_
X-MS-Office365-Filtering-Correlation-Id: d6e62a36-95d4-4047-995d-08df55486d36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: LWLsEcLLLly2HWUgeKLyDPtbuTOsL3yo0EZk3bWgCHU29bFRMoyL4L2tTqdEn1CrL0bC5aU/3pv10SBYfQYIt8eJMmCABgbWDoaFZI2XVQMBgr1Q4V1oL0nHhcTBf+u3xn5yroY9DlOReh8cCVc2srfibHVVzXAyCWJKDM8WsXW0omrZjFvJ/2vob3BaD8SKVmpiUAk4RIwa6TKI9YuiYQuMriLlrOWju760rNpxpqT66eygKiFkG9n8oT+EDvJl/qQiEX/POus6jh9bQucfu/T04aVIU5TuMmQqERZpduCYEUXSOmQweztjyjMuLZeIJX3js4F5z4LTCs8xIkMP2DLU6yA0FJwKyQklUsFShGR8/cE/Ra6PQhbRSZwyVjs8XKrD0z+XRevqKU4HbDYFrfTnuWd26HUHLCtb45msSgkIvuVdMCrRLpYjMYuOQgIIPiaIgkLYf4ZXDbbH+zajUAytuTy4exjMXnFwuMFTFCERT17fREPezBEK05rQ7ikQf/MK9K+vmRJn+dHgNziKU11RFSQVNT0+XoA+nOGoU4gbYgfxa6ZVEjxHtc2C2hdxY1bb5e1KG3toTEYjd+RoJp744R6ikgWDZ/O+ocM4kPfi3aDxlhvACqhEAl2bkVjJ1E/5frhPSQn3O5fqC23gXQmN1heI3E/oH3leAB9Txl52hqquYgvQ4XQzMMQXfzdW1qGATH2gZInwMYslT5bXIQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: crdkCR8vhVOrLot6vJDJuSmq3l3OFElEWYUqkeNXGliXffgQmx6SRP9/4WnUJdFMx/u9+Bk2m/DwB8wZfY85n7dbhk67h1ECvBTcxMruWKlZJd5kjVPrN3wJga6i4dZmdaIlWVC1NgU+pwfLFCVbjRjFETW8iBHKTbJPUvMV0AKZdmcTdIrdchN/d5B3Jk75vo3D9gKPvzK2bw5LrRpDH+HBfEBRi6xKrcHvQIzPrkshi4zDXph7FmwyzM2cnzMtuCYW4Pzna/RdlVIpALyn+cTEjTDPRCKqZC98FocTURFOsbCjdb5qbPujuEgPnFVVf/EQd/YU6ziAKWUtsJ2gXI3fMIRgAdPP8+EnnEpbp4td7lPQEql8drfGAkvSCrJXL+ha4CJI0XlneGIMO1NBk2fXFwXThxnWRhLCRYPqGeMoffv7tA/GFudtL+2AvdNc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:29:26.7774 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d6e62a36-95d4-4047-995d-08df55486d36
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8048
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update table info retrieval from discovery binary to align with
discovery table update.

V2:
Look up v2 discovery tables by table_id, as the v2 header only lists
the tables it carries. v0/v1 keep the fixed index.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index 990d0d1f0199b..fa9c6b9149c8d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -610,11 +610,21 @@ amdgpu_discovery_get_table_info_from_bin(uint8_t *discovery_bin,
 {
 	struct binary_header *bhdr = (struct binary_header *)discovery_bin;
 	struct binary_header_v2 *bhdrv2;
+	uint16_t num_tables, i;
 
-	switch (bhdr->version_major) {
+	switch (le16_to_cpu(bhdr->version_major)) {
 	case 2:
 		bhdrv2 = (struct binary_header_v2 *)discovery_bin;
-		return &bhdrv2->table_list[table_id];
+		num_tables = le16_to_cpu(bhdrv2->num_tables);
+		if (struct_size(bhdrv2, table_list, num_tables) >
+		    le16_to_cpu(bhdrv2->binary_size))
+			return NULL;
+
+		for (i = 0; i < num_tables; i++)
+			if (le16_to_cpu(bhdrv2->table_list[i].table_id) == table_id)
+				return &bhdrv2->table_list[i];
+
+		return NULL;
 	case 1:
 	case 0:
 		return &bhdr->table_list[table_id];
@@ -633,8 +643,8 @@ static int amdgpu_discovery_get_table_info(struct amdgpu_device *adev,
 	*info = amdgpu_discovery_get_table_info_from_bin(adev->discovery.bin,
 							 table_id);
 	if (!*info) {
-		dev_err(adev->dev, "Invalid ip discovery table version %d\n",
-			bhdr->version_major);
+		dev_dbg(adev->dev, "Not found table for header version %d table id %d\n",
+			le16_to_cpu(bhdr->version_major), table_id);
 		return -EINVAL;
 	}
 
@@ -645,15 +655,22 @@ static int amdgpu_discovery_table_check(struct amdgpu_device *adev,
 					uint8_t *discovery_bin,
 					uint16_t table_id)
 {
-	int r, act_val, exp_val, table_size;
+	int act_val, exp_val, table_size;
 	uint16_t offset, checksum;
 	struct table_info *info;
 	bool check_table = true;
 	char *table_name;
 
-	r = amdgpu_discovery_get_table_info(adev, &info, table_id);
-	if (r)
-		return r;
+	info = amdgpu_discovery_get_table_info_from_bin(discovery_bin, table_id);
+	if (!info) {
+		if (table_id != IP_DISCOVERY)
+			return 0;
+
+		dev_err(adev->dev, "ip discovery data table not found, header version %d\n",
+			le16_to_cpu(((struct binary_header *)discovery_bin)->version_major));
+		return -EINVAL;
+	}
+
 	offset = le16_to_cpu(info->offset);
 	checksum = le16_to_cpu(info->checksum);
 
-- 
2.43.0

