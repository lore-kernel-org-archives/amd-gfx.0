Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C496606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YBRWUOkx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E09EC1139A6;
	Fri, 18 Dec 2026 18:29:12 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012071.outbound.protection.outlook.com
 [40.93.195.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73C4E113993
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:29:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rP9GNnF9Y94PL/MFTonPcarJBuOoGtvJ2KASSuvvx0qJ5R/ZM/HuGaOLTVY6Xa42vohd0QWuTvaerper0vh4xmpkprGdexwHKkiVDCsL2SvmmfG1GtLknbWwgWGWn7iLsXuZsb/fbTVfpqykjz6dPE/FHPQQ2hHeI1vRXtAIBvbBu6eaK4zYaUWL985TryVELZoQ5kPyJWY+n9wWcAofGD4R1Uts9CpoYpR22vVW/h9l64L4ur22Z+DZd3HTXvTVqD41IX3xD5ppsDpl9A3yCwg7K8AFh54SoyYEs3GgJq1IeNxTmqT86dCw6u9iQQZtPEHa+PbJG0YdGDzbB8JR8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WBciapywzRM1ZuSmQhXNbrdW62XZhXhzY50MKp5gNq0=;
 b=cTjxGZCmkJwhiQRYpwgCD8GfMyVIjUsqQ8HjyLfPHSK3tH/LexJPVFoLckEMJHBE4pbrfxQqQgH8mUjkN7YfVQl6kKWFz08vUZ2sxacXpW0sv4eCotnmp3z2FhaUY1m79rolZI0dDONAetYzUjyHwmVCxYoE3lqmYrzO0KpyS46juI5CV/sDRgAficSOE1DPacnulCUa8p4iX9U0BLj4s7vtNEuTMAU7NQ2/QLjJ+fChkxEjkTuit36pwY4BbsUzRaie1ejmJLgVIk/Y0x1BM4F48yEy98NE7pOUS/s6V0cOxpp8aKS6cDtzMoOnOQcZPzKldxwWzrsMcWUB5tuWpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WBciapywzRM1ZuSmQhXNbrdW62XZhXhzY50MKp5gNq0=;
 b=YBRWUOkxAbX7lGKSsRhgtDGCOz0/iwj/UPonO/ieWtma91m02+jTWnOue4OaU2OaoNVhzBw1nHdQbskfVAdvG3Mv1XiY0qJUsI9QUant7fYVYadk58NgW4yZL59TXqgA5Oq0Xn13dCKFk5y+jw6HrF0deQVXVMd0qIMSbfymvh8=
Received: from MW4PR04CA0114.namprd04.prod.outlook.com (2603:10b6:303:83::29)
 by CH2PR12MB4039.namprd12.prod.outlook.com (2603:10b6:610:a8::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 18:29:02 +0000
Received: from SJ1PEPF000037AB.namprd03.prod.outlook.com
 (2603:10b6:303:83:cafe::2b) by MW4PR04CA0114.outlook.office365.com
 (2603:10b6:303:83::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:29:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037AB.mail.protection.outlook.com (10.167.244.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:29:02 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:29:00 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 10:29:00 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:29:00 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Kevin Wang <kevin.wang@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 3/3] drm/amdgpu: enable fine-grain clock gating for soc 2.0
Date: Fri, 18 Dec 2026 13:28:49 -0500
Message-ID: <20261218182849.1352355-3-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182849.1352355-1-alexander.deucher@amd.com>
References: <20261218182849.1352355-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AB:EE_|CH2PR12MB4039:EE_
X-MS-Office365-Filtering-Correlation-Id: 59fd8a1e-8d22-4b4a-0704-08df5d34ca33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|376014|36860700016|23010399003|56012099006|11063799006|261009223027099003|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4ntKr3NUvF+G+FLRoTDDDE+06iprLXcIYi26faVebsup+NJgtIX17CcXMgmy+MMlugOBjFbmPm8GHy1DOqA1O8EJk1t9Mh2TAeeLEcwVFmYvHCZVmDG7UI6tPBsip+KykvmYgdaHpB7WqjCpghrXvRTK0u0o+at6bO47/+0rWppv1v0JTKuE/J/+SPa299UmppyExUNNBs+NgAu6JB10uAcnNY935pIGatc3Ptmr0r7911pdujEgx/K6RbtegWjZE6oHEcnwCzApRlqqioaMEeqScS8JIuUs2NtVTV666Ykjxkcvp+zkMcfp44MZwG88hNX0YAe06o4A0qmTf+OFYlBHt42RPtkwiN/bJHN3c6ZpNCNBCdA/+11RDg4XfHIXSx1MhkG/fkT6JC06d0R7SogUECJv4Dwo+v1BZ1fNIbnNbmQmHoSX2vWspk0cEH8YSZ33DNufWoDB+QGlKRLRHCa6KUC3lgrhsrq4LsVtldT0eZs5iSBsBZHYjXRs/3kNy8gsfyQmEzyd5rqpLsP7sgdu+qhL0gFC0yx9DcZoHpoxEw1IDZs8hIRy+6BokZzIWeGAFIgnPznGfk6Is6ijYhta7Dr4hmoYIuNoZB1cVutQAhnR/3rT0SZ9eL+p3Zk9VgV0U89pTLll8A3cqP3mXuE7CHHCrQCAjhiLKJczL6XFrdN8tlgPNmajXTwBXQYG
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(376014)(36860700016)(23010399003)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VtckK9AYZln8cVLeuKRNjuYq/3wk9un/ufYVfkp6Hae1trr/EsAl1wrue73d58OvD5mUzxUHXpDw2hJGfnEEewZo/V7nSVM4x09sON7WtMAOqKT/XlaAVoKyfboHbk1Qi0hu8mRJ1bZ9J0uLih76CXrNpsupt/x+Jr4CYi1/UWWBCYj1mC7F0DlyxLVS4gPF9Lg8VQpRPVwe5YOvjEUJrF2J10Eaa1/i+9+t1hFyxGzmjInyh0KvtiARZMZkJnqxQ9+5DjSTDw7yjJvJnlpSxzgrsVrTkQn4zwRioKrT0f9Hu5dmqokH39U+3O6b6KNqNnytkfIjWC1rZAfNUGRSiQhZDFvuTc1Vcjwe6sDoPUr/eHYxXpKgRk3gqYSXEhdd7TROW9lVanAPhDMY4C6+x6Gt1bJmRa1JHstWwP2I2Ysg2VNMg+AESGC8Erm9Svzw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:29:02.0637 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59fd8a1e-8d22-4b4a-0704-08df5d34ca33
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037AB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4039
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kevin Wang <kevin.wang@amd.com>

enable CGLS/FGCG/REPEATER_FGCG/GFX_PERF_CLK cg flags for soc 2.0

Signed-off-by: Kevin Wang <kevin.wang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/soc_v2_0.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c b/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
index 2b1bb87cb703d..1dc8e368551a0 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
@@ -356,7 +356,10 @@ static int soc_v2_0_common_early_init(struct amdgpu_ip_block *ip_block)
 	case IP_VERSION(13, 0, 4):
 		adev->cg_flags = AMD_CG_SUPPORT_GFX_MGCG |
 			AMD_CG_SUPPORT_GFX_CGCG |
-			AMD_CG_SUPPORT_GFX_CGLS,
+			AMD_CG_SUPPORT_GFX_CGLS |
+			AMD_CG_SUPPORT_GFX_FGCG |
+			AMD_CG_SUPPORT_REPEATER_FGCG |
+			AMD_CG_SUPPORT_GFX_PERF_CLK;
 		adev->pg_flags = 0;
 		adev->external_rev_id = adev->rev_id + 0x10;
 		break;
-- 
2.56.1

