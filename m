Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78800606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 17:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EzWJHlds
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 114CB10F483;
	Thu, 31 Dec 2026 17:00:41 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011066.outbound.protection.outlook.com [52.101.52.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3F2E10F47F
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 17:00:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I0syEY+wX7DML1nLUVJKS6UrE34uSK9aY1HIhLEsIAa2RgoMABjb0FHOsGKK4Qsl16MnkMgv7Ap3+Qs6TJDBgyIun4mhEY2dd89MYY8wum0HX69wcQ2O7DilUTDpBwz1NfRXXuVthonfUz5zEKcQa/Bqb4XP8g8jXCptp9wY8NwCpS5mmgwQ9DeR3+Jg5e18h1X1lXMSOGDK/yle6Mxd3b59NHBtqGv+Qs/EHVFILlnahsIx7RPkToz/Q0LgA494KJTH3yWV0HbV60nZDX2OM2iS+zQpN5YOx8KeFLFRa23B5IqpU+cxifE+3N7XxrDKXTUBX+pXG/bpbNVK8snV2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9UDWzCcALac+6m9iZ/DrMt1vlpIxCnwNmscLVxcEEro=;
 b=bmPp26WKymhKKC40KTIm6d7Okpr75Wk1I0szGm6B/agSf0FXj0ra3JzPbQevYqxiesgCD9r3PilDIsj1ZysIcmUSy0/KYHmnQJe4kv3YWjkfcbaxxA+f9XGO0qKmVHhTYPLGcuWsk/4Np7Qh2U7gOJlRbcFBp+6VNjhu2h+yy4y03RI2TRlsNMyaQpJ2u/SEzvwKatZA+GEouh70hmRAo133cn35dZz/+dyYa6Xws2jkxCHL6sKPT7GqydOGJqRIZhlSGOe/TD7Skm0YvDD66ARU+LFT1+D9Sednmoy42zc/tM19tA9iwQ9E2tCFWORckJ/LMdWLPlMI2aArDcQQHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9UDWzCcALac+6m9iZ/DrMt1vlpIxCnwNmscLVxcEEro=;
 b=EzWJHldssaPEdBAJF4pFnUNxfTmWl81r3O5iiggxLK15eMsGB3ErCjcNjL53rFhf3KDL5IMoNiRTTvZUw5Ga3hKSTt1zupWZ35R0mAmYwhYe8wHgJ+VH5Y6vdJdTp3Kqf1RFEzzriFbT2MetbKmbSa7+C+1e99cWh9J4WWypFX4=
Received: from PH7P222CA0022.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::27)
 by BL4PR12MB9479.namprd12.prod.outlook.com (2603:10b6:208:58e::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 17:00:25 +0000
Received: from MW3PEPF00001658.namprd21.prod.outlook.com
 (2603:10b6:510:33a:cafe::1c) by PH7P222CA0022.outlook.office365.com
 (2603:10b6:510:33a::27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend
 Transport; Thu, 31 Dec 2026 17:00:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW3PEPF00001658.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 17:00:24 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 11:00:23 -0600
From: Abishek Naathan <anaathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alexander Deucher <alexander.deucher@amd.com>, Mario Limonciello
 <mario.limonciello@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 Maharshii Patel <Maharshii.Patel@amd.com>, Abishek Naathan <anaathan@amd.com>
Subject: [PATCH v2 1/3] drm/amdgpu: re-allow DF cstates on resume
Date: Thu, 31 Dec 2026 11:59:22 -0500
Message-ID: <20261231165924.2082-2-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231165924.2082-1-anaathan@amd.com>
References: <20261231165924.2082-1-anaathan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001658:EE_|BL4PR12MB9479:EE_
X-MS-Office365-Filtering-Correlation-Id: c80414c5-5144-4e4c-dfd4-08df675f8ff3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|36860700016|23010399003|376014|1800799024|11063799006|56012099006|22082099003|18002099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261009223027099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Bvel/vKubkk2Tq2BVzRygWq4SSc1fcPtTxxKclZjouJmuTj5SJH+MYR26351GgiVuIy7HptdbXtG79sDs7FhMvnfZvbRyOTcuxJTvLRGjyUZoe6n7hCUjVU5KVJO30W1znwRUYO+ZUZGP+91RK434ispG4WEk/r3Ui4sbXziv2QXSKuvHpanuoZqijg29JK2aImbf53objZw/t8yz7+nyhK0V8v4sURwPcj/DzlfB0lLd1FQve2rijnzr5UUDJ9fMXY1dBEN0Gy/Fqtl9fnq72zp0BqCD+1qghN003w+8g3IJu+ue97tF/snJKMMi86LfuIxOTbv6frHFXRnfAaqul+W2C2cMoV5M5cObGusej7CJ5bc7CKqVKpKHvaSNrpnhWBkmZmIjVYLOrIeTPfi53Ieq5RLuxLBy1zPnC1h5dSZM5b8qDqQ1cHGQCdyyS8CfTkGm7wc4tgyKjV9hJ/Yr88E1GI+L9jwEIG+IFbFqWI/FNctfzZmgPMSb2KtVMbw4ZHlAcwAIQF/7pUj+NHKbB0/7LVZueN3YxOpwUacQY8ZTCSDHrYrOcvAaqGVmIHRwrOCq7k9sjll+omFfKMpXDstfa4H37HoUhZhae0+bIITue+sfFL5ncuvq+VR519xQPA9TvtjM5MNpyxXqWnAUtSphamkqgXJeP/1Hvawie0uZURSkoQs41CI4oPNWvPvZP4cgX/V21eXasMlIN45Fg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cGmJWozYv2iBGX9QcdXW6YmATzEgQ48CIRBIn7quCtYxerBHal/xoaAUKtvEKySSYa9EaQDBtg3Dq9Dp2TuHhbabsLbtJY+XLUwauweEh7vA2sLqd4ZYH1ss5EllXCquOP21f759WjflT0H0POda31kHgIxKfxXgQODhZgJt2UlFSMbt01V2IzPao64buUeW5TjTfDmwWvXnMFiD3sIgq99J2BQBC6wM22Jg6QkDMuP7LTjOzOWaeJDmUmzhqXH1AZ4h4wIdf/Clk+ihvfPfU6ir3nfVYUX9RkwnekIUIIRw/7BIG77UKRVE7StgiySujqcuIKJcj6V84uc3jVGC0/x2d0v91rTT3Zumswf7hqk+qupXdc6kvGRwQ923dVed9oEXrBvgeAAmCaha2admsFaWOxNk/RbWc5wO3X9Z52jfKyNlPtgnT7z5qQW1ClrV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 17:00:24.3239 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c80414c5-5144-4e4c-dfd4-08df675f8ff3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001658.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9479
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

When amdgpu_device_ip_suspend_phase1() is called, it disallows DF
cstates and only allows them again on its error path. After S3 or a
reset the SMU is reloaded, which clears it, but with runtime PM in
BACO/BAMACO the SMU stays alive and keeps DF cstates disallowed after
every runtime resume. On an RX 9070 (SMU 14.0.2) it costs ~6 W at
idle (8 W before a single runtime BACO cycle, 14 W after) with all
clocks unchanged, and it stays that way until the next reboot.

Allow DF cstates again on every resume once the IPs are resumed, to
match the disallow on every suspend.

Fixes: b31d6ada8346 ("drm/amd/pm: disable cstate feature for gpu reset scenario")
Signed-off-by: Abishek Naathan <anaathan@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7..715b49947 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4846,6 +4846,9 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
 		goto exit;
 	}
 
+	/* Undo the disallow from amdgpu_device_ip_suspend_phase1() */
+	amdgpu_dpm_set_df_cstate(adev, DF_CSTATE_ALLOW);
+
 	if (amdgpu_device_has_vkms_modeset(adev)) {
 		r = drm_mode_config_helper_resume(dev);
 		if (r)
-- 
2.43.0

