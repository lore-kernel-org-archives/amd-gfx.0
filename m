Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C57606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IXCEWy/X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1D2A1125CD;
	Wed,  9 Dec 2026 19:11:31 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012026.outbound.protection.outlook.com [52.101.53.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E11581125C1
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:11:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TnygDe6Vas54NDfIv9wn5poZTN9yw8aBKWrwVjz8OOtpb+2NKHKd3AOXcPCAA0xyGDP5Vg3ZJKd2qcZma/yHIwwYjlWTDpCmAyRNqxRApgwlKXzCa/I4aeT2YnlbMWJMmfAw2zjm6qV/HeieCck5qDCf/nLtgm1su4m4did6XsMUQ9cpXC6L/27efjLNiZZvWAZOHsvsTsU3edwsto+7TmV13vR+RxG3Opliv+Ht9fnu8eo94qE0Me/lFfF6SRvo1DcmudNf/DKtpKdiKOX4DV8kzeCpA3ohkiySEBtrJTwy6uujv2uw8LgVSkOzBXeFwuiDuxWSD4d3p19uL21zOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rxIZJckg/kMJlW8cjeiidizc+XTbo0JmFVu3wA/dW0g=;
 b=lRm4IY2bEcdsdg1lDWXmz+3wUhCz2Rtt0SlQEkPYqNBKsCt3EFLcEJ4gD3ryHpXUFqJl8iXT6zwjop/n64LGApApYeEcW7HQ2T9kTiTQDf4VZtebz5KlUPDClwED7trChV51jLECJW1fRjdUqjjQuqer+QptFSW7pZzUjeWaW0S6mCxwi1E5dN2OV+IA6WaZ0uRDQJWhzq/HaFjqNUOXTSWyVjIEmfx8OUqk47RBx63o9zA59bmbzYo4XTAHyRW47lZiD2upqgrux5521lg/zuuJxfFhQZLYGkPtZCAQp36x4NNNUe3KExdJHjuna8zNCQNRkwATjbY696frUh8IBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rxIZJckg/kMJlW8cjeiidizc+XTbo0JmFVu3wA/dW0g=;
 b=IXCEWy/Xbn1CwgTNV2dOkuMjHyq9XztKXa8kBoalBlpHjW9UWDY9erzmAw7V4huq8S+WxrewnZ5TFeUKwTu2krFP71DAu6sy/bzZSNJnyngbiDfzSwu1wPJv4CypnJ4NTtzAfQoJEqI9jRt8lTFmfL3H9LqWVbjt7vCy36P54Vs=
Received: from BYAPR05CA0057.namprd05.prod.outlook.com (2603:10b6:a03:c0::39)
 by DM4PR12MB6351.namprd12.prod.outlook.com (2603:10b6:8:a2::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Wed, 9 Dec 2026 19:11:13 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::10) by BYAPR05CA0057.outlook.office365.com
 (2603:10b6:a03:c0::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:11:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:11:13 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:11:03 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:11:03 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:57 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Roman Li <Roman.Li@amd.com>
Subject: [PATCH 50/52] drm/amd/display: Disable FEC for 6K tiled displays
Date: Wed, 9 Dec 2026 14:04:38 -0500
Message-ID: <20261209190716.1867917-51-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|DM4PR12MB6351:EE_
X-MS-Office365-Filtering-Correlation-Id: bbdfe56d-d447-4708-b2c0-08df56283122
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|56012099006|10067099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: fyx3zvucjdDH7LVOTdFIz1zt/l2WUm7IBGETwgOfQ6LcCSwZJkBnHBFSnUTRdFrjOnQkI7EQDlrwlU4F2dG4xgVq+HY5VLj7+roj4YuP8CK5TUjOdTChVYyJFtbO48n4x1j0paKFNqw/63On62V1KoZCuidJcogFhIlifXatBwF3ZneTXC205IZTxr9NfVEThU8anm4MhEiMc5lmg3Gf8WtMw3PlMShxZXd7Ho2kymyK9K7vAFQEWZFV1sateZzoj8ZHAoMV6UK+zss0hn54Sb36gWFMe7CCUZMah2WkGj42Ctg1vhXL4URq/jItdDJWYR5GgQ4mRSxZgUwoxFDk/2Op0Imbia3ZignhC7C/KpdT08e3Uo4fPbKhQMeV8kV0pBSNDqXIrrKEePg6uRS6OfwIVAlSf3qPxlE5sYmRTAUvtBAtAfECZtU6Xg0aL+KVUR4HaXj1DGmT2YD5sXfSB5P6YvOtdEh4NXZupQRiXeIbeRmnHKtTZROMcGIGelxBI//RoHXIgTqG5wVfvi6Zf/gWF0nun+MnT3LZvr9rtdSgcujXV5YkTma2BqXjrHyUONalTOA9hMxI9UQuQ/Eb4OuE0fg4P+9LN+koxM2xtfz9BXk9KKn+9kJDxL9UYPN3hCUuUIFfhxRuDOQAUuIUEKERGxdi6uGjtOlU1pXYwEtUFXt/oHMQ0PDBZ97oEr8AMzY7IMBwdevG688c3ppWJg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Vs8jpX9Bp/WD6zX9ykd9osM1Mf5M7J6bkMmTSjwCa3P17fqsK073hoZPnFq35Vr4mydCkjqASFXBPa4SOng51J02YCvH8RkdtObI0lnLPnzGg5CioXBNfEhcpGfylmv6/p2hNZ5CiOAw5O+bjWXJ3aNesuoVfAzfUwphnE5n1VKkO/AuACJ2qecMXbguj7I4sQuryldGa58HjWWgA+7yLihGnQZPxHpVnvthL1E9ov7C1wVlf08oPtBVeiQaK4gi9eAVFpSPlVIcmchME8rtRm80qMZx1MzbhHLV+UprIE8uR7JR9iR2OARst0ERtjk00Jd55BQkT3UTnnAiiGXrFMXPob37/EM2BBAYFiqDnSY6zkCmJidBHQZ1kIdkSDt7gFbbHQ/D//TfIlGy0bik2vSci2diLEuVtcx5M8SPb1TukaTUvo+OKljUvDdL4vd+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:11:13.1789 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bbdfe56d-d447-4708-b2c0-08df56283122
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6351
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

From: Fangzhi Zuo <jerry.zuo@amd.com>

[Why]
Certain 6K tiled displays identified by panel IDs AE22 and AE2E
require FEC to be disabled through a panel-specific EDID quirk.

[How]
Set disable_fec for the AE22 and AE2E panel IDs.

Cc: Roman Li <Roman.Li@amd.com>
Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 26bb45d83805..2bab812dd0bc 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -148,6 +148,7 @@ STATIC_IFN_KUNIT void apply_edid_quirks(struct dc_link *link, struct edid *edid,
 		break;
 	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE22):
 	case drm_edid_encode_panel_id('A', 'P', 'P', 0xAE2E):
+		edid_caps->panel_patch.disable_fec = true;
 		aconnector->manage_secondary_link = true;
 		break;
 	/*
-- 
2.43.0

