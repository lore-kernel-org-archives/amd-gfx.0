Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04937606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 07:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3kPq9IHA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A44ED10E195;
	Wed, 23 Dec 2026 07:23:48 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010041.outbound.protection.outlook.com [52.101.85.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7739410E0C4
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 07:23:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SQSLzOnzgveFLA1MNVe7LK146tj/IlIbwFWfCnv+a1Zw70/nBg2yUNECsdDRTPV9yKFzn560pebfFGEC+tjf1GogBknsFrJCgcvskmXQf5/VxlrHLiA5pj7Zh6x5foH3qkG8JzC1gtqupg22itJTLERbjyYgCGrROAUwgIvTKWD3ESAIBhZMg79GmjV/uouaOEHQrQN5/9yN2g5GXQuPtShYVhthqR2o1ZOi9Qd+cxts0GjLZc1dUD2XFhRiBK3pempDaeEKVVkOGWRpaBOfRm303HiOAwQHP9Y374YA8WFUCO2N0rsz/M/UJbUfjjjybN6VoZPXDKBKDWAyhRP0eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I7175U18QktdtuVbJ3f2BCTwSFVOzmJNNnWRf3XBCTM=;
 b=GYz5hly8+rh5Dakm2xcI6qVCp/iFm+FdKQTNpp7uewYigmW1LsFpjxbGq1YNYJ4zU1tQ9ZYJgcjU6G3iljMdnFEael4DfmsDc5DMrt4aUGc5/6ndXk4wc1rT50UpLJBauTMvfUxRT9VzoVnsfkQqPiEBzbBVae7LVqOfv30PMkX4YzybB9ssljfQ51p2GkhA9AE23nluf2pQmiaQAA5W3OmQis+b1HjfrOcYBtXxduYn3MuhDvKvL+C6+GLQaGTD+V21pL563xcN8MGRqBkFV5Ei0GQa06k9TK3EHRPxZdJHXrydeRXzqyzQifwmtqCTQ6s7iRsZFCDxxLiJVJJ4pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I7175U18QktdtuVbJ3f2BCTwSFVOzmJNNnWRf3XBCTM=;
 b=3kPq9IHAHyMG9afEeQQLfppqNIgreX3R2IOB3N0VGH+OmQQefGHjQiIO/vMOxW2pb+EvhpZKAUcRedhOW/zKV2Ht1JMY0q0dTRrDr8CQZVZjs5rBOQ3zbWHvwpz1alq9PUFUBqIIEHVPsSWxJ9AAhVU+Je+dw0YuVaP8msHkvyc=
Received: from MN2PR16CA0052.namprd16.prod.outlook.com (2603:10b6:208:234::21)
 by BL3PR12MB6377.namprd12.prod.outlook.com (2603:10b6:208:3b0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 07:23:12 +0000
Received: from IA0PEPF00000040.namprd04.prod.outlook.com
 (2603:10b6:208:234:cafe::40) by MN2PR16CA0052.outlook.office365.com
 (2603:10b6:208:234::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 07:23:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000040.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 07:23:12 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 01:23:12 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 01:23:11 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Emily Deng <Emily.Deng@amd.com>
Subject: Re: [PATCH 1/4] drm/amdgpu: skip DF NCS config write on VF
Date: Wed, 23 Dec 2026 15:23:05 +0800
Message-ID: <20261223072305.561623-1-Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218182518.1351640-1-alexander.deucher@amd.com>
References: <20261218182518.1351640-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000040:EE_|BL3PR12MB6377:EE_
X-MS-Office365-Filtering-Correlation-Id: 327db2b5-6339-4a66-9fea-08df60c59a7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|11063799006|56012099006|6133799003|18002099003|22082099003|261009221227099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Baq08gDDyHdMcrAl6OBLbdLDACCPhrWg7E+aPPns89WsWmq6hCfoTKOoLz0RYeZj1a/GFizPj4zRvG58Dm8/TWVAc1m5F3/YDDEKaTXRGjLjp3D7LZOZVQlcQpsiwEzSDI1slwYfEdmwS8dHuLVx2vIionosGJeXBCaCQJVvJL7dEfpRvwZelHrKmdyG0YuqgXyPXUswujwaB61zTBcrjuCCtX5rQY74f1RoHHLtYkyikKPWt/bxADrSc5yzz6ncxIxFMQylHkBmy+Ga5GTJUIyp+XN7+nNswMSHLs8oq6zYFPfhpzoWH0cyQ0CHljJzuCZDoWJJ3aDIofVkAfOJFnFonsfLAK3dCgQZlbW7yuf/RULFBdonaUYSzAD+DS8Wf8N5S350LQQM+VZBP1tmvwAf/zllgvpnLWEK1SoZC//kjc+7fOSFRO+v5lHPHHUqVsqP2CjV/n+snOmJgdHf7pAkF2J+/qNckbTUfj1XwbXYjtN+UHuzJCv9okRL35pMd3wHgoQL4tKFms+OLU4axiqyq5kTOkrEJA5VvaaWTlYKQMjZa8G/6IXtgK19Mlyt+ZZdfwpTjTSZJ/ig3RJ8V5laCrBYQhIeHeHJZI5hEfLobaux8pVfvIgotGEgKKmNj5HvlQggEojpipI+OI+cX2a99yqB+7Sj1/rFv4BH2xIQFSvZ5GDSdbJvZOK39QWJRmSesqZ/78XMAHXjivVkqg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261009221227099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EHiTxgb2E0wpqGzx52Q2M0KYTW647HS3jmACwcYbBCoXOGxnFWvfPEIWcxwkh/cIk9JH8DW/oiENB+Ui0EwBy4xc2PRvOz6Jj8NTs+9I2Pku+sWfwfF2hFXlmKbk8MRdwgFC4zd28LYfJnC6SUb/i+1kcqUIGnNvEn/QyOqvo8Vm8dvJdx0tytBeOydtUC5HMJhuKJdGv/fPIuRNg+qyj12tCkdpsQYnSwWnaKjKATggG7Rc/aX8OH+jJlHOFb0kAa4nsHtuwXVx6cuajmcfXlGDRHO0YD/KCnaT+PQKYnPxdW9+ax3tb8+S90RQGTN5FHzM71eXWGQozUdSrjwph4wCbwr3gkIPW7RHXA8Eap7fJkslWK8ym+tukE9Xf1fcgtxiCeTgqDdZPoGJmEu8ufkv5rUdqagi7j/rAbYRZSel7ogVdCoh7JE2dBXLD3xx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:23:12.6080 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 327db2b5-6339-4a66-9fea-08df60c59a7b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000040.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6377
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 02:25, Alex Deucher wrote:
> From: Tong Liu01 <Tong.Liu01@amd.com>
> 
> The VF cannot write NCSConfigurationRegister1, which is blocked by the
> policy. Under SR-IOV the PF programs it instead, so skip it here.
> 
> Signed-off-by: Tong Liu01 <Tong.Liu01@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

This series is:
Reviewed-by: Emily Deng <Emily.Deng@amd.com>

Best Wishes,
Emily Deng.

> ---
>  drivers/gpu/drm/amd/amdgpu/df_v4_15.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/df_v4_15.c b/drivers/gpu/drm/amd/amdgpu/df_v4_15.c
> index 2a573e33908b8..4ccea52de9d16 100644
> --- a/drivers/gpu/drm/amd/amdgpu/df_v4_15.c
> +++ b/drivers/gpu/drm/amd/amdgpu/df_v4_15.c
> @@ -28,7 +28,7 @@
>  
>  static void df_v4_15_hw_init(struct amdgpu_device *adev)
>  {
> -	if (adev->have_atomics_support) {
> +	if (adev->have_atomics_support && !amdgpu_sriov_vf(adev)) {
>  		uint32_t tmp;
>  		uint32_t dis_lcl_proc = (1 <<  1 |
>  					1 <<  2 |
> -- 
> 2.56.1
> 
