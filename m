Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D6C606A68A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lBEewDxX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57E1910EB04;
	Tue, 22 Dec 2026 09:59:10 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013051.outbound.protection.outlook.com
 [40.93.196.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D37D010EB04
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:59:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RKPt0NJASHbhWrs6EvHZx0O5LCl6kMPALMZEQoS9j4jppsSMa3D55ZgEf+2wU2inEEt9QkDyYSTRf4xXBRNvz5ZIuIbPw0ATOBE42KPTPG34keAufS7k9DRadCk+hoTSzTGXp5/cxn6GdgjIfSPbxrLQMu+9QrjM1YF8YGk5/fk+ov9X2+/LO1Dmhk99NK2dOByyUyvcj+8Ibih9jDSH5QJLGqz+kQKqroCLz7X0nCJCSUnq3ylyeR9D4gfYXoNTLJWyS4nSnIU0gC7xiHBbHfzAz1PlJlFEf7c6U86KbiRgaiS/yQGc2fKMSM1bbnlb/XVpG/CAv6EMtRnEBoP2OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dvlo9uJZhrPc70h8R0rZlZNL8sWU6AXZRn8tSiIHSKY=;
 b=S+sMYUTuDO6lsOrbYXwQ82be3P68oIoV+EDz7mBNu548WUzClB2dKRVZXTN/IFVdVS3VmhTF1gkV8d3VmvQbmsf2vESeAZBsT7sUu+e5YY+d4k59tfOSOHRgKHqJ6R73YMzeESGfZiztndRO+Kch77wTDUGX8sc/O6Ot+BbRON9T9iJARSjv8ekm6wt8fd6q5rCo9r69g/dz9LI77jZPk1Ryo8pvfTYyt5uKI6K+RSKbeUNYykXefGzJr6lO227gmz6nSxpLaNq76QLvFkPpl+BKkINrxUtSQfc2McHmVG7nr+6KJFvGLK9pmXvsdbpg5vL5ZPPkzUqNUlC0rEWyYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dvlo9uJZhrPc70h8R0rZlZNL8sWU6AXZRn8tSiIHSKY=;
 b=lBEewDxX5BQFMgYcRwPbTsC9ekiqLJFOVT1k68yrvVW3H7UKD7TBa3DQXebHtzzk1Gj9yPyzzn6dU+yG/LgsEwfObxOBqH+4LB3nQCdxPiQwb7IGNARL/vav1ttsKC3Nz+9kFiMTC8v9WSOiKJMpvJ0j8k7TQW2cr61637iTzU0=
Received: from SJ2P220CA0006.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:5da::19)
 by PH8PR12MB7181.namprd12.prod.outlook.com (2603:10b6:510:22a::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:58:56 +0000
Received: from MW1PEPF0001888D.namprd03.prod.outlook.com
 (2603:10b6:a03:5da:cafe::a2) by SJ2P220CA0006.outlook.office365.com
 (2603:10b6:a03:5da::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 09:58:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW1PEPF0001888D.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 09:58:55 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:58:53 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 01:58:53 -0800
Received: from [10.66.17.48] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:58:52 -0600
Message-ID: <a7ad7a4c-6c06-4636-8522-3a7262dffd3e@amd.com>
Date: Tue, 22 Dec 2026 17:59:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 14/34] drm/amd/sriov: add IOVM PSP command helpers
To: Emily Deng <Emily.Deng@amd.com>, <amd-gfx@lists.freedesktop.org>,
 <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
 <b1e9a8bf8a49fdb5a572399c00171d0e0e99b13b.1796380206.git.Emily.Deng@amd.com>
Content-Language: en-US
From: "Chang, HaiJun" <haijun.chang@amd.com>
In-Reply-To: <b1e9a8bf8a49fdb5a572399c00171d0e0e99b13b.1796380206.git.Emily.Deng@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888D:EE_|PH8PR12MB7181:EE_
X-MS-Office365-Filtering-Correlation-Id: 23998024-1a22-4101-e138-08df60123102
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|4143699003|11063799006|56012099006|3023799007|22082099003|18002099003|261026121527099003|261021121427099003|261028144727099003|261009223027099003|261022113327099003|261102123227099003|261022075727099003|261022105027099003|261022115727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: YYgXSweGuPPWe+SEleRAnq7ULAwhRC/+c2Bl2u+2JD0Z+VSbWM4OPI9BHG2AAIK28LJrWHcG1/oriqY9SiPuGwtINkE34HXYCbmz87m6JV84TbKhiIDBVfU/5+1VykVTjYBBdvsoz0G/EpYUiwnyZDHy4yDs4imo/S7FUSoliR8QxaV7HtkNd8mKtsJDfO0FlMGgPDjyCoFQfZ50+wEfqfXyyQVcuCU3Hsbr7A+Z2xPMXjC/4xkfo/3igUMv2EgsHt+MzoCQmIgfx5d7WtfNuRZ6lIo9o0K06+2JiptKPdCdIP9PQ241FEEpbaLf0ddC4xviP3ezmGwC0x6z7VjDJ1ZmcWT+mzlVxaAwhMg5U42ccJvdjAEZG57EL0/TY5X8+AdSy3Ph7oujVfUfmzCakBA0iymNbXFIbnYT7faHaxnt+h8qXtBs7p+KZ/n7wNgLNXpmuz9gp8n3SLSGyo53w5ywft9UgjG9Hwepup5dV7zPUFApfSMKYop0OL0PhHA6Jk9/UMx2mBc4hoKzYdEwl5RHjIU9cf7oQFEy5dQSPcV7ITxE050ysz8cws8GZVByo8FhOItiTuU4KUL2ZikaSjpFh3fV+/1I+LTh5Gcrqc+ECRlTet9tTCqbLZnJ/BRhYSq9JLT3BLKGNIKuD0fCvIidY78846gOElIPwfgbe3+hsa8iKlbc0zBUZtJ103F+Du48X7+B6PH75nfdPG+FgQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(4143699003)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261028144727099003)(261009223027099003)(261022113327099003)(261102123227099003)(261022075727099003)(261022105027099003)(261022115727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4+t5YEHfmR4PwObx8/kGhE/Z2ZZRYVhdq7Kcg7vl0LbMEXoFEgOTCcRmV34TWLfCfltPQ/y18vEAjHiTjJhkZ1uwmf4WDmgm2Mux21JPEJKgOdlLaOzTpKBL8HCSP9M54iQVanQ1SwIrGxsCCvAAIMy+QRsnAP5wN30+MFvKYvUWFKlyCm6QUmW6afCke5Z7noObMcdmw4iUe8mXG/reiPUxQl2X66VaYf0hUb2Q5aSBaGFyn5cHihwKFrsVW9M3xygeI9jfvyaF7q7tR+tnY3rkBR2NQNmHvtoH+GAvEX/WzpTKurzqUlKH+2+CYGxwKjNx2a0UpifDMl96kRkd8OB94Ji1WwsRBvWOg1MwDSUDy2l3xldyUv4VX/JH/1kZGuxhQC3Xk51JLyVwNW/6xXnULBE6xcYQ/0IKtykpEFWXhO4WCW2eTIXeZQx8sW90
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:58:55.6484 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 23998024-1a22-4101-e138-08df60123102
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF0001888D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7181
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:54 PM, Emily Deng wrote:
> Add SR-IOV IOVM command helpers for GPUIOV, VF access, framebuffer
> assignment and FFBM map/query operations.
> 
> Signed-off-by: Emily Deng <Emily.Deng@amd.com>
> ---
>   drivers/gpu/drm/amd/sriov/Makefile     |   1 +
>   drivers/gpu/drm/amd/sriov/sriov_iovm.c | 715 +++++++++++++++++++++++++
>   drivers/gpu/drm/amd/sriov/sriov_iovm.h | 111 ++++
>   3 files changed, 827 insertions(+)
>   create mode 100644 drivers/gpu/drm/amd/sriov/sriov_iovm.c
>   create mode 100644 drivers/gpu/drm/amd/sriov/sriov_iovm.h
> 
> diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
> index 1812323d01b0..4fd54bced392 100644
> --- a/drivers/gpu/drm/amd/sriov/Makefile
> +++ b/drivers/gpu/drm/amd/sriov/Makefile
> @@ -26,3 +26,4 @@
>   AMD_SRIOV_FILES :=
>   
>   AMD_SRIOV_FILES += ../sriov/sriov.o
> +AMD_SRIOV_FILES += ../sriov/sriov_iovm.o
> diff --git a/drivers/gpu/drm/amd/sriov/sriov_iovm.c b/drivers/gpu/drm/amd/sriov/sriov_iovm.c
> new file mode 100644
> index 000000000000..ceb77b9b1ee4
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/sriov/sriov_iovm.c
> @@ -0,0 +1,715 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright 2026 Advanced Micro Devices, Inc.
> + *
> + * Permission is hereby granted, free of charge, to any person obtaining a
> + * copy of this software and associated documentation files (the "Software"),
> + * to deal in the Software without restriction, including without limitation
> + * the rights to use, copy, modify, merge, publish, distribute, sublicense,
> + * and/or sell copies of the Software, and to permit persons to whom the
> + * Software is furnished to do so, subject to the following conditions:
> + *
> + * The above copyright notice and this permission notice shall be included in
> + * all copies or substantial portions of the Software.
> + *
> + * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> + * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> + * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
> + * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
> + * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> + * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
> + * OTHER DEALINGS IN THE SOFTWARE.
> + *
> + */
> +
> +#include "amdgpu.h"
> +#include "amdgpu_psp.h"
> +#include "sriov_iovm.h"
> +
> +struct sriov_iovm_drv_gpuiov_command {
I suggest including the IOVM DRV common header directly for IOVM message 
definitions and input/output structures definitions.
> +	u32 version;
> +	union {
> +		struct {
> +			u32 xcd_bitmask;
> +			u32 vf_id;
> +			u32 next_vf_id;
> +			u32 gpuiov_cmd;
> +			u32 resp_buf_addr_hi;
> +			u32 resp_buf_addr_lo;
> +			u32 resp_buf_size;
> +			u32 mmsch_bitmask;
> +			u32 reserved[8];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_gpuiov_query_status_command {
> +	u32 version;
> +	union {
> +		struct {
> +			u32 xcd_bitmask;
> +			u32 resp_buf_addr_hi;
> +			u32 resp_buf_addr_lo;
> +			u32 resp_buf_size;
> +			u32 mmsch_bitmask;
> +			u32 reserved[11];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_gpuiov_resp {
> +	u32 version;
> +	u32 size;
> +	u32 result;
> +	union {
> +		struct {
> +			u32 num_xcd;
> +			u32 num_mmsch;
> +			u32 padding[5];
> +			u32 gpuiov_resp[1];
> +		} v1_0;
> +		u32 reserved[8];
> +	};
> +};
> +
> +struct sriov_iovm_drv_ffbm_config_command {
> +	u32 version;
> +	union {
> +		struct {
> +			u32 tlb_page_size;
> +			u32 reserved[15];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_gpuiov_set_vf_fb_command {
> +	u32 version;
> +	union {
> +		struct {
> +			u32 vf_id;
> +			u32 fb_offset;
> +			u32 fb_size;
> +			u32 reserved[13];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_ffbm_common_resp {
> +	u32 version;
> +	u32 size;
> +	u32 result;
> +	u32 reserved[5];
> +};
> +
> +struct sriov_iovm_drv_ffbm_init_command {
> +	u32 version;
> +	union {
> +		struct {
> +			u32 total_fb_size_hi;
> +			u32 total_fb_size_lo;
> +			u32 reserved_pool_size_hi;
> +			u32 reserved_pool_size_lo;
> +			u32 padding[12];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_ffbm_init_resp {
> +	u32 version;
> +	u32 size;
> +	u32 result;
> +	union {
> +		struct {
> +			u32 available_fb_size_hi;
> +			u32 available_fb_size_lo;
> +			u32 padding[3];
> +		} v1_0;
> +		u32 reserved[5];
> +	};
> +};
> +
> +struct sriov_iovm_drv_gpuiov_set_vf_fb_resp {
> +	u32 version;
> +	u32 size;
> +	u32 result;
> +	union {
> +		struct {
> +			u32 status;
> +			u32 reserved[4];
> +		} v1_0;
> +		u32 reserved[5];
> +	};
> +};
> +
> +struct sriov_iovm_drv_vf_access_command {
> +	u32 version;
> +	union {
> +		struct {
> +			u32 vf_id;
> +			u32 access_mode;
> +			u32 reserved[14];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_vf_access_resp {
> +	u32 version;
> +	u32 size;
> +	u32 result;
> +	union {
> +		struct {
> +			u32 status;
> +			u32 reserved[4];
> +		} v1_0;
> +		u32 reserved[5];
> +	};
> +};
> +
> +struct sriov_iovm_drv_ffbm_map_vf_command {
> +	u32 version;
> +	union {
> +		struct {
> +			u32 vf_id;
> +			u32 size_hi;
> +			u32 size_lo;
> +			u32 permission;
> +			u32 fragment;
> +			u32 padding[11];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_ffbm_map_vf_resp {
> +	u32 version;
> +	u32 size;
> +	u32 result;
> +	union {
> +		struct {
> +			u32 gpa_base_hi;
> +			u32 gpa_base_lo;
> +			u32 spa_base_hi;
> +			u32 spa_base_lo;
> +			u32 padding[1];
> +		} v1_0;
> +		u32 reserved[5];
> +	};
> +};
> +
> +struct sriov_iovm_drv_ffbm_unmap_vf_command {
> +	u32 version;
> +	union {
> +		struct {
> +			u32 vf_id;
> +			u32 gpa_hi;
> +			u32 gpa_lo;
> +			u32 size_hi;
> +			u32 size_lo;
> +			u32 padding[11];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_ffbm_unmap_vf_resp {
> +	u32 version;
> +	u32 size;
> +	u32 result;
> +	union {
> +		struct {
> +			u32 unmapped_hi;
> +			u32 unmapped_lo;
> +			u32 padding[3];
> +		} v1_0;
> +		u32 reserved[5];
> +	};
> +};
> +
> +struct sriov_iovm_drv_ffbm_gpa_to_spa_command {
> +	u32 version;
> +	union {
> +		struct {
> +			u32 vf_id;
> +			u32 gpa_hi;
> +			u32 gpa_lo;
> +			u32 padding[13];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_ffbm_gpa_to_spa_resp {
> +	u32 version;
> +	u32 size;
> +	u32 result;
> +	union {
> +		struct {
> +			u32 spa_hi;
> +			u32 spa_lo;
> +			u32 permission;
> +			u32 fragment;
> +			u32 valid;
> +		} v1_0;
> +		u32 reserved[5];
> +	};
> +};
> +
> +struct sriov_iovm_drv_ffbm_query_vf_mappings_command {
> +	u32 version;
> +	union {
> +		struct {
> +			u32 vf_id;
> +			u32 buf_addr_hi;
> +			u32 buf_addr_lo;
> +			u32 buf_size;
> +			u32 padding[12];
> +		} v1_0;
> +		u32 padding[16];
> +	};
> +	u32 reserved[15];
> +};
> +
> +struct sriov_iovm_drv_ffbm_query_vf_mappings_resp {
> +	u32 version;
> +	u32 size;
> +	u32 result;
> +	union {
> +		struct {
> +			u32 num_entries;
> +			u32 padding[4];
> +		} v1_0;
> +		u32 reserved[5];
> +	};
> +};
> +
> +struct sriov_iovm_drv_ffbm_pteb_serial {
> +	u32 gpa_hi;
> +	u32 gpa_lo;
> +	u32 spa_hi;
> +	u32 spa_lo;
> +	u32 size_hi;
> +	u32 size_lo;
> +	u32 permission;
> +	u32 fragment;
> +	u8 type;
> +	u8 applied;
> +	u8 reserved[3];
> +};
> +
> +#define SRIOV_IOVM_DRV_FFBM_SERIAL_BUF_SIZE \
> +	(SRIOV_FFBM_MAP_ENTRY_MAX_COUNT * \
> +	 sizeof(struct sriov_iovm_drv_ffbm_pteb_serial))
> +
> +int sriov_iovm_drv_submit(struct amdgpu_device *adev, u32 command_id,
> +			  const void *cmd_buf, size_t cmd_size,
> +			  struct psp_gfx_resp *resp)
> +{
> +	int r;
> +
> +	if (!adev)
> +		return -EINVAL;
> +	if (!adev->psp.iovm_enabled) {
> +		dev_dbg(adev->dev,
> +			"SR-IOV IOVM: command=0x%x skipped because iovm_drv is disabled\n",
> +			command_id);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	r = psp_iovm_drv_submit_cmd(&adev->psp, SRIOV_IOVM_DRV_INTF_VERSION,
> +				    command_id, cmd_buf, cmd_size, resp);
> +	if (r || !resp)
> +		return r;
> +
> +	if (resp->status == TEE_ERROR_NOT_SUPPORTED ||
> +	    resp->status == PSP_ERR_UNKNOWN_COMMAND) {
> +		adev->psp.iovm_enabled = false;
> +		return -EOPNOTSUPP;
> +	}
> +	if (resp->status) {
> +		dev_err(adev->dev,
> +			"SR-IOV IOVM: command=0x%x failed with PSP status=0x%x\n",
> +			command_id, resp->status);
> +		return -EIO;
> +	}
> +
> +	return 0;
> +}
> +
> +int sriov_iovm_drv_gpuiov_cmd(struct amdgpu_device *adev, u32 xcd_bitmask,
> +			      u32 mmsch_bitmask, u32 vf_id, u32 next_vf_id,
> +			      u32 gpuiov_cmd, u64 resp_mc_addr,
> +			      void *resp_cpu_addr, u32 resp_size,
> +			      u32 timeout_us)
> +{
> +	struct sriov_iovm_drv_gpuiov_command cmd = { 0 };
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	int r;
> +
> +	if (!adev || !resp_mc_addr || !resp_cpu_addr || !resp_size)
> +		return -EINVAL;
> +	if (!adev->psp.iovm_enabled)
> +		return -EOPNOTSUPP;
> +
> +	memset(resp_cpu_addr, 0, resp_size);
> +	cmd.version = SRIOV_IOVM_DRV_GPUIOV_CMD_VERSION;
> +	cmd.v1_0.vf_id = vf_id;
> +	cmd.v1_0.xcd_bitmask = xcd_bitmask;
> +	cmd.v1_0.next_vf_id = next_vf_id;
> +	cmd.v1_0.gpuiov_cmd = gpuiov_cmd;
> +	cmd.v1_0.resp_buf_addr_hi = upper_32_bits(resp_mc_addr);
> +	cmd.v1_0.resp_buf_addr_lo = lower_32_bits(resp_mc_addr);
> +	cmd.v1_0.resp_buf_size = resp_size;
> +	cmd.v1_0.mmsch_bitmask = mmsch_bitmask;
> +
> +	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_GPUIOV_CMD,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r) {
> +		dev_warn(adev->dev,
> +			 "SR-IOV IOVM GPUIOV: cmd submit failed vf=%u cmd=0x%x r=%d\n",
> +			 vf_id, gpuiov_cmd, r);
> +		return r;
> +	}
> +	if (psp_resp.status)
> +		return -EIO;
> +
> +	return 0;
> +}
> +
> +int sriov_iovm_drv_gpuiov_status(struct amdgpu_device *adev, u32 xcd_bitmask,
> +				 u32 mmsch_bitmask, u64 resp_mc_addr,
> +				 void *resp_cpu_addr, u32 resp_size)
> +{
> +	struct sriov_iovm_drv_gpuiov_query_status_command cmd = { 0 };
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	int r;
> +
> +	if (!adev || !resp_mc_addr || !resp_cpu_addr || !resp_size)
> +		return -EINVAL;
> +	if (!adev->psp.iovm_enabled)
> +		return -EOPNOTSUPP;
> +
> +	memset(resp_cpu_addr, 0, resp_size);
> +	cmd.version = SRIOV_IOVM_DRV_GPUIOV_CMD_VERSION;
> +	cmd.v1_0.xcd_bitmask = xcd_bitmask;
> +	cmd.v1_0.resp_buf_addr_hi = upper_32_bits(resp_mc_addr);
> +	cmd.v1_0.resp_buf_addr_lo = lower_32_bits(resp_mc_addr);
> +	cmd.v1_0.resp_buf_size = resp_size;
> +	cmd.v1_0.mmsch_bitmask = mmsch_bitmask;
> +
> +	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_GPUIOV_STATUS,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r) {
> +		dev_warn(adev->dev,
> +			 "SR-IOV IOVM GPUIOV: status submit failed r=%d\n", r);
> +		return r;
> +	}
> +	if (psp_resp.status)
> +		return -EIO;
> +
> +	return 0;
> +}
> +
> +int sriov_iovm_drv_ffbm_config(struct amdgpu_device *adev, u32 tlb_page_size)
> +{
> +	struct sriov_iovm_drv_ffbm_config_command cmd = { 0 };
> +	struct sriov_iovm_drv_ffbm_common_resp *resp;
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	int r;
> +
> +	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
> +	cmd.v1_0.tlb_page_size = tlb_page_size;
> +
> +	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_CONFIG,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r)
> +		return r;
> +
> +	resp = (struct sriov_iovm_drv_ffbm_common_resp *)&psp_resp.uresp;
> +
> +	return resp->result == SRIOV_IOVM_DRV_CMD_SUCCESS ? 0 : -EIO;
> +}
> +
> +int sriov_iovm_drv_ffbm_init(struct amdgpu_device *adev,
> +			     u64 total_fb_size, u64 reserved_pool_size,
> +			     u64 *available_out)
> +{
> +	struct sriov_iovm_drv_ffbm_init_command cmd = { 0 };
> +	struct sriov_iovm_drv_ffbm_init_resp *resp;
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	int r;
> +
> +	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
> +	cmd.v1_0.total_fb_size_hi = upper_32_bits(total_fb_size);
> +	cmd.v1_0.total_fb_size_lo = lower_32_bits(total_fb_size);
> +	cmd.v1_0.reserved_pool_size_hi = upper_32_bits(reserved_pool_size);
> +	cmd.v1_0.reserved_pool_size_lo = lower_32_bits(reserved_pool_size);
> +
> +	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_INIT,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r)
> +		return r;
> +
> +	resp = (struct sriov_iovm_drv_ffbm_init_resp *)&psp_resp.uresp;
> +	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS)
> +		return -EIO;
> +
> +	if (available_out)
> +		*available_out = ((u64)resp->v1_0.available_fb_size_hi << 32) |
> +				 resp->v1_0.available_fb_size_lo;
> +
> +	return 0;
> +}
> +
> +int sriov_iovm_drv_gpuiov_set_vf_fb(struct amdgpu_device *adev, u32 vf_id,
> +				    u32 fb_offset, u32 fb_size)
> +{
> +	struct sriov_iovm_drv_gpuiov_set_vf_fb_command cmd = { 0 };
> +	struct sriov_iovm_drv_gpuiov_set_vf_fb_resp *resp;
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	int r;
> +
> +	if (!adev || vf_id >= adev->num_vfs)
> +		return -EINVAL;
> +	if (!adev->psp.iovm_enabled)
> +		return -EOPNOTSUPP;
> +
> +	cmd.version = SRIOV_IOVM_DRV_GPUIOV_CMD_VERSION;
> +	cmd.v1_0.vf_id = vf_id;
> +	cmd.v1_0.fb_offset = fb_offset;
> +	cmd.v1_0.fb_size = fb_size;
> +
> +	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_GPUIOV_SET_VF_FB,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r) {
> +		dev_warn(adev->dev,
> +			 "SR-IOV IOVM GPUIOV: set_vf_fb submit failed vf=%u r=%d\n",
> +			 vf_id, r);
> +		return r;
> +	}
> +
> +	resp = (struct sriov_iovm_drv_gpuiov_set_vf_fb_resp *)&psp_resp.uresp;
> +	if (psp_resp.status || resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS ||
> +	    resp->v1_0.status != SRIOV_IOVM_DRV_CMD_SUCCESS)
> +		return -EIO;
> +
> +	return 0;
> +}
> +
> +int sriov_iovm_drv_vf_access(struct amdgpu_device *adev, u32 vf_id,
> +			     u32 access_mode)
> +{
> +	struct sriov_iovm_drv_vf_access_command cmd = { 0 };
> +	struct sriov_iovm_drv_vf_access_resp *resp;
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	int r;
> +
> +	if (!adev || vf_id >= adev->num_vfs || !access_mode)
> +		return -EINVAL;
> +	if (!adev->psp.iovm_enabled)
> +		return -EOPNOTSUPP;
> +
> +	cmd.version = SRIOV_IOVM_DRV_VF_ACCESS_CMD_VERSION;
> +	cmd.v1_0.vf_id = vf_id;
> +	cmd.v1_0.access_mode = access_mode;
> +
> +	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_VF_ACCESS,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r)
> +		return r;
> +
> +	resp = (struct sriov_iovm_drv_vf_access_resp *)&psp_resp.uresp;
> +	if (psp_resp.status || resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS ||
> +	    resp->v1_0.status != SRIOV_IOVM_DRV_CMD_SUCCESS)
> +		return -EIO;
> +
> +	return 0;
> +}
> +
> +int sriov_iovm_drv_ffbm_map_vf(struct amdgpu_device *adev, u32 vf_id,
> +			       u64 size, u32 permission, u32 fragment,
> +			       u64 *gpa_base_out, u64 *spa_base_out)
> +{
> +	struct sriov_iovm_drv_ffbm_map_vf_command cmd = { 0 };
> +	struct sriov_iovm_drv_ffbm_map_vf_resp *resp;
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	int r;
> +
> +	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
> +	cmd.v1_0.vf_id = vf_id;
> +	cmd.v1_0.size_hi = upper_32_bits(size);
> +	cmd.v1_0.size_lo = lower_32_bits(size);
> +	cmd.v1_0.permission = permission;
> +	cmd.v1_0.fragment = fragment;
> +
> +	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_MAP_VF,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r)
> +		return r;
> +
> +	resp = (struct sriov_iovm_drv_ffbm_map_vf_resp *)&psp_resp.uresp;
> +	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS)
> +		return -EIO;
> +
> +	if (gpa_base_out)
> +		*gpa_base_out = ((u64)resp->v1_0.gpa_base_hi << 32) |
> +				resp->v1_0.gpa_base_lo;
> +	if (spa_base_out)
> +		*spa_base_out = ((u64)resp->v1_0.spa_base_hi << 32) |
> +				resp->v1_0.spa_base_lo;
> +
> +	return 0;
> +}
> +
> +int sriov_iovm_drv_ffbm_unmap_vf(struct amdgpu_device *adev, u32 vf_id,
> +				 u64 gpa, u64 size, u64 *unmapped_out)
> +{
> +	struct sriov_iovm_drv_ffbm_unmap_vf_command cmd = { 0 };
> +	struct sriov_iovm_drv_ffbm_unmap_vf_resp *resp;
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	int r;
> +
> +	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
> +	cmd.v1_0.vf_id = vf_id;
> +	cmd.v1_0.gpa_hi = upper_32_bits(gpa);
> +	cmd.v1_0.gpa_lo = lower_32_bits(gpa);
> +	cmd.v1_0.size_hi = upper_32_bits(size);
> +	cmd.v1_0.size_lo = lower_32_bits(size);
> +
> +	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_UNMAP_VF,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r)
> +		return r;
> +
> +	resp = (struct sriov_iovm_drv_ffbm_unmap_vf_resp *)&psp_resp.uresp;
> +	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS)
> +		return -EIO;
> +
> +	if (unmapped_out)
> +		*unmapped_out = ((u64)resp->v1_0.unmapped_hi << 32) |
> +				resp->v1_0.unmapped_lo;
> +
> +	return 0;
> +}
> +
> +int sriov_iovm_drv_ffbm_gpa_to_spa(struct amdgpu_device *adev, u32 vf_id,
> +				   u64 gpa, u64 *spa_out,
> +				   u32 *permission_out, u32 *fragment_out,
> +				   u32 *valid_out)
> +{
> +	struct sriov_iovm_drv_ffbm_gpa_to_spa_command cmd = { 0 };
> +	struct sriov_iovm_drv_ffbm_gpa_to_spa_resp *resp;
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	int r;
> +
> +	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
> +	cmd.v1_0.vf_id = vf_id;
> +	cmd.v1_0.gpa_hi = upper_32_bits(gpa);
> +	cmd.v1_0.gpa_lo = lower_32_bits(gpa);
> +
> +	r = sriov_iovm_drv_submit(adev, SRIOV_IOVM_DRV_CMD_FFBM_GPA_TO_SPA,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r)
> +		return r;
> +
> +	resp = (struct sriov_iovm_drv_ffbm_gpa_to_spa_resp *)&psp_resp.uresp;
> +	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS)
> +		return -EIO;
> +
> +	if (spa_out)
> +		*spa_out = ((u64)resp->v1_0.spa_hi << 32) |
> +			   resp->v1_0.spa_lo;
> +	if (permission_out)
> +		*permission_out = resp->v1_0.permission;
> +	if (fragment_out)
> +		*fragment_out = resp->v1_0.fragment;
> +	if (valid_out)
> +		*valid_out = resp->v1_0.valid;
> +
> +	return 0;
> +}
> +
> +int sriov_iovm_drv_ffbm_query_vf_mappings(struct amdgpu_device *adev,
> +					  u32 vf_id,
> +					  struct sriov_vf_ffbm_map_list *list)
> +{
> +	struct sriov_iovm_drv_ffbm_query_vf_mappings_command cmd = { 0 };
> +	struct sriov_iovm_drv_ffbm_query_vf_mappings_resp *resp;
> +	struct sriov_iovm_drv_ffbm_pteb_serial *serial;
> +	struct amdgpu_bo *bo = NULL;
> +	struct psp_gfx_resp psp_resp = { 0 };
> +	void *cpu_addr = NULL;
> +	u64 gpu_addr = 0;
> +	u32 num_entries;
> +	int i;
> +	int r;
> +
> +	if (!list)
> +		return -EINVAL;
> +
> +	memset(list, 0, sizeof(*list));
> +
> +	r = amdgpu_bo_create_kernel(adev, SRIOV_IOVM_DRV_FFBM_SERIAL_BUF_SIZE,
> +				    PAGE_SIZE, AMDGPU_GEM_DOMAIN_VRAM |
> +				    AMDGPU_GEM_DOMAIN_GTT, &bo, &gpu_addr,
> +				    &cpu_addr);
> +	if (r)
> +		return r;
> +
> +	memset(cpu_addr, 0, SRIOV_IOVM_DRV_FFBM_SERIAL_BUF_SIZE);
> +	cmd.version = SRIOV_IOVM_DRV_FFBM_CMD_VERSION;
> +	cmd.v1_0.vf_id = vf_id;
> +	cmd.v1_0.buf_addr_hi = upper_32_bits(gpu_addr);
> +	cmd.v1_0.buf_addr_lo = lower_32_bits(gpu_addr);
> +	cmd.v1_0.buf_size = SRIOV_IOVM_DRV_FFBM_SERIAL_BUF_SIZE;
> +
> +	r = sriov_iovm_drv_submit(adev,
> +				  SRIOV_IOVM_DRV_CMD_FFBM_QUERY_VF_MAPPINGS,
> +				  &cmd, sizeof(cmd), &psp_resp);
> +	if (r)
> +		goto out_free;
> +
> +	resp = (struct sriov_iovm_drv_ffbm_query_vf_mappings_resp *)
> +		&psp_resp.uresp;
> +	if (resp->result != SRIOV_IOVM_DRV_CMD_SUCCESS) {
> +		r = -EIO;
> +		goto out_free;
> +	}
> +
> +	serial = cpu_addr;
> +	num_entries = min_t(u32, resp->v1_0.num_entries,
> +			    SRIOV_FFBM_MAP_ENTRY_MAX_COUNT);
> +	list->ffbm_enabled = true;
> +	list->count = num_entries;
> +
> +	for (i = 0; i < num_entries; i++) {
> +		list->entry[i].gpa = ((u64)serial[i].gpa_hi << 32) |
> +				     serial[i].gpa_lo;
> +		list->entry[i].spa = ((u64)serial[i].spa_hi << 32) |
> +				     serial[i].spa_lo;
> +		list->entry[i].size = ((u64)serial[i].size_hi << 32) |
> +				      serial[i].size_lo;
> +		list->entry[i].permission = serial[i].permission;
> +		list->entry[i].fragment = serial[i].fragment;
> +		list->entry[i].type = serial[i].type;
> +		list->entry[i].applied = serial[i].applied;
> +	}
> +
> +out_free:
> +	amdgpu_bo_free_kernel(&bo, &gpu_addr, &cpu_addr);
> +	return r;
> +}
> diff --git a/drivers/gpu/drm/amd/sriov/sriov_iovm.h b/drivers/gpu/drm/amd/sriov/sriov_iovm.h
> new file mode 100644
> index 000000000000..e2437354c8c0
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/sriov/sriov_iovm.h
> @@ -0,0 +1,111 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright 2026 Advanced Micro Devices, Inc.
> + *
> + * Permission is hereby granted, free of charge, to any person obtaining a
> + * copy of this software and associated documentation files (the "Software"),
> + * to deal in the Software without restriction, including without limitation
> + * the rights to use, copy, modify, merge, publish, distribute, sublicense,
> + * and/or sell copies of the Software, and to permit persons to whom the
> + * Software is furnished to do so, subject to the following conditions:
> + *
> + * The above copyright notice and this permission notice shall be included in
> + * all copies or substantial portions of the Software.
> + *
> + * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> + * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> + * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
> + * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
> + * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> + * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
> + * OTHER DEALINGS IN THE SOFTWARE.
> + *
> + */
> +
> +#ifndef __SRIOV_IOVM_H__
> +#define __SRIOV_IOVM_H__
> +
> +#include <linux/bits.h>
> +#include <linux/types.h>
> +
> +struct amdgpu_device;
> +struct psp_gfx_resp;
> +
> +#define SRIOV_IOVM_DRV_INTF_VERSION	0x00000001
> +#define SRIOV_IOVM_DRV_GPUIOV_CMD_VERSION	0x00000001
> +#define SRIOV_IOVM_DRV_VF_ACCESS_CMD_VERSION	0x00000001
> +#define SRIOV_IOVM_DRV_FFBM_CMD_VERSION	0x00000001
> +
> +#define SRIOV_IOVM_DRV_CMD_GPUIOV_SET_VF_FB	0x01000003
> +#define SRIOV_IOVM_DRV_CMD_GPUIOV_CMD		0x01000001
> +#define SRIOV_IOVM_DRV_CMD_GPUIOV_STATUS	0x01000002
> +#define SRIOV_IOVM_DRV_CMD_VF_ACCESS		0x02000001
> +#define SRIOV_IOVM_DRV_CMD_FFBM_CONFIG	0x03000001
> +#define SRIOV_IOVM_DRV_CMD_FFBM_INIT	0x03000004
> +#define SRIOV_IOVM_DRV_CMD_FFBM_MAP_VF		0x03000005
> +#define SRIOV_IOVM_DRV_CMD_FFBM_UNMAP_VF	0x03000006
> +#define SRIOV_IOVM_DRV_CMD_FFBM_GPA_TO_SPA	0x03000007
> +#define SRIOV_IOVM_DRV_CMD_FFBM_QUERY_VF_MAPPINGS	0x0300000b
> +#define SRIOV_IOVM_DRV_CMD_SUCCESS	0x00000000
> +
> +#define SRIOV_IOVM_DRV_VF_MMR_READ_ACCESS_MASK	BIT(0)
> +#define SRIOV_IOVM_DRV_VF_MMR_WRITE_ACCESS_MASK	BIT(1)
> +#define SRIOV_IOVM_DRV_VF_FB_DISABLE_MASK		BIT(25)
> +#define SRIOV_IOVM_DRV_VF_FB_ENABLE_MASK		BIT(26)
> +#define SRIOV_IOVM_DRV_VF_DOORBELL_DISABLE_MASK	BIT(27)
> +#define SRIOV_IOVM_DRV_VF_DOORBELL_ENABLE_MASK	BIT(28)
> +#define SRIOV_IOVM_DRV_VF_MMR_RANGE_ACCESS_MASK	BIT(30)
> +#define SRIOV_IOVM_DRV_VF_MMR_FULL_ACCESS_MASK	BIT(31)
> +
> +#define SRIOV_FFBM_MAP_ENTRY_MAX_COUNT	256
> +
> +struct sriov_ffbm_map_entry {
> +	u64 gpa;
> +	u64 spa;
> +	u64 size;
> +	u32 permission;
> +	u32 fragment;
> +	u8 type;
> +	u8 applied;
> +};
> +
> +struct sriov_vf_ffbm_map_list {
> +	u32 count;
> +	bool ffbm_enabled;
> +	struct sriov_ffbm_map_entry
> +		entry[SRIOV_FFBM_MAP_ENTRY_MAX_COUNT];
> +};
> +
> +int sriov_iovm_drv_submit(struct amdgpu_device *adev, u32 command_id,
> +			  const void *cmd_buf, size_t cmd_size,
> +			  struct psp_gfx_resp *resp);
> +int sriov_iovm_drv_ffbm_config(struct amdgpu_device *adev, u32 tlb_page_size);
> +int sriov_iovm_drv_ffbm_init(struct amdgpu_device *adev,
> +			     u64 total_fb_size, u64 reserved_pool_size,
> +			     u64 *available_out);
> +int sriov_iovm_drv_gpuiov_set_vf_fb(struct amdgpu_device *adev, u32 vf_id,
> +				    u32 fb_offset, u32 fb_size);
> +int sriov_iovm_drv_gpuiov_cmd(struct amdgpu_device *adev, u32 xcd_bitmask,
> +			      u32 mmsch_bitmask, u32 vf_id, u32 next_vf_id,
> +			      u32 gpuiov_cmd, u64 resp_mc_addr,
> +			      void *resp_cpu_addr, u32 resp_size,
> +			      u32 timeout_us);
> +int sriov_iovm_drv_gpuiov_status(struct amdgpu_device *adev, u32 xcd_bitmask,
> +				 u32 mmsch_bitmask, u64 resp_mc_addr,
> +				 void *resp_cpu_addr, u32 resp_size);
> +int sriov_iovm_drv_vf_access(struct amdgpu_device *adev, u32 vf_id,
> +			     u32 access_mode);
> +int sriov_iovm_drv_ffbm_map_vf(struct amdgpu_device *adev, u32 vf_id,
> +			       u64 size, u32 permission, u32 fragment,
> +			       u64 *gpa_base_out, u64 *spa_base_out);
> +int sriov_iovm_drv_ffbm_unmap_vf(struct amdgpu_device *adev, u32 vf_id,
> +				 u64 gpa, u64 size, u64 *unmapped_out);
> +int sriov_iovm_drv_ffbm_gpa_to_spa(struct amdgpu_device *adev, u32 vf_id,
> +				   u64 gpa, u64 *spa_out,
> +				   u32 *permission_out, u32 *fragment_out,
> +				   u32 *valid_out);
> +int sriov_iovm_drv_ffbm_query_vf_mappings(struct amdgpu_device *adev,
> +					  u32 vf_id,
> +					  struct sriov_vf_ffbm_map_list *list);
> +
> +#endif

