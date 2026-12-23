Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D894606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 07:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MI2Ad7GS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 977A710E0C4;
	Wed, 23 Dec 2026 07:23:48 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010061.outbound.protection.outlook.com [52.101.61.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B358510E0C4
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 07:23:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F68zuSZgBz/3jfWHa+5VxvkWANft+UAmQCGvyDjuiYVlDg+dToqRawPlgw16OHwhIiEi4NH9pRpQDd7TnjmORfWvP272Zk2wslHInT3LfO3iD3GH8zlHnC+HW/IhzfnQzOIFTIF2Djafa+E6lStWHrpvo/XKEKVWqpxwPHoI/7Y04vL72VmDNGLgiNkEWwqm3gcPluEC0cb+eOmvImXwXifElYkHwz0QaCp7SCx6zFg70HZL1iqsZUXxRzU8l+uQMCI//lSmIYWRWmQ53hRVlFIVvetnQ0VakE9GlQ4kYSngQwXwdH+uTZvTNqvfam6rGj1aVzW8nPDvyyjvNXk0vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D6bZrN88DlCUIsT0Gs4zn8Gd9j9zmmBQc7ZEMq0GCbs=;
 b=I1+mCxTZ2K69wfuj6XyJiEjFPWKi7ysM0mflbOzi86bSXPuIMhaNDOE6Vm6DYxc4xJt9LJ+Oph+PR3aM7RbfUUhdAcJdLTRm0rWt7KrJzDk8MMIiRWtDSGnEy3WQpToo4VX6dWdUU+VgXe9sgfQmCWUdweqaQFKs28ZNwD+9hiG+RVRf1IuYJtBBJm5kp6NCjRcx6escPF6RmsKe/4eUflAnfZIJIFJl2/BgptNQt48oeUBIY7kITs4QYgEgighMn/+UDt6k/ZQ3VQ7whm64NJmN6IV9s5HAFH5QYGmxITdudwxM6kbfSeU9DJptvvie5JsKZiuNqnjK32fOgaEbDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D6bZrN88DlCUIsT0Gs4zn8Gd9j9zmmBQc7ZEMq0GCbs=;
 b=MI2Ad7GSpFXfO8nzUaA9kqPWNL0jT2pIbAfRexpzQmRvI4sNzbMcqYKx5sAC24vdo9TPkvjcL1jA/TnEtCm3JtSO243G+YGdEgdW+IIGvA1JN/wfXwusjeULOkp0kQWJ26SK7FdCoJEGxsoyRrxf4C+xlQDu0WaTS+vWmcI0oWo=
Received: from BLAPR03CA0090.namprd03.prod.outlook.com (2603:10b6:208:329::35)
 by IA0PR12MB8713.namprd12.prod.outlook.com (2603:10b6:208:48e::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 07:23:23 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:208:329:cafe::92) by BLAPR03CA0090.outlook.office365.com
 (2603:10b6:208:329::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 23 Dec 2026 07:23:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 07:23:23 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 01:23:23 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 23:23:22 -0800
Received: from br10-5-1-emily.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 01:23:21 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Victor Skvortsov <victor.skvortsov@amd.com>, Emily Deng
 <Emily.Deng@amd.com>
Subject: Re: [PATCH 1/5] drm/amd/pm: Add smu_v15_0_8 VF exclusive message
 definitions
Date: Wed, 23 Dec 2026 15:23:20 +0800
Message-ID: <20261223072320.561683-1-Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221143945.8453-1-victor.skvortsov@amd.com>
References: <20261221143945.8453-1-victor.skvortsov@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|IA0PR12MB8713:EE_
X-MS-Office365-Filtering-Correlation-Id: aba2c3d2-fd75-417b-3182-08df60c5a0dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|22082099003|18002099003|10067099003|261009223027099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022113327099003|261026121527099003|261021123027099003|261022075727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: qnEHeGowTuDQiqCF3lFRQFiKHeolCXZ5RL4e+B+WQkbVujmR8Mpozt16F+Dt8jVs9qI2/xhgMQl5LczGZ0M8TpqHRcKAL53rWdQSbH729xJD34F218nPO/F+e7lrDqZddrOSVxxT4gxnQrtSLyEv5VKTnrxCkYjSquBkR7ee/fh2co2Xz0evH6B69HjYUU0VyxlhNaMT/CW7G11H70eJvWdgJKyb62j+ztnAK92mNWNVuzZwVX2cz6etqCw9HvxooiL49SUTW7nRZ7eDafaZhSItbeHjshT+FRddJ9/D2CY4i+sgaxjneRTy4o3amyj1nkfF5kfIA0UJYUFtYPmjqvldp94H38nnQ41kflhgi24p71ebxTXL40dhJhOe/YlwcpY36Ip7iyhOKUZA+vwtRvNrmxz+YTOeSY6LfH66feT1fjBFw+ca27EOKQrpADzvPAtvLwcJoFx8rH4cPlTAaO7C7ljZfa1g14F7ZWpx8K9GhXERlR1yNxrfqt9rRTHmfScNoBrqnbNpUujT9vju4eCdEsfyATDAssofcbG/QzLEUw/8A1D6A+9BJ+wROPua0iATxU4VCenFsOD6lI1IRt1gMQMMVjuBAj8Ya21NspNlEo2v4uE+Cd6AYQobXsATnrJxsc/HePSPIZDNZDEMBarGbDALx2FRNwxOX00CnkZZU/blQYpPsYDLIV8b2sdYzoP5i66oZEKPO1eksBcUZw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022113327099003)(261026121527099003)(261021123027099003)(261022075727099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WWSQGfU6ug28ARKzK57IOb/dXJyfNhtiMhHFMuUVIconz4aV88a+zq9Ozlv4iBpZxF239tigyMyf7vpE8OiZKIz/rbiFqSKPpW7Auk7HoAylhejCRchFh+TeC0e5hwJSKmlBASKoIeaoLqhaqCRTtG9VWi0G5RD8bD41S2l/zbz5vJWEsLExltCoGQSrEmXiAX/gVFtAe6dmymEvU5a04vMBbiY+ARs9C3MolAmxBhnSyoaUbxHyvLRyO3qlLAhJOwqZoxvzB7Qka0ZxVuY1lEcttmfA96WOJwFv5bLVqrqwwO7dAMmeGKx7qtoeqdUIW50IpK9Rijh+ND5gjXKF6LKV4viEnThD9X9PTWz7d5tNOFVIkDsMvLnFZDGHsSLIwluoT0II7TrreJ5zsRCdIXGvIbhoJo/NchwGi7Ng0xFgx/VbY0/gAbUZQsPWO6qT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:23:23.3133 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aba2c3d2-fd75-417b-3182-08df60c5a0dd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8713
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

On 12/21/26 22:39, Victor Skvortsov wrote:
> VFs are limited to 1 arg mailbox register, and cannot use the
> regular SMU_MSG_SetDriverDramAddr & PPSMC_MSG_GetEnabledSmuFeatures
> messages. Add alternative message definitions for VF mode only.
> 
> Signed-off-by: Victor Skvortsov <victor.skvortsov@amd.com>

This series is:
Reviewed-by: Emily Deng <Emily.Deng@amd.com>

Best Wishes,
Emily Deng.

> ---
>  .../gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h   | 3 +++
>  drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h               | 1 +
>  drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c       | 7 +++++--
>  3 files changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h
> index 888261c26409..3c62f4d656d7 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h
> @@ -83,6 +83,9 @@
>  #define PPSMC_MSG_SetSoftMaxGl2clk	                0x32
>  #define PPSMC_MSG_SetSoftMinFclk	                0x33
>  #define PPSMC_MSG_SetSoftMaxFclk	                0x34
> +#define PPSMC_MSG_SetDriverDramAddrHigh             0x3D
> +#define PPSMC_MSG_SetDriverDramAddrLow              0x3E
> +#define PPSMC_MSG_GetEnabledSmuFeaturesSelect       0x3F
>  /* NPM limit setter; NPM reads are served from the SystemMetricsTable. */
>  #define PPSMC_MSG_SetNpmLimit                       0x40
>  #define PPSMC_MSG_PrepareNodeForUnload              0x41
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
> index 31b4ef025351..0ed9b4039186 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
> +++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
> @@ -38,6 +38,7 @@
>         __SMU_DUMMY_MAP(GetEnabledSmuFeatures),	      \
>         __SMU_DUMMY_MAP(GetEnabledSmuFeaturesLow),     \
>         __SMU_DUMMY_MAP(GetEnabledSmuFeaturesHigh),    \
> +       __SMU_DUMMY_MAP(GetEnabledSmuFeaturesSelect),  \
>         __SMU_DUMMY_MAP(SetWorkloadMask),              \
>         __SMU_DUMMY_MAP(SetPptLimit),                  \
>         __SMU_DUMMY_MAP(SetDriverDramAddrHigh),        \
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
> index 089227c00b95..af86c882a0c7 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
> @@ -101,8 +101,11 @@ static const struct cmn2asic_msg_mapping smu_v15_0_8_message_map[SMU_MSG_MAX_COU
>  	MSG_MAP(EnableAllSmuFeatures,		     PPSMC_MSG_EnableAllSmuFeatures,		0),
>  	MSG_MAP(GetMetricsVersion,		     PPSMC_MSG_GetMetricsVersion,		1),
>  	MSG_MAP(GetMetricsTable,		     PPSMC_MSG_GetMetricsTable,			1),
> -	MSG_MAP(GetEnabledSmuFeatures,	     	     PPSMC_MSG_GetEnabledSmuFeatures,		1),
> -	MSG_MAP(SetDriverDramAddr,		     PPSMC_MSG_SetDriverDramAddr,		1),
> +	MSG_MAP(GetEnabledSmuFeatures,	     	     PPSMC_MSG_GetEnabledSmuFeatures,		0),
> +	MSG_MAP(GetEnabledSmuFeaturesSelect,	     PPSMC_MSG_GetEnabledSmuFeaturesSelect,	1),
> +	MSG_MAP(SetDriverDramAddr,		     PPSMC_MSG_SetDriverDramAddr,		0),
> +	MSG_MAP(SetDriverDramAddrHigh,		     PPSMC_MSG_SetDriverDramAddrHigh,		1),
> +	MSG_MAP(SetDriverDramAddrLow,		     PPSMC_MSG_SetDriverDramAddrLow,		1),
>  	MSG_MAP(SetToolsDramAddr,		     PPSMC_MSG_SetToolsDramAddr,		0),
>  	MSG_MAP(SetSoftMaxByFreq,		     PPSMC_MSG_SetSoftMaxByFreq,		1),
>  	MSG_MAP(SetPptLimit,			     PPSMC_MSG_SetPptLimit,			0),
> -- 
> 2.34.1
> 
