Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F2B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=z61ZZuOi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9F7B10F185;
	Mon,  7 Dec 2026 10:22:21 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012012.outbound.protection.outlook.com [52.101.43.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E16210F185
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:22:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wTrtEfUrabXmHklcPoMIjY5ShcJ+003vk52taJVzyDVfUf/8Owi/8LebIeDGfsug8ciKg7z7338iiknvLe4D3/2+oKuu8C3he8HhD7rieZIiuT5xX2XiY3bRtRsEE8hL5i01VBKgQyfUKF6IVDKkfw23pc26QofGQJ5lQffdM3T1BE857Txy4xTMZ69+SRbSawri+49XnXhO3jqn8UWLpXRGucjkhEkyvFU0akHG4+1AA+2asLhoBtBxFRqUbeRHvy7c0GSKd9AxlkzjZki1TvBiTSuX7Gv4Y1VhKiIKDYuqge7GQJQuY9UcTrGYHYzM5X9E/BIj+sugX/+ACj3IRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OtgiiDHKdY21C8tXpvZ3kGAFty7caSpi8gnWfleKzL8=;
 b=SPlJ/M8XhM0ciI+KoiddZt/rC5VZHTl33bu1JfIgSWJpVG8BT2z/DLyTjjqUrXSNnvYIpAr6W8BnnKeB4+ZdrzTfN072ijmjgGRucih/aCsNXFmQxtBdAmNGbRRIveRhxYrUjtu6VzKEyneoG5ldyIQyaRhmQh8gnvFHueTthw0KevWlUBAqPl4BPTaSLlivI/IIaBaHPWENRmS0WT6iUBvT1Cdiun1OnKWWgbKJwtj6bvLXAOVCAllIKBeWTwl1qYHY/MD70efuDyuvKh3o1Sd0tAsIGf3X0oSmAO00ysyrYdwan/31R/aonZkVC8x7EU8k6WPvPN5dLrTCq8GhDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OtgiiDHKdY21C8tXpvZ3kGAFty7caSpi8gnWfleKzL8=;
 b=z61ZZuOidi81RHes4b3GEtSb42PNYWp3C/v9xZ1WUfEmk0eg98How+lJJS/+a9MR7uCXSXZgb0CpYXBvz3/E7Dd8Pc/SiG7lpGYzv6G5APunPMm0RizcOBwSVoeHFhlEYSni9PdZHXU7Q1ZOnjWHwxL45M0VjIVlugG6TLJPW6Y=
Received: from CH0PR04CA0054.namprd04.prod.outlook.com (2603:10b6:610:77::29)
 by SJ2PR12MB8925.namprd12.prod.outlook.com (2603:10b6:a03:542::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:22:12 +0000
Received: from CH7PEPF0000001A.namprd21.prod.outlook.com
 (2603:10b6:610:77:cafe::5a) by CH0PR04CA0054.outlook.office365.com
 (2603:10b6:610:77::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:22:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001A.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 10:22:12 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:12 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:11 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:22:10 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 38/69] drm/amd/sriov: add a bp_go debugfs file
Date: Mon, 7 Dec 2026 18:22:05 +0800
Message-ID: <a39e7ad6763b932d9a61245af7d2b9ab183b1957.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001A:EE_|SJ2PR12MB8925:EE_
X-MS-Office365-Filtering-Correlation-Id: 297db220-bc40-4b13-6fd9-08df544bf547
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: ARS1sSHZY4OLWu1OQk02QDLvFOLcZWNHiszHVMMY23G8HgSpczGSIyqaiLhZ/HJNX63qdu5l807L2X7dqSoLblyGD2kv32WKwkpliiYrMJgf3Um6rgf7MRAldaiCV3XrBYPsyyGyPvTd9ID1irHwUeObCz9J4HwdkgU+nzYrb4gtN+HKE+K+t1b/yL6qWNKLzqjr/f1X1qI04bdNqR7BxdY5PyYP8wdiSS+F9RJCLfBrdYh6Bolsre8ov6VTKYoE6plkCAl+Ak9hm6BGzxZsAOWzjAxnerOmfIdJY5zC/ZardaBwQNM0XaLkOEXsk68m4hQ48sS/couegvxSTuiDSJ3Q32ZRPHhNBwAlmnUmChDDookJAAdws2vOq9IKHqa2nl7mJ6Rs0FiRnpiAPyyUjEtzy2pMGitOekY/AHjdjDN5SgnZJnB+XF2ZalRiJzGp6G9e1jaj7hVDwO6ciBq05mmXg7eEb/O6DztJO5c87ogC7IiJ3HL7FeKmVGNqvZabr1VmnlZyuTWXrqN4iomrWLY3ANNbuAenkfQmZ+RW+QxbtruoFx5za2cVurHfk68bPscQtDnr6wT9cIpW/IaXtjHH8e81JLa5aMuALTGJ0xsSoEbIcDcwmxb0aOkjAQbDslIMq4lx7jmIURUF9tTWHgMmUOgseakBGVRVgDSUl7Aq0QQjsk6gvPuQTdzva/g8xscfn0puP9MVGwW7wiqO4Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /7fgLehFLFBxvvVokJ26bitgYEUDnDALjniPPkUPp3riOGM1/BcM9PvxVO9w7IqWqApDA0k0efcUFKHLzuP8oqkBudgAHUpiqfG67fIsjeBtKNJduxsG2DJlzh54Tts8V8108Z7g8ZQ2SryQM29wTnvuUYWDd4jbzxpdXHKCtwouhWy8CdLq7vrh40mqoCD4ILs6s07MGfy6PslSePRO6TKMi3GdNAebQhokmUPqFTfOD1S7OOdJmXk99WTOBcOI9LxfwPw/11Xb1bat3GNU0+UkJvF9iVQOlxDT2LszIHGA4yCDR0LjgGOHowSYTNYqy8WFTfdlwwLkeaGQtLhtmvebpRdGaqKE+00WorDi6IOcpS73hujhkmpnaijDDjFI6z7VgTJLHGrcaTakTPjL14331UDe6mwLflWD7L18evVqQp9tPVzqEy2OD9Gj4QLr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:22:12.3731 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 297db220-bc40-4b13-6fd9-08df544bf547
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8925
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

Writing any value releases the breakpoint held by bp_mode 2, and a
mode 1 stop that is already waiting.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index 1d8631947d97..c80371fa637d 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -194,6 +194,20 @@ static int sriov_bp_mode_set(void *data, u64 val)
 
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_bp_mode_fops, NULL, sriov_bp_mode_set, "%llu\n");
 
+static int sriov_bp_go_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+
+	if (!adev->sriov)
+		return -ENODEV;
+
+	WRITE_ONCE(adev->sriov->bp_go, true);
+	dev_info(adev->dev, "SR-IOV bp_go\n");
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_bp_go_fops, NULL, sriov_bp_go_set, "%llu\n");
+
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -219,4 +233,5 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 	debugfs_create_file("full_access_timeout_ms", 0200, pf, adev,
 			    &sriov_full_access_timeout_ms_fops);
 	debugfs_create_file("bp_mode", 0200, pf, adev, &sriov_bp_mode_fops);
+	debugfs_create_file("bp_go", 0200, pf, adev, &sriov_bp_go_fops);
 }
-- 
2.34.1

