Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936EE606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZveEwKvO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D44C110F2B3;
	Thu, 31 Dec 2026 07:14:43 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010060.outbound.protection.outlook.com
 [40.93.198.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CDB510F29A
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X2Rxlnod1Zc7gOL73y1NTaU+ECUIDkqUi43GbHEKn0PDRLc0Q+G2OSdk81r4pOqTCJp0MlqzXzsYCG0niDOSP37QDMYySbRee6Jy5DMY/EM+0YmKXtjDwTA2XPDoqt8qE5xYpxa6/2/3OJ0IKsEUqNFLf0sm6LzxG7Nq8/BFyEnt4iRp0greArXfEcm21XEWz5ZkaLgTE40WESsf5CJAf2SBJiPFeRflL68YOZQWtzfNxHfd2VBo77kOsLNbu66MkV8rm/gUevSQ1xiX7DpJKQM4eJnRnWAk9oiyDb3Qltx5ci0x+gXEq2ocOPKcjUEep8RPQInOy5WF8u6RaeiEjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QhIhMP4i/qku0ABIHOjlNP/oQcvfUOndexrkUGFhLmE=;
 b=OxogjmYPB6PFTkleNDfB09TQIlpktrq6AcZNDIQyz7g3AYa9coftAw3s0Y95c9sspcZHDUn2oqNsK3vnNDAcOh3bPQHPhkxLkrabnGBl6PSmUrE0f5mefw6W/LVvRBcwZt2e+spRGPT6mmy9LY4xVMK5eX84EwmKBIkX/LuXaoz7artQO3bzw5VdI3fG+CWtLq1m6GiibKGekq4kjrJcYnIJe+K29h7rFoRoUeLFDVYW6PTyMKWG0CsC8RCgec8ay8WFV1izGG04JZUud/wPOJULP7V7swh226QuO5wvJ9KLabwNgLot0ezZGr5QG+5AQPvrS/JcXi6Xt5gKIMN9eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QhIhMP4i/qku0ABIHOjlNP/oQcvfUOndexrkUGFhLmE=;
 b=ZveEwKvO7BTGsOTyKeur4fH5jsVM2L4DGs/fWgaqJ+PCINZMtSFJPgPIOif+pWtUkE1l0PpevLfKTkbiTL0l1Ri5x3rjkkTsvtAMf6qFtAOsWPkeyU1BSBWkMJDKElB7P9m0UnB6uekwygkvrtKpLF0qU/wnYY3vflmawATZeFI=
Received: from PH8PR02CA0036.namprd02.prod.outlook.com (2603:10b6:510:2da::28)
 by SN7PR12MB7250.namprd12.prod.outlook.com (2603:10b6:806:2aa::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:16 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:510:2da:cafe::90) by PH8PR02CA0036.outlook.office365.com
 (2603:10b6:510:2da::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:16 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:10 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 20/46] drm/amd/ras: update ta_if.h per RAS TA
Date: Thu, 31 Dec 2026 15:10:56 +0800
Message-ID: <20261231071122.3105806-20-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|SN7PR12MB7250:EE_
X-MS-Office365-Filtering-Correlation-Id: ecdda3bd-abc3-448b-6f38-08df670dadf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|23010399003|1800799024|376014|36860700016|11063799006|56012099006|3023799007|22082099003|18002099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: b3Bbv/ADaKvtwExR/CUW9gWSEh2HhppkiCiNI5bl8lRCniieOUGMhskXfd3tGsw4489GhC/eAno6pDcW0by2TyUTgOxYuUDIdo9pFzBeIhjjR82InBcHtCtWDW9bqqVf9+JAdPXueotQp0obtW9Wh1KOp9NFRpujo9bxZBzt5phs+s51JzRWYKP1mWyEWfY9c7n35xGqppylNNbg0Clou9u0CVguhp8wuj8HD4EZW40JjYk84CXJ7ODagDa33/pMqhgy+ZAOOShL6g8XNfU73oBuEgIW1lX1+afNhgTeRZ76g3GV7iN2Hw1hN1iZKYiuS+IFOzqbGETDIOGTqt1ho4hFCfNNHSQijsFqyEZiit0M4t7QPqyYWXd0CWwv3G23vcTosHv7qJLucY1+5GQDKZq/99aCxaG/uwa7Ua4its0xjO6aBV41rqBrNpLYlWMYKF8ynRphdDqB/T7pJV8PiG1hFM8GggJI7zNgsX/mLh6doVOzrREuOfkj01urlxMTd6sLfzSwHl683dN74y3wiCyrd5RIN39y/zkKgDcXqBIa7VBeHaqY7ltwPpC8lV7ER2nwOyHjUEVHem3VCxSdrEa7Sa8hPSlFM+1Ou70vrDgbbvEbWtXT3eLnDV3R8xkTAzc7jGMHCm9k4Rn33bNckiToiT7t7qoUImR/fEmcgJ20zPzTrNmmbl/cg770Meo7Q57P8NpaKDSERFaeWrTEYg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(23010399003)(1800799024)(376014)(36860700016)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WHX1D5B9r9ORhQQ/ukf50OLovslnVJWj2BEg1vu949G7tMbsKtbggR6lPun7vOnVTg0novhztQefObCexF4pSDj8fiQsdlFtfBFCJ7g0fFhLTFywvcRlkj+sZ51Uj99wj93hwzdv5gVymTQ+5nEKPd0XxAHOtHI+Bpm5x64jv56fiVrbxX9mN5B7E2QlNHjMXUpLkNU02J9ErJq6pcxq+yjJBJcyvAT9Ab2DOBJW55RU/7ScagR+DxSUd3M1/VOp9RXn+iGtSnTXDckV08Bh3NTWSiBqXY/QM1uapmH/GA57lt/uVnI/CgEdVrm6+a4l+5AtUaGOV/T1xJ1xD3EDeurkIk4+m0HXpx5cn21s2BPD31pPvhwrznuift4my034kOamScjIB7MYX0Pp/bSsXGo/dpRN9lwmSPHpaiiHG6HV1LnWQWFE97tVVMFwmARC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:16.0277 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ecdda3bd-abc3-448b-6f38-08df670dadf9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7250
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

From: Tao Zhou <tao.zhou1@amd.com>

Increase reserved_pad for ras_ta_cmd_output since new parameters are
added to address2 field.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: Stanley.Yang <Stanley.Yang@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ta_if.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ta_if.h b/drivers/gpu/drm/amd/ras/core/ta_if.h
index a847b0035748..de3df94029dc 100644
--- a/drivers/gpu/drm/amd/ras/core/ta_if.h
+++ b/drivers/gpu/drm/amd/ras/core/ta_if.h
@@ -440,12 +440,12 @@ union ras_ta_cmd_output {
 	struct ras_ta_query_address_output address;
 	/* the bad page info is stored in address2.row_cluster and
 	 * reserve_pad.
-	 * 546 = (offsetof(struct ras_ta_addr_output, row_cluster) +
-	 *     sizeof(struct ras_ta_addr_row_cluster) * 128) /
-	 *     sizeof(uint32_t).
+	 * reserve_pad size = (offsetof(struct ta_ras_addr_output, row_cluster) +
+	 *     sizeof(struct ta_ras_addr_row_cluster) * 128) /
+	 *     sizeof(uint32_t) + some reserved space for future.
 	 */
 	struct ras_ta_addr_output address2;
-	uint32_t reserve_pad[546];
+	uint32_t reserve_pad[576];
 };
 
 struct ras_ta_cmd {
-- 
2.43.0

