Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA029606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 10:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xeqQr1+V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BA7010E8E6;
	Fri, 11 Dec 2026 10:35:40 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012007.outbound.protection.outlook.com [52.101.43.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A862510E8E6
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 10:35:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IT9gQp7ZsCnlV8UECIIejisFo9DCHETy9q3M8QlfWbTShrX7bOWX8aHkAlhZnH/OxGc8O/Pj5KWHoOmE8nCUHnJgw2wc+5z0OHpdIX3lufS3HMZJTafiaOZgmHYl7tBanl3YYpnA5WHZ3J5g3WvgGPz5K8ldawoVOyv4DJW4ZnVGUB/+CqHUWoXyKLzoaCiAxd2RJimTIXZ6W1R4kzokAyeDDBnRmGTR6t+lJVGeo1gDHkCkZD0hpNpIRSdP1NX3B8kHrh/YLNKIlNjpk25VKYl7+fJEcV7zUW2iOoYoUklXRgPm1960uU9FGfnHUcuhjqDt3RN/CByHODYlNJkpfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xG01Wmn8G80NkdhB9nDFwN3+Ot4kEYPfJRLT5fYsBBU=;
 b=Af3reDCp50FbSgcJomnRMPNarfl4hkacdm8/6+2pXj9yXzZdc/7I8F/s+5T2nt6aCUnkfmIeIZNSHnUO0EDyAmfOvwp5aljkNRJgAh+VEfMBTZaoZbY1TtygsyMRvLc6BS8lFSGWw9/HSW5c4kSGW2CNz9hTkaWmsdnHXxLTfTKZHKqcX3Wsfi3vVMj3vi/YbfXg8+jzijJStRcB7M+fUxdP//dCLHjbhvF5aYLvE9iX/Ql/GdyJ9OkSvaAMNSD7Mrkicu12nHQmYopFQHy11SngLhXwSwi82TVLEn7hBfDq5drFIAYIYyATQScczG0d4ZxYb2o/+tlg3ZL54pcPFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xG01Wmn8G80NkdhB9nDFwN3+Ot4kEYPfJRLT5fYsBBU=;
 b=xeqQr1+VDKhgwGJCwpmSQlzFWd0/ie2eYq9HwRpVr1/8JBGmk6T1P4oNu7uUu6oTCGgeSi4xBIa3s+JNSBdQGZeYtBapITypDkB4ZdSN3LlFnu1CDux9qkmCT/jHa08U1JvoQyxPLxHLuqyOdsbTA3Qt7u30sEBqHEEJk+8w91s=
Received: from DS1P221CA0026.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:242::10) by
 PH0PR12MB7908.namprd12.prod.outlook.com (2603:10b6:510:28e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 10:35:27 +0000
Received: from DS2PEPF00006E23.namprd05.prod.outlook.com
 (2603:10b6:8:242:cafe::8f) by DS1P221CA0026.outlook.office365.com
 (2603:10b6:8:242::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 10:35:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS2PEPF00006E23.mail.protection.outlook.com (10.167.23.216) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 10:35:26 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 04:35:26 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 04:35:25 -0600
Received: from [10.66.17.48] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 04:35:24 -0600
Message-ID: <364549a0-fe79-4200-b377-8e51b73d52f5@amd.com>
Date: Fri, 11 Dec 2026 18:35:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 03/34] drm/amd/sriov: disable PF host PM defaults
To: Emily Deng <Emily.Deng@amd.com>, <amd-gfx@lists.freedesktop.org>,
 <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
 <1d16fbf7cb23aafc126893171a32b8454acc80f0.1796380206.git.Emily.Deng@amd.com>
Content-Language: en-US
From: "Chang, HaiJun" <haijun.chang@amd.com>
In-Reply-To: <1d16fbf7cb23aafc126893171a32b8454acc80f0.1796380206.git.Emily.Deng@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E23:EE_|PH0PR12MB7908:EE_
X-MS-Office365-Filtering-Correlation-Id: 1144e6f3-6fc7-4412-a75c-08df57727829
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|4143699003|11063799006|22082099003|18002099003|3023799007|10067099003|261021121427099003|56012099006|261021123027099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: B/bKNTMvvrcXaOkJ2Qub29d6NX0q/5/HIP4h69Cl0wgQ1wNHzVmU73rLz0RRbv8sj8Y5MyPfD7DHvizbLDdXD9oCxyXE7dx0wChSAfI3VUvBJM87YBSQ4/LPXUwXd+0nrIK39ysVtWsburQUdMLc3MKTigLFqfFlIbIfrkq4/2GITVLgqPMPwS8sLKOX/gfRYvOrQI9+jh30G+xl5VUiC3N2BRdx37oUypFkKe2fmXCvCIGKXetJUyK8UUFQ+T90A/BeQt5TUpTWviDbQYbMRL4lhiUzTcGOSLTvJKorEQMpsMU2rjaLo8S6ehF7d5bXrePu8ahyYZ9gPOmRzlEqap9HKYKz6HVs7u5oVp1ZKmWtm+pIxgREAwSKN4nrI0wBd4k05AtyOtZbolpmMyZWLKott6iahc1dFG/V7aYmJ19jhylaaOAUA5kLU4t3FY50FbzdDOGqYvcLiF3zG/1i7fiqgKYaEo1kF90L6zL0WKj4AL7TTBnl2kYpagJQE+JTNBeINjdH66kNf8v4d0qe0YUgRYjfA42ORryBLi0UQYHc7Rjd2dx9PtujwukTi5Q9mmODzrPRCRMYNmzTsmOx7Lll7k3WXPPlLm8N0EaFSSeXOKRZQCVghMbxIOxJlDMPVDFC3e/H/THHhyHiyRvYEGIOLHWVRTFFNtFRNLPLCKeNTSpQBDbM2x6TdAzRJ8e3bNKpB6dQuRxF0QjjpOqlqA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(4143699003)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(261021121427099003)(56012099006)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NjnfMq1xHOJ7qPDskK8G+o2yPbATjIRCPlMi6Pwod+WftFsZh7cFciHEjzbZ3m0FNzW6cDmAdzvvwGQn8MQIuf1uCeKddlNojvL7rENusZjluNn7RjAEPmkGfi1D/8wcZufsmTUoWTMSfy+fkvq82Ra6N751UEWY39q6Sl6q2IBIaaiK+TKFhZTz56fSHEU3xS3DcGsnn5xgqDHiHj+x5AL+3u8KlynkqQP6g5JrBfkKbJtvRNdQB3jaA4oGddw5Dq4tB/aNsfgelxuLCLvuvscsZUKc47JKptsNbuDa/6pI1Cmp2W23nb4KEt+swTRbsC9i75+AaoI/iT59xAM6ybDbheiFxUQp7c76q39lyiy0+AALlJrAyCJ8YfAob9V6CO0s/xnBa7lmfuNy0tU0xdZIpGm0XJyU81HDXeQmiwmdh2G4+mn3UivCHFPuG2k3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:35:26.3392 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1144e6f3-6fc7-4412-a75c-08df57727829
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E23.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7908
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:52 PM, Emily Deng wrote:
> Disable runtime PM, ASPM, rebar and DPM defaults on SR-IOV PF hosts and
> clear device power-management state after boot parameters are applied.
> 
> Signed-off-by: Emily Deng <Emily.Deng@amd.com>
> Acked-by: Alex Deucher <alexander.deucher@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 12 ++++++++++++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |  4 ++--
>   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 15 +++++++++++++++
>   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c        |  7 ++++---
>   4 files changed, 33 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> index 3169edbf427e..6779b08d902d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -618,6 +618,12 @@ void amdgpu_device_detect_runtime_pm_mode(struct amdgpu_device *adev)
>   	int bamaco_support;
>   
>   	adev->pm.rpm_mode = AMDGPU_RUNPM_NONE;
> +
> +	if (amdgpu_sriov_pf(adev)) {
> +		dev_info(adev->dev, "runtime pm is disabled for SR-IOV PF host\n");
> +		return;
> +	}
> +
>   	if (amdgpu_device_is_removable(adev)) {
>   		dev_info(adev->dev,
>   			 "Runtime PM disabled for externally attached device\n");
> @@ -1115,6 +1121,9 @@ int amdgpu_device_resize_fb_bar(struct amdgpu_device *adev)
>   	if (amdgpu_sriov_vf(adev))
>   		return 0;
>   
> +	if (amdgpu_sriov_pf(adev))
> +		return 0;
PF FB BAR resizing should be the same as on non-sriov.
> +
>   	if (!amdgpu_rebar)
>   		return 0;
>   
> @@ -1384,6 +1393,9 @@ bool amdgpu_device_should_use_aspm(struct amdgpu_device *adev)
>   	struct pci_dev *aspm_pdev, *parent;
>   	bool enabled;
>   
> +	if (amdgpu_sriov_pf(adev))
> +		return false;
> +
>   	switch (amdgpu_aspm) {
>   	case -1:
>   		break;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> index 8a056d236c5a..35de05dd4fdc 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -4134,9 +4134,9 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
>   
>   	if ((adev->firmware.load_type == AMDGPU_FW_LOAD_DIRECT &&
>   	     !amdgpu_sriov_vf(adev) &&
> -	     amdgpu_dpm == 1) ||
> +	     !amdgpu_sriov_pf(adev) && amdgpu_dpm == 1) ||
>   	    (adev->firmware.load_type == AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO &&
> -	     amdgpu_dpm == 1)) {
> +	     !amdgpu_sriov_pf(adev) && amdgpu_dpm == 1)) {
The fw loading logic should be same as non-sriov.
>   		r = amdgpu_discovery_set_smu_ip_blocks(adev);
>   		if (r)
>   			return r;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> index 608ca03b2d7b..46d6193a932b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
> @@ -34,6 +34,7 @@
>   #include "amdgpu_ras.h"
>   #include "amdgpu_reset.h"
>   #include "amdgpu_dpm.h"
> +#include "amdgpu_smu.h"
>   #include "amdgpu_video_codecs.h"
>   #include "vi.h"
>   #include "soc15.h"
> @@ -92,6 +93,17 @@ bool amdgpu_sriov_pf_supported(struct amdgpu_device *adev)
>   	}
>   }
>   
> +static void amdgpu_sriov_pf_apply_param_defaults(struct amdgpu_device *adev)
> +{
> +	struct smu_context *smu = adev->powerplay.pp_handle;
> +
> +	adev->pm.pp_feature = 0;
> +	adev->cg_flags = 0;
> +	adev->pg_flags = 0;
> +	if (smu)
> +		smu->pm_enabled = false;
> +}
> +
>   void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev)
>   {
>   	const char *pci_address_name = pci_name(adev->pdev);
> @@ -155,6 +167,9 @@ void amdgpu_parse_sriov_host_params(struct amdgpu_device *adev)
>   		break;
>   	}
>   
> +	if (amdgpu_sriov_pf(adev))
> +		amdgpu_sriov_pf_apply_param_defaults(adev);
> +
>   	kfree(params);
>   }
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> index c06fa6b9b299..8cf8d944492a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> @@ -1337,7 +1337,7 @@ static int gfx_v13_0_rlc_backdoor_autoload_enable(struct amdgpu_device *adev)
>   
>   	WREG32_SOC15(GC, 0, regGFX_IMU_RLC_BOOTLOADER_SIZE, rlc_g_size);
>   
> -	if (adev->gfx.imu.funcs && (amdgpu_dpm > 0)) {
> +	if (adev->gfx.imu.funcs && !amdgpu_sriov_pf(adev) && amdgpu_dpm > 0) {
The fw loading logic should be same as non-sriov.
>   		/* RLC autoload sequence 3: load IMU fw */
>   		if (adev->gfx.imu.funcs->load_microcode)
>   			adev->gfx.imu.funcs->load_microcode(adev);
> @@ -3577,7 +3577,7 @@ static int gfx_v13_0_hw_init(struct amdgpu_ip_block *ip_block)
>   	struct amdgpu_device *adev = ip_block->adev;
>   
>   	if (adev->firmware.load_type == AMDGPU_FW_LOAD_RLC_BACKDOOR_AUTO) {
> -		if (adev->gfx.imu.funcs && (amdgpu_dpm > 0)) {
> +		if (adev->gfx.imu.funcs && !amdgpu_sriov_pf(adev) && amdgpu_dpm > 0) {
>   			/* RLC autoload sequence 1: Program rlc ram */
>   			if (adev->gfx.imu.funcs->program_rlc_ram)
>   				adev->gfx.imu.funcs->program_rlc_ram(adev);
> @@ -3588,7 +3588,8 @@ static int gfx_v13_0_hw_init(struct amdgpu_ip_block *ip_block)
>   			return r;
>   	} else {
>   		if (adev->firmware.load_type == AMDGPU_FW_LOAD_DIRECT) {
> -			if (adev->gfx.imu.funcs && (amdgpu_dpm > 0)) {
> +			if (adev->gfx.imu.funcs && !amdgpu_sriov_pf(adev) &&
> +			    amdgpu_dpm > 0) {
>   				if (adev->gfx.imu.funcs->load_microcode)
>   					adev->gfx.imu.funcs->load_microcode(adev);
>   				if (adev->gfx.imu.funcs->setup_imu)

