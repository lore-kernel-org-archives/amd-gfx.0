Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4080B606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=buuj4RVQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D099510F2CC;
	Thu, 31 Dec 2026 07:15:14 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012032.outbound.protection.outlook.com [52.101.53.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69C3B10F2C5
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:15:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XrQAsBdl96f56E0LxUGHw3w6b80FdOabEQzu4moD+FtOw97Vy7r2uxD2FZ9MFJKfpkqjcgro4QVE3aex78vUT7Zb5Qw1w9vJe/5wRoj7wtWSDIdHfpewcBgS69T9hKEzVO03QZ3D+1/yEQsc6bZ2e6ViZgH22wxlOZ6v5VoT7ZmGHtU6R83BwYEQK2VO4LdOxJ6qMV6xrTs1zzrGWwf/T9hld+HVxTImh+HYjrbpuTteoTd2E8sAIG8M9A5xmMTxF0RgawRf5SnTVf7IwgO3BP5E3z+dQar0oxjfbGI7kJ2PPajV/560VNdLO+yiy0tz3KuotALobN17JIdtHmH+UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yZUUxvOeGNYmuZDr7CZf0DaAnJHnm0E7dYSthkYNwZE=;
 b=M8/vkhbPGBPc8kDHmyI/4OhixIV5XZGdK+jcDSrjvRhIBIpiPHeahGEx1KjuDEiBuL0FGYh0V5TZK2BkPyfllpqn3Sxw7P7Cd+ULgiShRAw1iY0qNmtfxy5x+m7JV0g+Zy4stQsvQc+eceJsSKyTiRoadII+Aqr3YOU0cQ3KVLGKweSGkG7Zqf2TfFXGiubTdYtz8NhVh0QHHTaysA77ui7MbNgqMo0OoM/djRNZEIxXIBC19LawenobftIB5BqrzDebp482d2t/ePet6WRbAPnEV2NEM9BQ4OqH01nJTSochPvJLsJYMY+K3VurZCrf9E+NHRgjFr7Xknj90G8wiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yZUUxvOeGNYmuZDr7CZf0DaAnJHnm0E7dYSthkYNwZE=;
 b=buuj4RVQ0tX0+19aHYV8Ismej9sF7WvppsoFSM+pyXqxDcoOQOu+R9vkE8lVXRLrkB/6ZSf4uALLepKLS9HZ4+/0p3Ycq5stu64Ag2ORwwjoJW/IWq+1AiDEdCbLV6xsMJnCUq5c3dThROLHaisKbeFoNN2jSe/Voa8Xzu1W4qA=
Received: from PH7PR17CA0061.namprd17.prod.outlook.com (2603:10b6:510:325::11)
 by IA0PR12MB8376.namprd12.prod.outlook.com (2603:10b6:208:40b::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:15:00 +0000
Received: from SJ1PEPF000037B6.namprd05.prod.outlook.com
 (2603:10b6:510:325:cafe::99) by PH7PR17CA0061.outlook.office365.com
 (2603:10b6:510:325::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B6.mail.protection.outlook.com (10.167.244.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:59 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:56 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>
Subject: [PATCH 42/46] drm/amd/ras: deny all RAS cmds on an RMA device
Date: Thu, 31 Dec 2026 15:11:18 +0800
Message-ID: <20261231071122.3105806-42-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B6:EE_|IA0PR12MB8376:EE_
X-MS-Office365-Filtering-Correlation-Id: e59a6376-c5fc-4cb5-a750-08df670dc7be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261028144727099003|261102123227099003|261022113327099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|10067099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: gLl47V1dScGdD1o6fUcB7cbr8vLo7cjJzAOeDtYfyyQ3TDptxSjZWcV8rt00vAFYLPAK7w+zwR/VvUabc4Bx6JKAA2pwsfOZkm10HSxJUgL7b4idh2K/KzSn1GaD5YsrzHIPPCgIjskGuHpAF7I7vXRj9wa2FTRwYI/0l9akgVFYXqKoUFtb/fhef+6lt3cPAO05d8IZSRv1DdZAudkPkaBN9za40J0cjMMsWjI7KNlwusCHdl2Rh3dUvsyTzvKN+ItFJ79YCeRjqIrkaEQHlRGb9YP5S3wkEK+wQCqATkxTritqENRSg1CZ+DBY0QVJQHBV2EgdM9iypU7AzVWis8mrA0MHk5ss+8Ic3ycFe7nFVcNkxqYO3nXiWsUVn0hYeQ8pRF8SvyJtTaiR+XXtNtgeluAyoY0X5PxxHRU5Zb4n1mHZ/9kuVc1OUV/EhNzKFY6pwftsyJVTJxBcqJz3omHo85Z/ffQM0gRCZij4mTlOjxzpBm6CgJUrbXGQ+5NQJiz5wXb0IG4JrcJfF0sIRXWFkb8Ht2Fm5pghCPfuOtqW9eWhtbOt5jZIS9szJzFpcaTTPHqeJR5fvsDOfOmPOrKRpFT9Lxy4jc6L9sWwq8YKd9GF73GEiyNrH02oOA4Mr6eTGugWx2hUa9wLheLJdSP/+3JWQ7kK/uoJ9/XmAvef+A5gUk5rKdue75ojL4Qn1UD6gzy9XhL2i2sAte+6tQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Bk7qcRcFOUJPS3cVGDOuACvymsSnBSMxyGXlG6i2SaW9lv7lg0yaa/EZ70Oo+ou7rxQY8bfuM2ChFXI8Qj1BDvbNVeGRikXxKVqLwoXK/jnchNcT0fUew5XoFd+DyjBJOYIQLF0gjYVYLfww/N4Cn7eYjgNSogaTQgXBytCuWwcUPtRfEnUUZ/pFNgrPwlaabrPjBCo59xXzxO79UOsOVqE6XNHQBwYKHn60kjUbCoDtfJC3IVuFrR3BnoDUBFUXofhiTqO9DtmjKKthEmX4xsrbfJ98r/yvCeOugrDFm0XmxjkOMMHCaV+yjuEHXzZ0yZ5IZUA2SVyfs8l/RuoYi1Y3s5mVF9/+Iedt8TYE34Il9ICq21B1f7FFTjCnW9mZIueIhMgwM/k+DnKuJQzVGoTlr5jB4rI7NFPE1DUY1cTiTSQjlF6vO9Nsv2ZZ04Zr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:59.2046 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e59a6376-c5fc-4cb5-a750-08df670dc7be
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8376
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

After a runtime RMA the RAS cmd interfaces still served CPER queries,
bad page dumps, EEPROM operations and error injection.

No RAS service should be available once the device is RMA, deny every
RAS cmd with ACCESS_DENIED at the submit entry, covering both the PF
and the SR-IOV forwarding paths.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>

Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c
index d8f700e48935..107905317b25 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_cmd.c
@@ -363,6 +363,14 @@ int amdgpu_ras_submit_cmd(struct ras_core_context *ras_core, struct ras_cmd_ctx
 	cmd->cmd_res = RAS_CMD__ERROR_INVALID_CMD;
 	cmd->output_size = 0;
 
+	/* No RAS service is available once the device is RMA */
+	if (amdgpu_ras_is_rma(adev) &&
+	    amdgpu_ip_version(adev, MP1_HWIP, 0) == IP_VERSION(15, 0, 8)) {
+		RAS_DEV_WARN_RATELIMITED(adev,
+			"RAS WARN: device is RMA, RAS cmd is not allowed\n");
+		return RAS_CMD__ERROR_ACCESS_DENIED;
+	}
+
 	if (amdgpu_sriov_vf(adev))
 		return amdgpu_virt_ras_handle_cmd(cmd_core, cmd);
 
-- 
2.43.0

