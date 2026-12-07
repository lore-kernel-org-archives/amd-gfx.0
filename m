Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6F9606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OCRIxLQ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0F2410F165;
	Mon,  7 Dec 2026 10:19:51 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010052.outbound.protection.outlook.com [52.101.61.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BBFC10F166
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:19:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yOZRCSmcphZVgoscNyxOJt0mRq14D8ZAs3wFvP5513Y0JEBIwjblvqVq3Ol9+OTwl9gV3bTVIuG9+bmhrxgAG9sDCKKDtsTf9rbh/AY10K2iB/C7PfPRj0/zqKSfQPuQO0WDch4wrnCNtRodlWl+ZayXAnP+h2QWrUSHIsVGVZiGWC1OjcX8efE1FPJnWne3w1kxC4g1GMRMKKCZklOiJiXJL+/++wgZQqAR13i+jCO1ZlAKYGoipjD5hZ/B8mjCsWnDPwuQfTXveUlf3GyW986AgaeOA91EQFFodlEaOUmxJioI+j8VXpZT76KvD9RpROFkGJZWNcX+h4+ESnR45Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ib5dS71vG8qsu0F0zVa0h+s3yn/6SnggmQU49HRoEzU=;
 b=IwaKsVuTAiBFt6bO5RDa5Nb2BfItL9jM+2fYTnQXCwpmgLisnXeb0eHYMvCIGrVBuj5oeTW2PhUpr59dIuvNtGLcDVLjV9hC4yJs9fXJ2IJ3TIvtAlhju/+m6cVc2zOm9UbVqUnDYkI8oFPgqxQtJ/5CHG6ZwfrOEFo0nejE0m8ekkLX7otFPmwkEi76jQQT0wGm3rUeHlWueNx0lHgxjfpMDEWBN2d0QPoTmF+FNqXyW4E+YBs2vzQKbWzuoxLBJlz1UBISI8jkqrNwap7KhYhM+YMqfo7pdSne65HecnjG77uXJDAEzlS4K8Begx2gQZc4g4bjIRs+k5bDUrG4lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ib5dS71vG8qsu0F0zVa0h+s3yn/6SnggmQU49HRoEzU=;
 b=OCRIxLQ5ipRl//IlRZR1OyJ9wdqwH04hFt2G357Kp0GiakOOZicqXxRJdEy7IOzw0SHMKoEYImLdhGiuLLbBU7SG6DC9eijlzP4wcQcJCFSDL/Hw4/3cwpZknxF2Y0nINoqKCV6QPhXRh/5NpN6d/ijm4JCwjukTviNXZZDpGj0=
Received: from DS7P221CA0022.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:25c::10) by
 BL3PR12MB6401.namprd12.prod.outlook.com (2603:10b6:208:3b1::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 10:19:38 +0000
Received: from DS1PEPF0005344E.namprd04.prod.outlook.com
 (2603:10b6:8:25c:cafe::27) by DS7P221CA0022.outlook.office365.com
 (2603:10b6:8:25c::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:19:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF0005344E.mail.protection.outlook.com (10.167.23.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:19:38 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:37 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:19:36 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 22/69] drm/amd/sriov: move PF host parameter
 parsing into sriov
Date: Mon, 7 Dec 2026 18:19:36 +0800
Message-ID: <7fe30d36bd78b0a13526567b5179f659c413d35f.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344E:EE_|BL3PR12MB6401:EE_
X-MS-Office365-Filtering-Correlation-Id: 68168489-3f96-4c5d-33fa-08df544b999b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|261102123227099003|261102130727099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: hrxEnCFO8Sr9mXWNOvEJFV2v8iMeSJ7dZdrOd7DVIwMCyEOwJ5jGVOzYkGIbU5aSYBES36CKXZ02vq39vrOuaCCGuVTIbfssCy15Iv50mNzg00J4FNF4egiQA0Y6XNdyWfm0ZRNY6SD3WscxXZ1NXMbx6HfOqGgbf48LJog7Ba4Ce7M4VzkORTZUIZ1mGmu84xu8A4uVwQBJrEmlU4TC5ekkCQLl8w4uMRAEgaCuEohCSO49rsejjeNE8+OfVZu6UB/jjt++AihJbKLDnLcp1H0wFWrbDSdZdoqU9+++8CTl0jlauyggI/pN0+qu6pLJKa0CVcWx7g7B3kLpVyipWg79Fq4BfmaT4k7AAv0EE6ZKmW8FRMrK9PWd6y0GNlXGQ+isXe91xQAucVrQ2Gvh/pStMLg4283ckB0DX3x+zhXMZVrUCJgcsLvyZmQqbK+nO+T4PGGodXKepAo+oUO1nlh6u8qKW2EzBFa6TFJhDcZCgRw9g8z/QUGzyuUzJyNC2W+NsSAHVc0RySfxuEvKfqGr/E9BZMfOiG125BOxINCAVmiH4ezyjQd0+NHfS7N8rLA3pgtQ3lAy7ZH2IeYoynLUFpjh5b29jvnSBRjR/V15hBUmod05y/5GVayv/YkbinSxcYs1PJtNxlsZ96W1yF8CU14v4kEd6ne994fGXapOn5PCskD+aNqvgQEau33Gw8KA9PZ8fXlCXW+RP0k/lA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(261102123227099003)(261102130727099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2xHaDCOVq7EvquPNQmwkpy7b73QZ7a/K8issjjRpzY8CFDQwcJkoZUavYPlMC0GSM6ovd/VndQU1MzwMAX8FGKU5Iff7GNmqiUdun2RhMryldawDdYhW0sOqyBvuLrDETWpsiUNAeuQJkNp6giyB0028UL1kOCG4JFgjWzACAbRAM5WC9dqCDo8pNm6dR41RjdXmJaxpPzVK4e4ZTOwr+xVPPYKZDYbeZo1hrbJIWoEyyywHDms9MbqG0q1qxytL+Hs7VGztq/M81qfdkjSWcIYUaCsLQWs10EDKGZIFwkKlKHxLi2sBwoyoyMxrokD5XTOADIdMbv3oNhQJ/oifamxOuAh6VtuPwFeWAiG6yixYUv0WnmGACnfNbbl/hZJ83TV0TT1jcw0yBhUsCLK5QLqLg+rpZ9GZp38TDLOBL3wwqtSCLyZ6hpVt49mH2ctR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:19:38.5834 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 68168489-3f96-4c5d-33fa-08df544b999b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6401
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

Discovery still needs the sriov_numvfs parser, so that entry stays
exported. The device support check is only used by the parser.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |  2 +-
 .../gpu/drm/amd/amdgpu/amdgpu_sriov_host.h    |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 88 -------------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h      |  2 -
 drivers/gpu/drm/amd/sriov/sriov.c             | 88 +++++++++++++++++++
 5 files changed, 90 insertions(+), 91 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index 382bf8556ca1..18aca3380286 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -3753,7 +3753,7 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 
 	amdgpu_discovery_init_soc_config(adev);
 
-	amdgpu_parse_sriov_host_params(adev);
+	sriov_host_parse_numvfs(adev);
 
 	amdgpu_discovery_sysfs_init(adev);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
index f1f0a655785c..12997f323f9b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
@@ -32,6 +32,7 @@ struct amdgpu_device;
 struct amdgpu_ip_block_version;
 struct amdgpu_sriov;
 
+void sriov_host_parse_numvfs(struct amdgpu_device *adev);
 void sriov_host_vf_in_use(const struct pci_driver *pdrv);
 bool sriov_host_pf_running(struct amdgpu_device *adev);
 extern const struct amdgpu_ip_block_version sriov_host_v1_0_ip_block;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
index 608ca03b2d7b..0af34b036ca8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
@@ -70,94 +70,6 @@ void amdgpu_virt_init_setting(struct amdgpu_device *adev)
 		amdgpu_num_kcq = 2;
 }
 
-bool amdgpu_sriov_pf_supported(struct amdgpu_device *adev)
-{
-	int total_vfs;
-
-	if (amdgpu_sriov_vf(adev))
-		return false;
-
-	if (!pci_find_ext_capability(adev->pdev, PCI_EXT_CAP_ID_SRIOV))
-		return false;
-
-	total_vfs = pci_sriov_get_totalvfs(adev->pdev);
-	if (total_vfs <= 0)
-		return false;
-
-	switch (adev->asic_type) {
-	case CHIP_IP_DISCOVERY:
-		return amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(13, 0, 1);
-	default:
-		return false;
-	}
-}
-
-void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev)
-{
-	const char *pci_address_name = pci_name(adev->pdev);
-	char *params, *params_tmp, *entry, *pci_name_entry, *num_vfs_entry;
-	int total_vfs;
-	long num_vfs;
-	int r;
-
-	if (!amdgpu_sriov_numvfs)
-		return;
-
-	params = kstrdup(amdgpu_sriov_numvfs, GFP_KERNEL);
-	if (!params)
-		return;
-
-	params_tmp = params;
-	while ((entry = strsep(&params_tmp, ";"))) {
-		pci_name_entry = strsep(&entry, ",");
-		if (!pci_name_entry)
-			continue;
-
-		if (entry) {
-			if (strcmp("all", pci_name_entry) &&
-			    strcmp(pci_address_name, pci_name_entry))
-				continue;
-			num_vfs_entry = entry;
-		} else {
-			num_vfs_entry = pci_name_entry;
-		}
-
-		r = kstrtol(num_vfs_entry, 10, &num_vfs);
-		if (r || num_vfs <= 0) {
-			dev_warn(adev->dev,
-				 "ignoring invalid sriov_numvfs entry '%s'\n",
-				 num_vfs_entry);
-			break;
-		}
-
-		if (!amdgpu_sriov_pf_supported(adev)) {
-			dev_warn(adev->dev,
-				 "SR-IOV PF host is not supported on this device\n");
-			break;
-		}
-
-		total_vfs = pci_sriov_get_totalvfs(adev->pdev);
-		if (total_vfs <= 0) {
-			dev_warn(adev->dev,
-				 "sriov_numvfs requested but device has no SR-IOV VFs\n");
-			break;
-		}
-
-		if (num_vfs > total_vfs) {
-			dev_warn(adev->dev,
-				 "sriov_numvfs=%ld exceeds TotalVFs=%d, using 1 VF\n",
-				 num_vfs, total_vfs);
-			adev->num_vfs = 1;
-			break;
-		}
-
-		adev->num_vfs = num_vfs;
-		break;
-	}
-
-	kfree(params);
-}
-
 /**
  * amdgpu_virt_request_full_gpu() - request full gpu access
  * @adev:	amdgpu device.
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
index f9575c5e8476..cc306ccb29e1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
@@ -479,8 +479,6 @@ static inline bool is_virtual_machine(void)
 
 bool amdgpu_virt_mmio_blocked(struct amdgpu_device *adev);
 void amdgpu_virt_init_setting(struct amdgpu_device *adev);
-void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev);
-bool amdgpu_sriov_pf_supported(struct amdgpu_device *adev);
 int amdgpu_virt_request_full_gpu(struct amdgpu_device *adev, bool init);
 int amdgpu_virt_release_full_gpu(struct amdgpu_device *adev, bool init);
 void amdgpu_virt_deactivate(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 00379e46ce88..4436d5696d22 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -36,6 +36,94 @@
 #define SRIOV_PCI_SRIOV_CAP_VF_10BIT_TAG	BIT(2)
 #define SRIOV_PCI_SRIOV_CTRL_VF_10BIT_TAG	BIT(5)
 
+static bool sriov_pf_supported(struct amdgpu_device *adev)
+{
+	int total_vfs;
+
+	if (amdgpu_sriov_vf(adev))
+		return false;
+
+	if (!pci_find_ext_capability(adev->pdev, PCI_EXT_CAP_ID_SRIOV))
+		return false;
+
+	total_vfs = pci_sriov_get_totalvfs(adev->pdev);
+	if (total_vfs <= 0)
+		return false;
+
+	switch (adev->asic_type) {
+	case CHIP_IP_DISCOVERY:
+		return amdgpu_ip_version(adev, GC_HWIP, 0) == IP_VERSION(13, 0, 1);
+	default:
+		return false;
+	}
+}
+
+void sriov_host_parse_numvfs(struct amdgpu_device *adev)
+{
+	const char *pci_address_name = pci_name(adev->pdev);
+	char *params, *params_tmp, *entry, *pci_name_entry, *num_vfs_entry;
+	int total_vfs;
+	long num_vfs;
+	int r;
+
+	if (!amdgpu_sriov_numvfs)
+		return;
+
+	params = kstrdup(amdgpu_sriov_numvfs, GFP_KERNEL);
+	if (!params)
+		return;
+
+	params_tmp = params;
+	while ((entry = strsep(&params_tmp, ";"))) {
+		pci_name_entry = strsep(&entry, ",");
+		if (!pci_name_entry)
+			continue;
+
+		if (entry) {
+			if (strcmp("all", pci_name_entry) &&
+			    strcmp(pci_address_name, pci_name_entry))
+				continue;
+			num_vfs_entry = entry;
+		} else {
+			num_vfs_entry = pci_name_entry;
+		}
+
+		r = kstrtol(num_vfs_entry, 10, &num_vfs);
+		if (r || num_vfs <= 0) {
+			dev_warn(adev->dev,
+				 "ignoring invalid sriov_numvfs entry '%s'\n",
+				 num_vfs_entry);
+			break;
+		}
+
+		if (!sriov_pf_supported(adev)) {
+			dev_warn(adev->dev,
+				 "SR-IOV PF host is not supported on this device\n");
+			break;
+		}
+
+		total_vfs = pci_sriov_get_totalvfs(adev->pdev);
+		if (total_vfs <= 0) {
+			dev_warn(adev->dev,
+				 "sriov_numvfs requested but device has no SR-IOV VFs\n");
+			break;
+		}
+
+		if (num_vfs > total_vfs) {
+			dev_warn(adev->dev,
+				 "sriov_numvfs=%ld exceeds TotalVFs=%d, using 1 VF\n",
+				 num_vfs, total_vfs);
+			adev->num_vfs = 1;
+			break;
+		}
+
+		adev->num_vfs = num_vfs;
+		break;
+	}
+
+	kfree(params);
+}
+
 void sriov_init_func_add(struct amdgpu_device *adev,
 			 const struct sriov_init_func *func)
 {
-- 
2.34.1

