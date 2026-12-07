Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2AD606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 11:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SvN2e2Mu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A01EA10E515;
	Mon,  7 Dec 2026 11:16:21 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012059.outbound.protection.outlook.com
 [40.107.200.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C5FB10E515
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 11:16:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eiC6JxgUAd0DcJZGcEJJT5SNFFHX64xldkd9UeEvdtFjdPr4YOqPyWaO3FWCnMI2anJcLx0t7j1eV7JurjaHHe7/57svL8tdCekEtZCRGyvv4h0R5KB1u0x9IsSnnerncKlh9xxZ4kU9j1mUkzpb7eOye43mZmWufnD9fJMeMGYO8PE9IoBgvQW1JD2jzB+uWtS5S6Su4wTFrZkss/irEYa3L9lf0Z/+MXOtbWKt62xFK5y7j7NY9lv6lr3dIePCCgf4vrrC+zIUT1OsOy2ccYqSkz4UFIAQI7VJJQBtqqJPP7+oMrEAvL7FdPH/Pt49HC2ZcGKUmL1xFbAh+l01aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mxUagdxwUZlcCFNbRSQgaGlfFSMdeyr94entacTBMm8=;
 b=swe2zNClHk6U7deH0sdLv0K531iR/rK3KlhUXXwFfRy5Pc1ssYgItN8CdaiqWBEyHud2UChyEHUg0upAnRHwqxzL81YKsESKSxsgFlz0E9nEVaIJEwEzVYNxrWOZdOIj21ISAJR8/48UKuKNzYRfEHjjoEVFh02msoBV7AvWqNulVsGD1VVTyKeN0Qb9biCtboN0dghJUbXadDHh3miX5ukv7hV0QkZNFWjpEzKQRl46AuRazSi13psNjNs3tSGJxptpeuRGIm5phc7MURTs0O8KHuie3O67PPOvYRfv6bHh8+yUr8zGOMvu0574QVz8sywUbUFp2ZOi1dkbOR5KAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mxUagdxwUZlcCFNbRSQgaGlfFSMdeyr94entacTBMm8=;
 b=SvN2e2MunEUo6iD5LnmD0vkfFThh6tkbhaipOWlBv/iedXRjiUyul/MYuS1uJen1aU8xzDvkYsxw1YKYwxQWoYcxv1rJY8QIa2c/OHX1lSgomMc2MTqFi8HolmIiHb+i1crqbXLbO8dp/NQwgIXT5PQvV6ohbSfsCH3iO2EEMcs=
Received: from PH7P220CA0180.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::30)
 by CYYPR12MB8750.namprd12.prod.outlook.com (2603:10b6:930:be::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 7 Dec
 2026 11:16:07 +0000
Received: from CY7PEPF000000EC.namprd04.prod.outlook.com
 (2603:10b6:510:33b:cafe::43) by PH7P220CA0180.outlook.office365.com
 (2603:10b6:510:33b::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 11:16:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000EC.mail.protection.outlook.com (10.167.247.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 11:16:07 +0000
Received: from satya-SPLINTER.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 05:16:04 -0600
From: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Lijo.Lazar@amd.com>, <Kevin.Wang@amd.com>, <Christian.Koenig@amd.com>,
 <Satyanarayana.Yandapalli@amd.com>
CC: <Priya.Hosur@amd.com>, <Pratik.Vishwakarma@amd.com>,
 <Veerabadhran.Gopalakrishnan@amd.com>
Subject: [PATCH v2 1/1] drm/amd/pm: report FCLK levels on SMU v13.0.5
Date: Mon, 7 Dec 2026 16:45:32 +0530
Message-ID: <f4f97906ae530cb06e1ddd229a503cc380361d38.1796639944.git.Satyanarayana.Yandapalli@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639944.git.Satyanarayana.Yandapalli@amd.com>
References: <cover.1796639944.git.Satyanarayana.Yandapalli@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EC:EE_|CYYPR12MB8750:EE_
X-MS-Office365-Filtering-Correlation-Id: 441be102-4d3c-489d-b8c8-08df54537d74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|11063799006|6133799003|261009223027099003|10067099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: oUzUK3MNujgn/0hyD3uC1yMyL4Eo8xQ7sRX69KXH+cmNBk44/HIT1c29Cqs0z/0nJWwT6lcKK44jgLkvPM+TjUP394R3NZ0cKr5X346pvJyVOsF97XPuS/Wejx9u0d55Bzmcs9HHlncOM5AZ20JkHMbh/+Un+il1iIoN2hdSgQoDAxkEHZQfGdcZCj5MJf+Lu/UqEoWl6+DZJuimMHtINrG2YyW2Z4mxC4GKzmb0YaBuM2F1G2zJE66r00BvTeBGhzID/6X/v3MB+zzxjHMFoxXrh1j3M+EwmshCs8ztPHDkPRLVUIMWs8A5FRVjuHFB8tleEpkPfOqqQWN1K13VRDvcPNXNV27wvBReWhEw9/hEUW4vsj153Sb2z1ShEaK0D5UAH/RIl87Rs+GZsSetKb+PVXVJskcJLr2Qj+kKuN07XmFuW194oLr5bEIUEntzSLP43qzOJBBB6fUF6Oq7Yn8C09lc/q/YgNom2jYlK9FjYAuZ0IDrr3AHiDZmnDlHnJVc4KJlq5ULDiTJyw+mcCB4+90y/XOtyNjfLH/U4JF3EGqnz/gZXHWHvZK3dKiptt4UBs0Qz/RgxfwQIavRdP9PKrNUbj4yBJoTb400Ow/Cpe8OtbJWhAJFGoX9WiqKOfiYpSWJ+Hka8objmVA/GqLoyvGE17cR7bDGSvBWnun7MHpfOl9zQ4uc4udUAm4pc0h7ff12a69E1C2p3d8RtA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(11063799006)(6133799003)(261009223027099003)(10067099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HCqDGZXuiwmr6g/LTWVuPjz8G6JaIqUm5SzTTlsCcD0ftrSPwwXSbJ+cyUMJguXWRUWxDewY2Q8gHNDRVoo6ah/cHOZn0Vza1a+lf+uf2EYv202Vt9xm9URnTtUfuI4uI38g+UYdFOmSuND0dr2WW5BZ1HOPcdO20iawoWM6TZKKeqqv6rqpFXTjX7Z0ffrPV5e3hrl1pE4tCGRsaCxvLZSp1IDi09i25Ht1ZRvRZkq3aSrFh5jSxWE12qtg7eTwgt6V7mkzVTWGMoHfNWboeaGfqjpa08Z+ZxZtfNXXIwiFUzxJhAX9xyjnVnY9IUligqmCVcByT7qSvyVz4sMJuJxro2l4Dxdk0fUT3RDnXBCyr8+DNzswWyKXRLiu3NzW2QMrGy61saiTuZTo0SCK2akNyYxp5/DEphYMmoEGObGwPAKDsN0eyzi5wpUS2eBA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:16:07.2883 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 441be102-4d3c-489d-b8c8-08df54537d74
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000EC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8750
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

Reading pp_dpm_fclk on SMU v13.0.5 currently returns an empty result.
Although SmuMetrics does not provide the current FCLK, the DF P-state
table contains paired MEMCLK and FCLK values.

Report the FCLK levels from the DF P-state table and infer the current
FCLK by matching the current MEMCLK against the table. If there is no
match or matching entries have different FCLK values, report the levels
without marking an active one.

Signed-off-by: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>
---
 .../drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c  | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
index f95b15af436d..9ca3ae32978c 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
@@ -870,6 +870,8 @@ static int smu_v13_0_5_emit_clk_levels(struct smu_context *smu,
 {
 	int i, idx, size = *offset, ret = 0, start_offset = *offset;
 	uint32_t cur_value = 0, value = 0, count = 0;
+	bool found = false, ambiguous = false;
+	uint32_t mclk, fclk, current_fclk = 0;
 	uint32_t min = 0, max = 0;
 
 	switch (clk_type) {
@@ -928,6 +930,44 @@ static int smu_v13_0_5_emit_clk_levels(struct smu_context *smu,
 		size += sysfs_emit_at(buf, size, "2: %uMhz %s\n", max,
 				i == 2 ? "*" : "");
 		break;
+	case SMU_FCLK:
+		ret = smu_v13_0_5_get_current_clk_freq(smu, SMU_MCLK, &cur_value);
+		if (ret)
+			return ret;
+
+		ret = smu_v13_0_5_get_dpm_level_count(smu, SMU_FCLK, &count);
+		if (ret)
+			return ret;
+
+		for (i = 0; i < count; i++) {
+			ret = smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_MCLK, i, &mclk);
+			if (ret)
+				return ret;
+			if (mclk != cur_value)
+				continue;
+
+			ret = smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_FCLK, i, &fclk);
+			if (ret)
+				return ret;
+
+			if (found && current_fclk != fclk)
+				ambiguous = true;
+			current_fclk = fclk;
+			found = true;
+		}
+
+		for (i = 0; i < count; i++) {
+			idx = count - i - 1;
+			ret = smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_FCLK, idx, &value);
+			if (ret)
+				return ret;
+
+			size += sysfs_emit_at(buf, size, "%d: %uMhz %s\n",
+					i, value,
+					found && !ambiguous &&
+					value == current_fclk ? "*" : "");
+		}
+		break;
 	default:
 		break;
 	}
-- 
2.53.0

