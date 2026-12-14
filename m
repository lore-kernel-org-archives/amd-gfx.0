Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003EF606A330
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 07:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GLedRh84
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9168E10F0D0;
	Mon, 14 Dec 2026 07:30:33 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012069.outbound.protection.outlook.com [52.101.53.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2859D10F0D0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 07:30:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g3xbTs4qjFLDJ/bdOwVayCx54i5eJvRcAn8abp5E1VHmp/7rugwhIBu95fNg4M1nbmlMKHXH5Xs6MIfIdlT2wGw5cjpIaRlDSebkHTSCPF9nd8/8l0dZMhKkhHumtpXhV9R3gMO9J1t7s3j++an8rysJGdO9CxiMCQQ8qlU3kzCW/3juCmqCbG2a7ocqLw+AtDb8tJPUAihlPvVb450WtBvg4i4ZbufzmpIsSX7vBDf6XDh/TTch8IIlVTvm3bi31IQSXK6mu56YmFIjtSSP4346PpedhMpuhyY/D3VgOQO13UpeMPMFWMiKph+sVaq0R9oSD+ev4/D0ix5ECppMhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kKw+NLtFzfQx9r11uURzAoenzoIOTL3AuGcMCFzr15k=;
 b=I5GlHDcl4AufAyut5XLzW2Ehgja/vHqgMAXjtl+23TEvb8kgBEHzrM9sIbye6pyZi2QoOURlVsBVlXKFksoz54Ss8mWftXFP4+plNgULHL2SLLd5yvJPVGFYs1SqRFsmKPDZi3+/noDwfFRBy/1E3T4JE+Y/aLnNEaZBsD4HFbbJBuoRT7i4eaEf5ipAfadW39EnQcTyJVtvhjHodVUnunP0762ujpi3ukEiBiTw2PnoMmEhNFFQpG9ecIIjrMq8Acv1p+9oehkY2YaRRVw75WTf8v8Lzanb6pklSUY4GREAFBaMIPdXJdE9bKIhW604YmnWqa2VQ5mbEvJII8PguQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kKw+NLtFzfQx9r11uURzAoenzoIOTL3AuGcMCFzr15k=;
 b=GLedRh84zwrdkP9UJDn6GNRG7jbWUieb8KATaUGkxkKJrRP0/3zG25FCt47mW7dwIZwSbKME6BlTQQ4vepuwCKiawDD12830aRzPVN8/Hp3G5xdNJdMOLL9aaNBB5uZGV6Y13hoATbnaeL1mWFjbmzPzde+6X81SYG4TCvLZc4I=
Received: from DS1PR06CA0001.namprd06.prod.outlook.com (2603:10b6:8:458::11)
 by SA3PR12MB8761.namprd12.prod.outlook.com (2603:10b6:806:312::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 07:30:20 +0000
Received: from DS1PEPF0005344D.namprd04.prod.outlook.com
 (2603:10b6:8:458:cafe::79) by DS1PR06CA0001.outlook.office365.com
 (2603:10b6:8:458::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 07:30:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS1PEPF0005344D.mail.protection.outlook.com (10.167.23.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 07:30:19 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 01:30:19 -0600
Received: from [10.66.17.48] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 01:30:17 -0600
Message-ID: <f897283a-d84d-4659-a939-d15425afd568@amd.com>
Date: Mon, 14 Dec 2026 15:30:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 08/34] drm/amd/sriov: add PF host IP block init and
 fini
To: Emily Deng <Emily.Deng@amd.com>, <amd-gfx@lists.freedesktop.org>,
 <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
 <85904a486aa63db448b3d10c038596a768556934.1796380206.git.Emily.Deng@amd.com>
Content-Language: en-US
From: "Chang, HaiJun" <haijun.chang@amd.com>
In-Reply-To: <85904a486aa63db448b3d10c038596a768556934.1796380206.git.Emily.Deng@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344D:EE_|SA3PR12MB8761:EE_
X-MS-Office365-Filtering-Correlation-Id: d29933f2-51d4-4384-6fef-08df59b41b73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|4143699003|11063799006|261021121427099003|261022105027099003|261022075727099003|261022113327099003|261021123027099003|261009223027099003|261026140227099003|261026121527099003|261022115727099003|3023799007|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Htc62IewvFUT7zawa8hOpJjXlGSDMfiRzJzfFR1ZpiU3zwuwi4kOjhCpg8RbmupGcAIrfMpvmjuHO2bAE4LCqKU66WnxSVhneKSMCokHrH5e6FmHxBzWO0clSqFAKqqfvKvoTrJxWeMmAVi2S3cFefqV3bvwzNmWrV8/vFhZHqY7XuGNJlgcfFlSfyP4Ebd0Lcf78+jZhjiaN6D9ySOTm9esWexnRzbify455TzVkm5ahQHumkbopsNlXpmtX/bpgLAW1EDzC4sC79LS73xrNLt7bFLz3nmrmEgOEWLNreGBVvyjIEWazATGTrXHaZk1OwOKpAlqQ1defQV5f9mW3xuTdLcSaWKeCCxpwZ6qs+yLlKM5p1lqqZJ0gJOfTDHtqy1FDBlrkz6LsaOYPeEAYWqrDQXgt3xdKHQzColCRsBs4WV5vq6jspvOsJOvmQKjuPXxXZsjYekVS628hN5IKegTIQqi2rK8lERPlzsOfXGwjhfeFcBl4gsI02RYxsPcTMD7MiB60YaMPcx0mdHLXUNiNuWuUj4Rakgodiku9HLBjH4+HVrWqYUjoon6r39QBc2edeuZURr9W0KUBvrnIUvuDbPqqWM7ElH+wufQIYpLe3PzrdR0ulpqlaK6+zktPxShncW1t7hqkmzlqJAwbXt2WRV42igNIM7v17m5/HDb91ZiCUDnJLW7GzXU5kXLq+bBABSEZWA4OCNcksE8Yg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(4143699003)(11063799006)(261021121427099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021123027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022115727099003)(3023799007)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4DJh/9z5b5epsJSSSNbFstuqBs5g/PKAkZMHO2oh/K2olRAjnU1LCM6ycSXFgViaHYJHhNa60pAFNdaleiWCBm1tWTEe6RDLOm4ZKC9QVeSLAyk0PLKEw8JiyWUaMmegW2QO+1yHl/DOrcgsG2A+9OfKbFr2FIcFiZqOhOhlqx6mX9lN589Kn4YTXU2OY/FC6q29qo8IyuQsU2Ol4eS59bWn8w8yFvngPZwLJVZm0N/VlfuE7KYdxOXyztKjqlyjQqAB9ppb89dbBAtr+W/CpKSG8whbKwCqwblmy3v/GthZp/qaUlBtP0WGiA6R4oI2+6fG0WKlD6IQntqkhIT6TYQhqF6p1ChpJw8dG18ZandE8+fvJBYIqd3ZJhf9Ifb7Q4FrJqw+PTsWlLt4eDKD+g2neFM/LgOMSrxqBp3Bh5nTWaJFQM6UVbsZjnmNOY4+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:30:19.8637 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d29933f2-51d4-4384-6fef-08df59b41b73
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8761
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:53 PM, Emily Deng wrote:
> Register the SR-IOV host IP block and late init/fini hooks activated
> when SR-IOV PF host mode is selected.
> 
> Signed-off-by: Emily Deng <Emily.Deng@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/Makefile           |   3 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu.h           |   2 +-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 126 ++++++-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |  14 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c        |   1 +
>   .../gpu/drm/amd/amdgpu/amdgpu_sriov_host.h    |  36 ++
>   drivers/gpu/drm/amd/include/amd_shared.h      |   2 +
>   drivers/gpu/drm/amd/sriov/Makefile            |   2 +
>   drivers/gpu/drm/amd/sriov/sriov.c             | 357 ++++++++++++++++++
>   drivers/gpu/drm/amd/sriov/sriov.h             |  59 +++
>   10 files changed, 594 insertions(+), 8 deletions(-)
>   create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
>   create mode 100644 drivers/gpu/drm/amd/sriov/sriov.c
>   create mode 100644 drivers/gpu/drm/amd/sriov/sriov.h
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/Makefile b/drivers/gpu/drm/amd/amdgpu/Makefile
> index c1ef2e0af033..c1d889f464cb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/Makefile
> +++ b/drivers/gpu/drm/amd/amdgpu/Makefile
> @@ -299,6 +299,9 @@ amdgpu-y += amdgpu_userq.o
>   # add UALink manager support
>   amdgpu-y += amdgpu_ualink.o ualink_v1_0.o
>   
> +include $(FULL_AMD_PATH)/sriov/Makefile
> +amdgpu-y += $(AMD_SRIOV_FILES)
> +
>   ifneq ($(CONFIG_HSA_AMD),)
>   AMDKFD_PATH := ../amdkfd
>   include $(FULL_AMD_PATH)/amdkfd/Makefile
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> index 78456a6bdb33..4ad3f4226493 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> @@ -117,7 +117,7 @@
>   #include "amdgpu_sa.h"
>   #include "amdgpu_acpi.h"
>   #include "amdgpu_ualink.h"
> -struct amdgpu_sriov;
> +#include "amdgpu_sriov_host.h"
>   #if defined(CONFIG_DRM_AMD_ISP)
>   #include "amdgpu_isp.h"
>   #endif
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> index 6779b08d902d..4f5b63c0a9ff 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -2802,7 +2802,7 @@ static int amdgpu_device_enable_mgpu_fan_boost(void)
>   }
>   
>   /**
> - * amdgpu_device_ip_late_init - run late init for hardware IPs
> + * amdgpu_device_ip_late_init_phase1 - run late init for hardware IPs (phase 1)
>    *
>    * @adev: amdgpu_device pointer
>    *
> @@ -2813,7 +2813,7 @@ static int amdgpu_device_enable_mgpu_fan_boost(void)
>    * late in the init process.
>    * Returns 0 on success, negative error code on failure.
>    */
> -static int amdgpu_device_ip_late_init(struct amdgpu_device *adev)
> +static int amdgpu_device_ip_late_init_phase1(struct amdgpu_device *adev)
>   {
>   	struct amdgpu_gpu_instance *gpu_instance;
>   	int i = 0, r;
> @@ -2821,6 +2821,8 @@ static int amdgpu_device_ip_late_init(struct amdgpu_device *adev)
>   	for (i = 0; i < adev->num_ip_blocks; i++) {
>   		if (!adev->ip_blocks[i].status.hw)
>   			continue;
> +		if (adev->ip_blocks[i].version->type == AMD_IP_BLOCK_TYPE_SRIOV_HOST)
> +			continue;
>   		if (adev->ip_blocks[i].version->funcs->late_init) {
>   			r = adev->ip_blocks[i].version->funcs->late_init(&adev->ip_blocks[i]);
>   			if (r) {
> @@ -2904,6 +2906,77 @@ static int amdgpu_device_ip_late_init(struct amdgpu_device *adev)
>   	return 0;
>   }
>   
> +/**
> + * amdgpu_device_ip_late_init_phase2 - run SR-IOV host late init (phase 2)
> + *
> + * @adev: amdgpu_device pointer
> + *
> + * SR-IOV host late_init must run after queue_delayed_work() schedules the PF IB
> + * ring tests.  The IP block callback flushes that work and waits for PF rings to
> + * drain before starting SR-IOV scheduler services.
Splitting the late init as 2 phases doesn't seem like a clean design. 
Could we instead switch GC to PF within the delayed work before running 
the PF RB/IB ring tests? Alternatively, we could skip these tests on the 
sriov PF.
> + */
> +static int amdgpu_device_ip_late_init_phase2(struct amdgpu_device *adev)
> +{
> +	struct amdgpu_ip_block *ip_block;
> +	int i, r;
> +
> +	if (!amdgpu_sriov_pf(adev))
> +		return 0;
> +
> +	for (i = 0; i < adev->num_ip_blocks; i++) {
> +		ip_block = &adev->ip_blocks[i];
> +
> +		if (ip_block->version->type != AMD_IP_BLOCK_TYPE_SRIOV_HOST)
> +			continue;
> +		if (!ip_block->status.hw)
> +			return 0;
> +		if (!ip_block->version->funcs->late_init)
> +			return 0;
> +
> +		r = ip_block->version->funcs->late_init(ip_block);
> +		if (r) {
> +			dev_err(adev->dev,
> +				"late_init of IP block <%s> failed %d\n",
> +				ip_block->version->funcs->name, r);
> +			return r;
> +		}
> +
> +		ip_block->status.late_initialized = true;
> +		return 0;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * amdgpu_device_ip_late_fini_phase1 - run SR-IOV host late fini (phase 1)
> + *
> + * @adev: amdgpu_device pointer
> + *
> + * Stop SR-IOV scheduler services before the rest of PF IP fini runs.
> + */
> +static void amdgpu_device_ip_late_fini_phase1(struct amdgpu_device *adev)
> +{
> +	struct amdgpu_ip_block *ip_block;
> +	int i;
> +
> +	if (!amdgpu_sriov_pf(adev))
> +		return;
> +
> +	for (i = 0; i < adev->num_ip_blocks; i++) {
> +		ip_block = &adev->ip_blocks[i];
> +
> +		if (ip_block->version->type != AMD_IP_BLOCK_TYPE_SRIOV_HOST)
> +			continue;
> +		if (!ip_block->status.late_initialized)
> +			return;
> +		if (ip_block->version->funcs->late_fini)
> +			ip_block->version->funcs->late_fini(ip_block);
> +		ip_block->status.late_initialized = false;
> +		return;
> +	}
> +}
> +
>   static void amdgpu_ip_block_hw_fini(struct amdgpu_ip_block *ip_block)
>   {
>   	struct amdgpu_device *adev = ip_block->adev;
> @@ -3066,6 +3139,8 @@ static int amdgpu_device_ip_fini(struct amdgpu_device *adev)
>   	for (i = adev->num_ip_blocks - 1; i >= 0; i--) {
>   		if (!adev->ip_blocks[i].status.late_initialized)
>   			continue;
> +		if (adev->ip_blocks[i].version->type == AMD_IP_BLOCK_TYPE_SRIOV_HOST)
> +			continue;
>   		if (!adev->ip_blocks[i].version)
>   			continue;
>   		if (adev->ip_blocks[i].version->funcs->late_fini)
> @@ -4143,7 +4218,8 @@ int amdgpu_device_init(struct amdgpu_device *adev,
>   	/* check if we need to reset the asic
>   	 *  E.g., driver was not cleanly unloaded previously, etc.
>   	 */
> -	if (!amdgpu_sriov_vf(adev) && amdgpu_asic_need_reset_on_init(adev)) {
> +	if (!amdgpu_sriov_vf(adev) && !amdgpu_sriov_pf(adev) &&
> +	    amdgpu_asic_need_reset_on_init(adev)) {
>   		if (adev->gmc.xgmi.num_physical_nodes) {
>   			dev_info(adev->dev, "Pending hive reset.\n");
>   			amdgpu_set_init_level(adev,
> @@ -4253,9 +4329,9 @@ int amdgpu_device_init(struct amdgpu_device *adev,
>   	 * explicit gating rather than handling it automatically.
>   	 */
>   	if (adev->init_lvl->level != AMDGPU_INIT_LEVEL_MINIMAL_XGMI) {
> -		r = amdgpu_device_ip_late_init(adev);
> +		r = amdgpu_device_ip_late_init_phase1(adev);
>   		if (r) {
> -			dev_err(adev->dev, "amdgpu_device_ip_late_init failed\n");
> +			dev_err(adev->dev, "amdgpu_device_ip_late_init_phase1 failed\n");
>   			amdgpu_vf_error_put(adev, AMDGIM_ERROR_VF_AMDGPU_LATE_INIT_FAIL, 0, r);
>   			goto release_ras_con;
>   		}
> @@ -4316,6 +4392,13 @@ int amdgpu_device_init(struct amdgpu_device *adev,
>   	if (r)
>   		goto failed;
>   
> +	r = amdgpu_device_ip_late_init_phase2(adev);
> +	if (r) {
> +		dev_err(adev->dev, "amdgpu_device_ip_late_init_phase2 failed %d\n", r);
> +		unregister_pm_notifier(&adev->pm_nb);
> +		goto failed;
> +	}
> +
>   	return 0;
>   
>   release_ras_con:
> @@ -4381,6 +4464,8 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
>   
>   	adev->shutdown = true;
>   
> +	amdgpu_device_ip_late_fini_phase1(adev);
> +
>   	unregister_pm_notifier(&adev->pm_nb);
>   
>   	/* make sure IB test finished before entering exclusive mode
> @@ -4843,7 +4928,7 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
>   	if (r)
>   		goto exit;
>   
> -	r = amdgpu_device_ip_late_init(adev);
> +	r = amdgpu_device_ip_late_init_phase1(adev);
>   	if (r)
>   		goto exit;
>   
> @@ -4864,6 +4949,10 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
>   	/* Make sure IB tests flushed */
>   	flush_delayed_work(&adev->delayed_init_work);
>   
> +	r = amdgpu_device_ip_late_init_phase2(adev);
> +	if (r)
> +		return r;
> +
>   	if (notify_clients)
>   		drm_client_dev_resume(adev_to_drm(adev));
>   
> @@ -5010,6 +5099,25 @@ bool amdgpu_device_has_job_running(struct amdgpu_device *adev)
>   	return false;
>   }
>   
> +int amdgpu_device_wait_for_ring_idle(struct amdgpu_device *adev)
> +{
> +	int i;
> +
> +	for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
> +		struct amdgpu_ring *ring = adev->rings[i];
> +		int r;
> +
> +		if (!ring || !ring->sched.ready)
> +			continue;
> +
> +		r = amdgpu_fence_wait_empty(ring);
> +		if (r)
> +			return r;
> +	}
> +
> +	return 0;
> +}
> +
>   /**
>    * amdgpu_device_should_recover_gpu - check if we should try GPU recovery
>    *
> @@ -5322,7 +5430,11 @@ int amdgpu_device_reinit_after_reset(struct amdgpu_reset_context *reset_context)
>   				    tmp_adev->gmc.xgmi.num_physical_nodes > 1)
>   					amdgpu_xgmi_add_device(tmp_adev);
>   
> -				r = amdgpu_device_ip_late_init(tmp_adev);
> +				r = amdgpu_device_ip_late_init_phase1(tmp_adev);
> +				if (r)
> +					goto out;
> +
> +				r = amdgpu_device_ip_late_init_phase2(tmp_adev);
>   				if (r)
>   					goto out;
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> index 7b90c5d9ab70..99acbd55d7bf 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -3238,6 +3238,16 @@ static int amdgpu_discovery_set_ras_ip_blocks(struct amdgpu_device *adev)
>   	return 0;
>   }
>   
> +static int amdgpu_discovery_set_sriov_host_ip_blocks(struct amdgpu_device *adev)
> +{
> +	if (!amdgpu_sriov_pf(adev))
> +		return 0;
> +
> +	amdgpu_device_ip_block_add(adev, &sriov_host_v1_0_ip_block);
> +
> +	return 0;
> +}
> +
>   static int amdgpu_discovery_set_mm_ip_blocks(struct amdgpu_device *adev)
>   {
>   	if (amdgpu_ip_version(adev, VCE_HWIP, 0)) {
> @@ -4122,6 +4132,10 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
>   			return r;
>   	}
>   
> +	r = amdgpu_discovery_set_sriov_host_ip_blocks(adev);
> +	if (r)
> +		return r;
> +
>   	r = amdgpu_discovery_set_gc_ip_blocks(adev);
>   	if (r)
>   		return r;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
> index 734f2a0bc79a..c6731a118342 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
> @@ -156,6 +156,7 @@ static const char *const ip_block_names[] = {
>   	[AMD_IP_BLOCK_TYPE_ISP] = "isp",
>   	[AMD_IP_BLOCK_TYPE_RAS] = "ras",
>   	[AMD_IP_BLOCK_TYPE_UALINK] = "ualink",
> +	[AMD_IP_BLOCK_TYPE_SRIOV_HOST] = "sriov_host",
>   };
>   
>   static const char *ip_block_name(struct amdgpu_device *adev,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
> new file mode 100644
> index 000000000000..413990250c57
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
> @@ -0,0 +1,36 @@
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
> +#ifndef __SRIOV_HOST_H__
> +#define __SRIOV_HOST_H__
> +
> +#include <linux/types.h>
> +
> +struct amdgpu_device;
> +struct amdgpu_ip_block_version;
> +struct amdgpu_sriov;
> +
> +extern const struct amdgpu_ip_block_version sriov_host_v1_0_ip_block;
> +
> +#endif
> diff --git a/drivers/gpu/drm/amd/include/amd_shared.h b/drivers/gpu/drm/amd/include/amd_shared.h
> index db24bacb8e0e..ec3411301aae 100644
> --- a/drivers/gpu/drm/amd/include/amd_shared.h
> +++ b/drivers/gpu/drm/amd/include/amd_shared.h
> @@ -91,6 +91,7 @@ enum amd_apu_flags {
>   * @AMD_IP_BLOCK_TYPE_ISP: Image Signal Processor
>   * @AMD_IP_BLOCK_TYPE_RAS: Reliability, Availability, Serviceability
>   * @AMD_IP_BLOCK_TYPE_UALINK: Ultra Accelerator Link
> +* @AMD_IP_BLOCK_TYPE_SRIOV_HOST: SR-IOV PF host control plane
>   * @AMD_IP_BLOCK_TYPE_NUM: Total number of IP block types
>   */
>   enum amd_ip_block_type {
> @@ -113,6 +114,7 @@ enum amd_ip_block_type {
>   	AMD_IP_BLOCK_TYPE_ISP,
>   	AMD_IP_BLOCK_TYPE_RAS,
>   	AMD_IP_BLOCK_TYPE_UALINK,
> +	AMD_IP_BLOCK_TYPE_SRIOV_HOST,
>   	AMD_IP_BLOCK_TYPE_NUM,
>   };
>   
> diff --git a/drivers/gpu/drm/amd/sriov/Makefile b/drivers/gpu/drm/amd/sriov/Makefile
> index e6cecde6b77d..1812323d01b0 100644
> --- a/drivers/gpu/drm/amd/sriov/Makefile
> +++ b/drivers/gpu/drm/amd/sriov/Makefile
> @@ -24,3 +24,5 @@
>   # AMDGPU SR-IOV PF host support
>   
>   AMD_SRIOV_FILES :=
> +
> +AMD_SRIOV_FILES += ../sriov/sriov.o
> diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
> new file mode 100644
> index 000000000000..7e8274c7638e
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/sriov/sriov.c
> @@ -0,0 +1,357 @@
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
> +#include <linux/slab.h>
> +
> +#include "amdgpu.h"
> +#include "amdgpu_virt.h"
> +#include "sriov.h"
> +
> +void sriov_init_func_add(struct amdgpu_device *adev,
> +			 const struct sriov_init_func *func)
> +{
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +
> +	if (!sriov || !func)
> +		return;
> +
> +	if (sriov->sw_init || sriov->hw_init)
> +		return;
> +
> +	if (sriov->num_init_funcs >= SRIOV_MAX_INIT_FUNCS)
> +		return;
> +
> +	sriov->init_funcs[sriov->num_init_funcs++] = func;
> +}
> +
> +static int sriov_set_init_funcs(struct amdgpu_device *adev)
> +{
> +	return 0;
> +}
> +
> +static int sriov_early_init(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev = ip_block->adev;
> +	struct amdgpu_sriov *sriov;
> +	int r;
> +
> +	if (!amdgpu_sriov_pf(adev))
> +		return 0;
> +
> +	if (adev->sriov)
> +		return 0;
> +
> +	sriov = kzalloc_obj(*sriov);
> +	if (!sriov)
> +		return -ENOMEM;
> +
> +	sriov->adev = adev;
> +	adev->sriov = sriov;
> +
> +	r = sriov_set_init_funcs(adev);
> +	if (r)
> +		goto err_fini;
> +
> +	return 0;
> +
> +err_fini:
> +	return r;
> +}
> +
> +static int sriov_fini(struct amdgpu_device *adev)
> +{
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +
> +	if (!sriov)
> +		return 0;
> +
> +	kfree(sriov);
> +	adev->sriov = NULL;
> +
> +	return 0;
> +}
> +
> +static int sriov_sw_init(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev = ip_block->adev;
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +	const struct sriov_init_func *func;
> +	unsigned int i;
> +	int r;
> +
> +	if (!sriov)
> +		return 0;
> +
> +	for (i = 0; i < sriov->num_init_funcs; i++) {
> +		func = sriov->init_funcs[i];
> +		if (!func->sw_init)
> +			continue;
> +
> +		r = func->sw_init(adev);
> +		if (r)
> +			goto unwind;
> +	}
> +
> +	sriov->sw_init = true;
> +
> +	return 0;
> +
> +unwind:
> +	while (i--) {
> +		func = sriov->init_funcs[i];
> +		if (func->sw_fini)
> +			func->sw_fini(adev);
> +	}
> +
> +	return r;
> +}
> +
> +static int sriov_sw_fini(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev = ip_block->adev;
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +	const struct sriov_init_func *func;
> +	unsigned int i;
> +	int r = 0;
> +	int tmp;
> +
> +	if (!sriov)
> +		return 0;
> +
> +	for (i = sriov->num_init_funcs; i > 0; i--) {
> +		func = sriov->init_funcs[i - 1];
> +		if (func->sw_fini) {
> +			tmp = func->sw_fini(adev);
> +			if (tmp && !r)
> +				r = tmp;
> +		}
> +	}
> +
> +	sriov->sw_init = false;
> +
> +	return sriov_fini(adev) ?: r;
> +}
> +
> +static int sriov_hw_init(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev = ip_block->adev;
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +	const struct sriov_init_func *func;
> +	unsigned int i;
> +	int r;
> +
> +	if (!sriov)
> +		return 0;
> +
> +	for (i = 0; i < sriov->num_init_funcs; i++) {
> +		func = sriov->init_funcs[i];
> +		if (!func->hw_init)
> +			continue;
> +
> +		r = func->hw_init(adev);
> +		if (r)
> +			goto unwind;
> +	}
> +
> +	sriov->hw_init = true;
> +
> +	return 0;
> +
> +unwind:
> +	while (i--) {
> +		func = sriov->init_funcs[i];
> +		if (func->hw_fini)
> +			func->hw_fini(adev);
> +	}
> +
> +	return r;
> +}
> +
> +static int sriov_hw_fini(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev = ip_block->adev;
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +	const struct sriov_init_func *func;
> +	unsigned int i;
> +	int r = 0;
> +	int tmp;
> +
> +	if (!sriov)
> +		return 0;
> +
> +	for (i = sriov->num_init_funcs; i > 0; i--) {
> +		func = sriov->init_funcs[i - 1];
> +		if (func->hw_fini) {
> +			tmp = func->hw_fini(adev);
> +			if (tmp && !r)
> +				r = tmp;
> +		}
> +	}
> +
> +	sriov->hw_init = false;
> +
> +	return r;
> +}
> +
> +static int sriov_suspend(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev = ip_block->adev;
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +	const struct sriov_init_func *func;
> +	unsigned int i;
> +	int r = 0;
> +	int tmp;
> +
> +	if (!sriov)
> +		return 0;
> +
> +	for (i = sriov->num_init_funcs; i > 0; i--) {
> +		func = sriov->init_funcs[i - 1];
> +		if (!func->suspend)
> +			continue;
> +
> +		tmp = func->suspend(adev);
> +		if (tmp && !r)
> +			r = tmp;
> +	}
> +
> +	return r;
> +}
> +
> +static int sriov_resume(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev = ip_block->adev;
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +	const struct sriov_init_func *func;
> +	unsigned int i;
> +	int r;
> +	int tmp;
> +
> +	if (!sriov)
> +		return 0;
> +
> +	for (i = 0; i < sriov->num_init_funcs; i++) {
> +		func = sriov->init_funcs[i];
> +		if (!func->resume)
> +			continue;
> +
> +		r = func->resume(adev);
> +		if (r)
> +			goto unwind;
> +	}
> +
> +	return 0;
> +
> +unwind:
> +	while (i > 0) {
> +		i--;
> +		func = sriov->init_funcs[i];
> +		if (!func->suspend)
> +			continue;
> +
> +		tmp = func->suspend(adev);
> +		if (tmp)
> +			dev_warn(adev->dev,
> +				 "SR-IOV: %s resume unwind failed r=%d\n",
> +				 func->name, tmp);
> +	}
> +
> +	return r;
> +}
> +
> +static int sriov_late_init(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev = ip_block->adev;
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +	const struct sriov_init_func *func;
> +	unsigned int i;
> +	int r;
> +
> +	if (!sriov || !sriov->hw_init)
> +		return 0;
> +
> +	flush_delayed_work(&adev->delayed_init_work);
> +
> +	r = amdgpu_device_wait_for_ring_idle(adev);
> +	if (r) {
> +		dev_err(adev->dev,
> +			"SR-IOV: wait all rings drain before late_init failed r=%d\n",
> +			r);
> +		return r;
> +	}
> +
> +	for (i = 0; i < sriov->num_init_funcs; i++) {
> +		func = sriov->init_funcs[i];
> +		if (!func->late_init)
> +			continue;
> +
> +		r = func->late_init(adev);
> +		if (r)
> +			return r;
> +	}
> +
> +	sriov->late_init = true;
> +
> +	return 0;
> +}
> +
> +static void sriov_late_fini(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev = ip_block->adev;
> +	struct amdgpu_sriov *sriov = adev->sriov;
> +	const struct sriov_init_func *func;
> +	unsigned int i;
> +
> +	if (!sriov)
> +		return;
> +
> +	for (i = sriov->num_init_funcs; i > 0; i--) {
> +		func = sriov->init_funcs[i - 1];
> +		if (func->late_fini)
> +			func->late_fini(adev);
> +	}
> +
> +	sriov->late_init = false;
> +}
> +
> +static const struct amd_ip_funcs sriov_host_v1_0_ip_funcs = {
> +	.name = "sriov_host_v1_0",
> +	.early_init = sriov_early_init,
> +	.sw_init = sriov_sw_init,
> +	.sw_fini = sriov_sw_fini,
> +	.hw_init = sriov_hw_init,
> +	.hw_fini = sriov_hw_fini,
> +	.late_init = sriov_late_init,
> +	.late_fini = sriov_late_fini,
> +	.suspend = sriov_suspend,
> +	.resume = sriov_resume,
> +};
> +
> +const struct amdgpu_ip_block_version sriov_host_v1_0_ip_block = {
> +	.type = AMD_IP_BLOCK_TYPE_SRIOV_HOST,
> +	.major = 1,
> +	.minor = 0,
> +	.rev = 0,
> +	.funcs = &sriov_host_v1_0_ip_funcs,
> +};
> diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
> new file mode 100644
> index 000000000000..58f93c487440
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/sriov/sriov.h
> @@ -0,0 +1,59 @@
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
> +#ifndef __SRIOV_H__
> +#define __SRIOV_H__
> +
> +#include <linux/types.h>
> +
> +struct amdgpu_device;
> +
> +struct sriov_init_func {
> +	const char *name;
> +	int (*sw_init)(struct amdgpu_device *adev);
> +	int (*sw_fini)(struct amdgpu_device *adev);
> +	int (*hw_init)(struct amdgpu_device *adev);
> +	int (*hw_fini)(struct amdgpu_device *adev);
> +	int (*suspend)(struct amdgpu_device *adev);
> +	int (*resume)(struct amdgpu_device *adev);
> +	int (*late_init)(struct amdgpu_device *adev);
> +	void (*late_fini)(struct amdgpu_device *adev);
> +};
> +
> +#define SRIOV_MAX_INIT_FUNCS	16
> +
> +struct amdgpu_sriov {
> +	struct amdgpu_device *adev;
> +	const struct sriov_init_func
> +		*init_funcs[SRIOV_MAX_INIT_FUNCS];
> +	unsigned int num_init_funcs;
> +	bool sw_init;
> +	bool hw_init;
> +	bool late_init;
> +};
> +
> +void sriov_init_func_add(struct amdgpu_device *adev,
> +			 const struct sriov_init_func *func);
> +
> +#endif

