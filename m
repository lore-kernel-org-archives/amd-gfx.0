Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1560606A32D
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=seY0/1bC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56C5C10E6DB;
	Fri,  4 Dec 2026 10:52:42 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011062.outbound.protection.outlook.com [52.101.52.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53AB910E6DB
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:52:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=frLTHnz28d+umvYCWp58shJesiriZFy4mAW/w6aK1owb2yg35XhYAyS2PMPX1y/u0tuUOCispoohaYyJwVHdKjyrg6TnAtlh7+/BdY422ZCQJJUZQz8HHqC3sq7KFRGerAqIDnwJ6iz3lz9M17sDo/QixSUvMuHMRAnZyiIppcZbw6NlvauQxpGqYE1aHFhUpN290z7bWe0Q2ybYi5CZPC16M/DB3sCt+FmBi7QCV5Aresk5Q+XMCCqA+x9bL85+s9SvbKp249xLJd54+g0QUpAIXt+/XeFtC62ywdk1yG3q3FEVFzn85cU8QyJb/jEP512bSEH4qpJVcDSeH3+0xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OU3nyfA/sT8qLw/BNe0Zcu2OAX6UgknuwWD7O130BCU=;
 b=kWmMXJC4mCav15dljwKyQ1fbloNGegkmZMsVcW9b/5mBA3PnowIhQPfKTnaiJRAoY3FHvQkSNVt5LClXp9IWfDadQCqyQCN7iWrns/l30x6Ra9n3xPEq9tkKgvGBADvYVv/o2/BphweiozZgCyV9d38GTunKbeA7App2iSkSps29ZCAg9fAL8+rzgUxRYygiuROHX9TNSgRSJJf5GyaBrQXtPuK64O9A0tF+nCQv0UAa3wpseIOlGQXE08NLKJoRm4VKzcgIkMLl+fFxX4po+HH/8kgYxY7Eq4PXmiDyAy7BXXjhfP0Fw9pxw+vaDUx/QByjUgio/X37nWLzuTpr/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OU3nyfA/sT8qLw/BNe0Zcu2OAX6UgknuwWD7O130BCU=;
 b=seY0/1bCD6JkeyNwp/cTQCsV2eR145rEs8c2B/yvk6rlpnI1efa37uPlNfNWmHoLiGZngKxuBgo9FNm7oEMCBuPRXbvXNCOuxqAvwoNp3gfLZeSeIG/SUSdSnGh+hF9aGoCdA1zMBPf0pT0eSTF9dQOSyDHtAZcM+D/UpnXexpA=
Received: from PH8PR02CA0051.namprd02.prod.outlook.com (2603:10b6:510:2da::21)
 by SJ2PR12MB7847.namprd12.prod.outlook.com (2603:10b6:a03:4d2::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:52:29 +0000
Received: from MW3PEPF00001654.namprd21.prod.outlook.com
 (2603:10b6:510:2da:cafe::56) by PH8PR02CA0051.outlook.office365.com
 (2603:10b6:510:2da::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:52:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW3PEPF00001654.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Fri, 4 Dec 2026 10:52:28 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:52:27 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:52:26 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 02/34] drm/amd/sriov: add PF host boot parameters
Date: Fri, 4 Dec 2026 18:52:20 +0800
Message-ID: <887803dfa9baaea49ce31e6acf4810ea0e9cfcf6.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001654:EE_|SJ2PR12MB7847:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ad10b6d-a953-4d4f-b39d-08df51f4b067
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|22082099003|18002099003|260925021311599003|261026121527099003|56012099006|260925022911599003|260925021911599003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|10067099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: TV6m7A8BjeGWWmFZ8xPMn4JuQ+LyQdfKqS5aOMbHURpH9O+i7pws+z6wdazuKDRF/mBe34iTwiKoFlLynQfwGutUs9Cm56PrwzoajhEKXHketr7oYxtqbhDj2FkOeDYUmGla6ygxkNindEUg6pRBje9fUYG6EEFrA2kHpdiU+X08Q+nqYBXPOC7voINZS05bZoEY2I4KecVUq7wC4iMgK5XkZCs6lvNyimjYjHTetN2ytXIVpqkDLDgBBj0x2nc+Ux1hV0qr3dIu6lW43yxkevqSCK3ipWk6VUOiJcbz7yR+b+4/xAXtfW0U4HuL5Pi1E99MznAqp1paFRUI28Dc6Q4pAtVDfRo3czwt4eBr+GPPzhzt0oau7Tw6kAO89p29cKuaqcCMSsq/MAQfBEOw3sImua5nUUnkU3ZR1diAGahVBGmKho6LmOgf4qoV0uITXnuCgwIuC6cWtyv8oVzjLbgsW06B+juVEGxrOWrXQ3E2UQnWKvPwop0IVXOkckbXQXJIl4LBe9bB9LAjhghMSgEiKhkSN42LnCHVtWFfrA6BYEbJv8O7uuKJH39OMhVvkT05vVyWOEb0Fe3KX1p9dJAQ9nhd+9mIYZwfc8UQn7xAFs4mu3IQlND8OyrpD4Pai68KaeOg4S6SJQFvNiIVik8yryiaY2Paep09+tPXW6vAUR+tpqh9F6dKg5LGErN5bo7fUwcPo/1Q7VCEEXWPmQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(22082099003)(18002099003)(260925021311599003)(261026121527099003)(56012099006)(260925022911599003)(260925021911599003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zC9XQjgssthg0L+MT5THWyN5WykSWVvYG9FSVMJwedWv5nP3UIwzo/cNu6O0fdLqmt0qCgfgSc/M0PNuNX7a0a/vntc66tyeDJXpvWAJ544ucDqvshlof5k0wrEjBPIJtoR5a4JwhJapzM9WtUTRdnzW9UZcos7d+uJevZdde+k0Ge9oG6CW/eNUy4kFX63KVhDE3guWNrjrL8oKrrBdqEicTOKb/hF7h11aJUXTsdbfc+TRfEMWv1roe+BV/R5j5FQTyPmhTDn+k/iqja7h+FhjQW4ye1cihPY4KtDHuuUwdX1i8Oqj/jLVzK20dZXCKOTmHXfTkXg/Exs2ln87unYaK6RmlRAFrPXMTMr3QfkaZvBgtsVpweU6rfnCWMYl4iqWO3fo/+4bYvKMsCz/DWzJOc6ePCvD4G0kc1RhDBH9wOM+Oeni2p7O/3aZ9k9y
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:52:28.2012 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ad10b6d-a953-4d4f-b39d-08df51f4b067
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001654.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7847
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Parse the enabled VF count from module parameters and store it on the
device so SR-IOV PF host initialization can replace bare-metal setup.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |  7 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |  3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       | 15 ++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 88 +++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h      |  5 ++
 5 files changed, 118 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 1ef0d1ef8c18..78456a6bdb33 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -117,6 +117,7 @@
 #include "amdgpu_sa.h"
 #include "amdgpu_acpi.h"
 #include "amdgpu_ualink.h"
+struct amdgpu_sriov;
 #if defined(CONFIG_DRM_AMD_ISP)
 #include "amdgpu_isp.h"
 #endif
@@ -267,6 +268,7 @@ extern int amdgpu_wbrf;
 extern int amdgpu_user_queue;
 extern int amdgpu_ptl;
 extern char *amdgpu_ptl_format;
+extern char *amdgpu_sriov_numvfs;
 
 extern uint amdgpu_hdmi_hpd_debounce_delay_ms;
 
@@ -983,6 +985,10 @@ struct amdgpu_device {
 
 	struct amdgpu_uma_carveout_info uma_info;
 
+	/* SR-IOV PF host */
+	unsigned int			num_vfs;
+	struct amdgpu_sriov		*sriov;
+
 	/* KFD
 	 * Must be last --ends in a flexible-array member.
 	 */
@@ -1203,6 +1209,7 @@ int emu_soc_asic_init(struct amdgpu_device *adev);
 
 /* Common functions */
 bool amdgpu_device_has_job_running(struct amdgpu_device *adev);
+int amdgpu_device_wait_for_ring_idle(struct amdgpu_device *adev);
 bool amdgpu_device_should_recover_gpu(struct amdgpu_device *adev);
 int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 			      struct amdgpu_job *job,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index fa734ace703b..8a056d236c5a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -3742,6 +3742,9 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 	}
 
 	amdgpu_discovery_init_soc_config(adev);
+
+	amdgpu_parse_sriov_host_params(adev);
+
 	amdgpu_discovery_sysfs_init(adev);
 
 	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d6077945ebf1..9bc3ea9896d7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -253,6 +253,7 @@ int amdgpu_user_queue = -1;
 uint amdgpu_hdmi_hpd_debounce_delay_ms;
 int amdgpu_ptl = -1; /* auto */
 char *amdgpu_ptl_format;
+char *amdgpu_sriov_numvfs;
 
 DECLARE_DYNDBG_CLASSMAP(drm_debug_classes, DD_CLASS_TYPE_DISJOINT_BITS, 0,
 			"DRM_UT_CORE",
@@ -549,6 +550,16 @@ MODULE_PARM_DESC(virtual_display,
 		 "Enable virtual display feature (the virtual_display will be set like xxxx:xx:xx.x,x;xxxx:xx:xx.x,x)");
 module_param_named(virtual_display, amdgpu_virtual_display, charp, 0444);
 
+/**
+ * DOC: sriov_numvfs (charp)
+ * Set the number of SR-IOV VFs to enable during PF driver initialization.
+ * The parameter accepts N, all,N, or xxxx:xx:xx.x,N;xxxx:xx:xx.x,N. Bare N is
+ * treated as all,N. The default is NULL, which keeps the existing non-PF-host path.
+ */
+MODULE_PARM_DESC(sriov_numvfs,
+		 "Number of SR-IOV VFs at PF boot time (format: N, all,N, or xxxx:xx:xx.x,N;xxxx:xx:xx.x,N)");
+module_param_named(sriov_numvfs, amdgpu_sriov_numvfs, charp, 0444);
+
 /**
  * DOC: lbpw (int)
  * Override Load Balancing Per Watt (LBPW) support (1 = enable, 0 = disable). The default is -1 (auto, enabled).
@@ -2421,6 +2432,10 @@ static int amdgpu_pci_probe(struct pci_dev *pdev,
 	unsigned long flags = ent->driver_data;
 	int ret, retry = 0, i;
 
+	if (pdev->is_virtfn && amdgpu_sriov_numvfs) {
+		return -ENODEV;
+	}
+
 	if ((pdev->class >> 8) == PCI_CLASS_DISPLAY_VGA ||
 	    (pdev->class >> 8) == PCI_CLASS_DISPLAY_OTHER) {
 		if (drm_firmware_drivers_only() && amdgpu_modeset == -1)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
index 0af34b036ca8..608ca03b2d7b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
@@ -70,6 +70,94 @@ void amdgpu_virt_init_setting(struct amdgpu_device *adev)
 		amdgpu_num_kcq = 2;
 }
 
+bool amdgpu_sriov_pf_supported(struct amdgpu_device *adev)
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
+void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev)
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
+		if (!amdgpu_sriov_pf_supported(adev)) {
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
 /**
  * amdgpu_virt_request_full_gpu() - request full gpu access
  * @adev:	amdgpu device.
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
index 7b0066758119..f9575c5e8476 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
@@ -378,6 +378,9 @@ struct amdgpu_video_codec_info;
 #define amdgpu_sriov_vf(adev) \
 ((adev)->virt.caps & AMDGPU_SRIOV_CAPS_IS_VF)
 
+#define amdgpu_sriov_pf(adev) \
+((adev)->num_vfs > 0)
+
 #define amdgpu_sriov_bios(adev) \
 ((adev)->virt.caps & AMDGPU_SRIOV_CAPS_SRIOV_VBIOS)
 
@@ -476,6 +479,8 @@ static inline bool is_virtual_machine(void)
 
 bool amdgpu_virt_mmio_blocked(struct amdgpu_device *adev);
 void amdgpu_virt_init_setting(struct amdgpu_device *adev);
+void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev);
+bool amdgpu_sriov_pf_supported(struct amdgpu_device *adev);
 int amdgpu_virt_request_full_gpu(struct amdgpu_device *adev, bool init);
 int amdgpu_virt_release_full_gpu(struct amdgpu_device *adev, bool init);
 void amdgpu_virt_deactivate(struct amdgpu_device *adev);
-- 
2.34.1

