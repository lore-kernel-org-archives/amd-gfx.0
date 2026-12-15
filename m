Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506F9606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 19:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=f/M9taWY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E592310EDA4;
	Tue, 15 Dec 2026 19:57:30 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011070.outbound.protection.outlook.com [52.101.52.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 138A610E023
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 19:57:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eDZE39gJ/xNbRatxFr4ixdgd38LR6FX9bldappR2qHwcxGxqCrF0isVDuPq3v6qhvxSeXb2cqOVdzJ5LvOaIW5lLjBpAJX7iiKUplQqibZ7N3f0TDESwlcxDHu2M8+rpyqcuGNa2IuMWEWl02A1jVdnAKS5rFeHdzmMWET6nwdTO7ZuW5ACOCuyJ+dWLL7G6Y2anUkgFfgD+Rm0/sLbPS4PV6Fu5PWQQbV7et7ZoNIn3QTfGwHUYifVLdL0H3ZkpN9APX0hXphz4OcJxpCMe1IgkCE59Qxg0koo4t02peCPiJZ32LO/7KTnq/wNYFLYoCYBo822moNAjftQGkZfDXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SVgpk8lziGYhYyZJWLrUGnI6/skgjpRhoBKqgmcHvs4=;
 b=js7QdtwPGleN3Fg59g9xg1fKa8I+zEvOdMQVZoZfbWG1PONVkSocHOsC2vLLprBTHunNz2pFC1+D1WmvshQuNxUgO1egE9eWQQTOhst4/VJnpMnKw6aY4+x2tEesGfIt2pUNN+m0VHOKA4ZQejDKHwZPcSdpMuUph18CaU/pyFmxxmriseZumUubheOUyZCpJVIC6bz+w6UDC6fVwBuiQII+87WOVUU+Utg5w79D7z9hrsZUk8oGeQwx3G80xYzoC7/OmXQNkfrrf7WmLLSTBTvIZOZyRTcnKLKs9ARaAjfV7VtnUS3BeOqvTgxHHUb27fGf+AAnmQGRqUFEMkzzcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SVgpk8lziGYhYyZJWLrUGnI6/skgjpRhoBKqgmcHvs4=;
 b=f/M9taWYQvFYAiswUIVdATVr48grHqIdFmU+pbes3G7I+vTo+XecI0+6i4Pplb1l9aTnMM8W+hgmpPaoUvYyFoK7GmScNIPJhs1b/ALexDGQrvYydEtAt9/EdkDleujYysi66Lk9bdrJqNUWS8reX0FRe6+u+0PxHMK+Ca7Ig9M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 DS6PR12MB500340.namprd12.prod.outlook.com (2603:10b6:8:52c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 19:57:21 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 19:57:21 +0000
Message-ID: <ada0f142-35ce-4214-88cd-306f8af6a9d1@amd.com>
Date: Tue, 15 Dec 2026 13:57:19 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/3] drm/amdgpu: use BACO for dGPUs in s2idle
Content-Language: en-US
To: Abishek Naathan <anaathan@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, Maharshii.Patel@amd.com,
 christian.koenig@amd.com
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
 <20261215152749.1342-3-anaathan@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261215152749.1342-3-anaathan@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS7PR03CA0223.namprd03.prod.outlook.com
 (2603:10b6:5:3ba::18) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|DS6PR12MB500340:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a2f883e-8869-41fb-9464-08df5ae5a13d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|5023799004|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: Zr4lkn7lxjhPMXtbf9ONnc66NQh98ez6PfAKZ4oKEuqGscvmMofkB0EjEgq1M1vdR+2FpSecny1ecp3zsyBDu/cDg0ntvOV5GmopyCCd5o0KhzpvNGKGLcJgh7sYAZziz5SW5auUBAwbsfK8sMD6I6SdFEvlMKRDBCceJloCg7pgLzdYgeOg8gZrS2WFm75hu7EdIcCDDP15OfxB22THUVCDf/5RLXwIpi9Ech5d9GEHJCLfNf5az+lcC9BSwWgKnMGRv2H8jgbjSfHDT8L7cPztUkgy+HoEkpYVZD92DqyaP6ixy6tenHgJEMGZ2lvR1zXKelx2ZwL4asiw3oBbt2EdAvWxggSinAItxz6dACi1fktsup2jxqSPnwpeJncIWS4NBudPJ1ddDcNp4B+QX8MS9AE/l9hz9O6NpGbQI1C2/Tjs41XCMRv3lJpi81pbJMXsNbf648D3Acl87iqYHWdLW+5jKgrAXtywv+mKvvX/BDBTLZs7IKQp9k30r5ngZsfr2l8323SMp8+jTdCzzjcsBHrCJo/CwONt2cDfKdIrnzggqDtZ6cSSt2dYGBalmBxbQuTtcNrw0CaSffBgfDZYkFOiKFJEuPOFVOIewCwRQAXjJEqPNjcfzRFjZX3Gs9D+ivlTnWuFj0l8QUNtTif9e9Sf81ZUbFtj2X1E3Zk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(5023799004)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZDNidHdqZ0dDWkh0WFZGRTlYNUllbWFvampTT1l1VlFaTTZqNHlDUWZGalFo?=
 =?utf-8?B?SERlL3kzclpNSGJEbzE4UEs1Zlp6V0VkYTh5STBLOHF0RDdRVTc4aWhvMm8y?=
 =?utf-8?B?aG43SWNQWm1DZ21zaTNFVUJjTllRL2dEMDA0N3pSZlZpSXJ1WTN0R2Q5T0p4?=
 =?utf-8?B?cURBVDQraVRxdGdHUTE2dGJkZTBjam55b3B2ckw1U0xUQTd5V0ZSR1VhUVQ4?=
 =?utf-8?B?OWExY0ZhSlcrbFE3akFiSmtFN01GUGYyVWZRTytWZDdaQlpIK2ZzdHZ0VnhX?=
 =?utf-8?B?WUhZazFOYy9DSmw4eGdvRHJ4azdYdnRPUWNrbkdYY0wvN3d2Z1pCT1ZuWG5q?=
 =?utf-8?B?SkhFK0FMQ3A2eVk4TEsva0JzQ1N6Zm1uaGNYM3ZUNTFONFo4Y3hLNXB4NHN3?=
 =?utf-8?B?S1EvNHNjU3VSb0xONUFTS0JKMXNFL2lpaXhjZkIwZGRKejB1bU5FVW1EWDBz?=
 =?utf-8?B?anZPL2diT1p4MGN3c3diM3JiYnM0ajFWbTFJYy9EWi9TTWNzVGtwaGk0Lytk?=
 =?utf-8?B?NldnbG44NmdUNm45NXRRSWVPSFNrMW5Tc0lQZjBSS3M5dVVZNHNoZThRSzU5?=
 =?utf-8?B?TTRLR3ZJSk5SV3hFaTFHUlR6VS9oZFoySjNqK09odUxpamVpU3EzZ2xtYzdq?=
 =?utf-8?B?azVKdXRzbURCdWIzVWxzNTNoaHhSS2ExRHh1UkE3eXpWbXZKSUx2bzhueGZ0?=
 =?utf-8?B?d0lQMnFjamVONGNaZUw5aDBQMlpsd2hNWmoxQVl5VnZSeHdyYXFuSlVHRUVv?=
 =?utf-8?B?UFIrTThLNkE2TFc2UWtmUFR3YVlKbG43VytjRzZGR2lFMkRKbk52MWlHSWRu?=
 =?utf-8?B?QjJtcURMVitWb1BkbmMyWWxBZ0R6RFdYQ2tpQ01kTVZOZHFXd3NacjB6SGor?=
 =?utf-8?B?b3o0MXBub3QrcHBkbjFtYTgzMHRCeHVCbHhHb1djZ3E2YmJZOWF4ZVh0YXVs?=
 =?utf-8?B?WXdpTzV0RjFabS9CVDdCSGZma0ZJeWMvTnRUL05jbnIvaHhSYjE1M3NUNGRH?=
 =?utf-8?B?ZCs5d2lMUmU2ZndEYWJ6UjgxdEkvR2FkOGd2V2J6endvU0lTMmFJcmpFT3RR?=
 =?utf-8?B?b3JYSlBReHhwaUN5M1VsTXpWS0hoRU1NYWk0YTVPUjg2eFBHUHVCZGZhMXZK?=
 =?utf-8?B?ekM4MUhUcmsvR25DWDcrakNNaFh3UDl6NktUd2JnTG1pekZJUDVwcUF3YXRM?=
 =?utf-8?B?dUdJamQyaHR2SUFFeTJmcUplNDVyRnZhMFJ1Z0tmQTVRTjNJMzF3ckNMVUFQ?=
 =?utf-8?B?SURtY1Qza0Z2Ri9GQWE3TWJObGZOQm1GTm5uWTJWYkNYQ2x2ckh4Y2lZYy9u?=
 =?utf-8?B?RGhlZnV2M3ZBL3F4T2VIenFzUFhYQVZJanJ4bWNrZjBzVDRHWGNaVDd4VW9E?=
 =?utf-8?B?QXZCbXVjRU1STW8wNE13Slo1a094RDh6cGpCdTNZWGFEUUtjckcrUkhNbWRW?=
 =?utf-8?B?NVJTL2NaaGFIcGQyR2lHQStEd0xIZDFqa3QxK3FVSUR4RkFXeExWYkovKy9V?=
 =?utf-8?B?YnAzSklZckZiWTRoRHJIWHFjZzIxeWt3QzNPcW45aXJMdk1vRTdlaTZpcU53?=
 =?utf-8?B?L2FFNGROb1h2a0NHMEx6cEFkYllscjRqZkp6djY4cXlJa2NjdTBrSDMreDZC?=
 =?utf-8?B?T2VWc2NJSFNucmdhRzF4UkVUa1pwdnB1Vk1FS3J6bXl1VkdRYXZlMDBYQXRz?=
 =?utf-8?B?TExTcUFPOUo1c2ZRSWhtNlNTeXpEVFRScElmQldWa3BVcUdaRmo1MFRpc2Zz?=
 =?utf-8?B?T2orY3F1S1ZTRDl2ejdtK1Y2ZVZ5TWlLOFVvOU1jV3hsSTZMSXEvdVZ1NUk5?=
 =?utf-8?B?OXF3c24yamNXdThzOVpXYmR2MlBwVW5ycmI1eEFTRGhqVkw1TjdpWUxIN0Rw?=
 =?utf-8?B?OXZzd0UzdjJxV0NyNHlSUUs5aWxmMmlrckQyd2NCV2cvZDVNazMrdVBPS1VV?=
 =?utf-8?B?SCtoRzFQTDdqMWEvd3daNUEyWUpwM0VveDdQYndwczNuamY1dWx5cGgyaHJn?=
 =?utf-8?B?ZzZyUm11RHpCdWhNdDVtd0VFNkdEZjVOaWxTWUM0U2YwMDUrTmQ3SGVnM3da?=
 =?utf-8?B?NEUzckd6d0hheDJxNDloYUszUndsTklMd2xoSW1oWkF5OWVRRTI4RHZLbkY1?=
 =?utf-8?B?SjlBRkl2disxdnBFUndYZG5OaHRQbUM3dUoxNHVVS0w3Y1VFQWRZZDNFV081?=
 =?utf-8?B?ZklwNGl6NXFSWVlxdDM4dWppa1A0dzlEOEgxUnBhS0VsUmlzWC9kbEt1bTJx?=
 =?utf-8?B?TXFraWlha2hyUWhmT21NSkV3UEJHQTJPV3J4QmhiTjFkY3h1NFZXVEFSdEtu?=
 =?utf-8?B?YUhySGVsVlFRbGw5OWw2YXZ4Uk5WRmpkcjlmM0hoVk5ncHlFR2RuZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a2f883e-8869-41fb-9464-08df5ae5a13d
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:57:21.0767 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rf8XzCYNOWUMEXPJ8OKILIvYYZK7eNanoQFiTFXBGli2by8h9L+pJMlXSz1+hENq/HfQ9z10hI+Cdbw0g6nzTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB500340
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 09:27, Abishek Naathan wrote:
> amdgpu_acpi_is_s3_active() is always true for a dGPU, so a dGPU takes
> the S3 suspend path even when the system suspends to idle. That path
> stops the SMU and expects the motherboard to stop sending power to the
> GPU. Desktop platforms often keep the slot powered in s2idle, so the
> GPU stays powered with nothing managing it for the whole sleep. On an
> RX 9070 (SMU 14.0.2) the junction temperature rises roughly 13C over 60s
> and the fan ramps until wake, where the resume then has to reset the
> ASIC ("S3 suspend aborted, resetting...").

What system were you using for this?  Are you getting to HW sleep?  If 
you remove the dGPU do you get to HW sleep?

> 
> Use the runtime PM path for BACO/BAMACO-capable dGPUs in s2idle instead.
> This would suspend the IPs as runtime PM does and enter BACO, which
> keeps the SMU alive to manage the card. This has to happen before in_s3
> is set, as amdgpu_dpm_is_baco_supported() refuses BACO while in_s3.
> Leave BACO and resume the IPs on resume. If entering BACO fails, resume
> the IPs again and fail the suspend.
> 
> Closes: https://github.com/ROCm/TheRock/issues/9344
> Assisted-by: Claude:claude-opus-5-5

You can drop Assisted-by tag, kernel doesn't require anymore.

> Signed-off-by: Abishek Naathan <anaathan@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu.h     |  1 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 43 +++++++++++++++++++++++++
>   2 files changed, 44 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> index 9d7fa1aa6..eff80fa4c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> @@ -907,6 +907,7 @@ struct amdgpu_device {
>   
>   	/* enable runtime pm on the device */
>   	bool                            in_runpm;
> +	bool                            in_s2idle_baco;

This isn't fast path.  So rather than a new state variable can you't 
just look at in_runpm && amdgpu_s2idle_use_baco() to decide?

>   	bool                            has_pr3;
>   
>   	bool                            ucode_sysfs_en;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> index 60d1c194d..d88aa4334 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -2652,10 +2652,23 @@ static void amdgpu_pmops_complete(struct device *dev)
>   	amdgpu_device_complete(dev_get_drvdata(dev));
>   }
>   
> +static bool amdgpu_s2idle_use_baco(struct amdgpu_device *adev)
> +{
> +#if IS_ENABLED(CONFIG_SUSPEND)
> +	return pm_suspend_target_state == PM_SUSPEND_TO_IDLE &&
> +	       !(adev->flags & AMD_IS_APU) &&
> +	       (adev->pm.rpm_mode == AMDGPU_RUNPM_BACO ||
> +		adev->pm.rpm_mode == AMDGPU_RUNPM_BAMACO);
> +#else
> +	return false;
> +#endif
> +}
> +
>   static int amdgpu_pmops_suspend(struct device *dev)
>   {
>   	struct drm_device *drm_dev = dev_get_drvdata(dev);
>   	struct amdgpu_device *adev = drm_to_adev(drm_dev);
> +	int r;
>   
>   #if IS_ENABLED(CONFIG_SUSPEND)
>   	/*
> @@ -2671,6 +2684,27 @@ static int amdgpu_pmops_suspend(struct device *dev)
>   	}
>   #endif
>   
> +	/* dGPU in s2idle: use BACO so the SMU keeps managing the powered GPU */
> +	if (amdgpu_s2idle_use_baco(adev)) {
> +		adev->in_runpm = true;
> +		adev->in_s2idle_baco = true;
> +		r = amdgpu_device_suspend(drm_dev, true);
> +		if (!r) {
> +			r = amdgpu_device_baco_enter(adev);
> +			if (r)
> +				amdgpu_device_resume(drm_dev, true);
> +		}
> +		if (r) {
> +			adev->in_runpm = false;
> +			adev->in_s2idle_baco = false;
> +			return r;
> +		}
> +#if IS_ENABLED(CONFIG_SUSPEND)
> +		adev->last_suspend_state = pm_suspend_target_state;
> +#endif
> +		return 0;
> +	}
> +
>   	if (amdgpu_acpi_is_s0ix_active(adev))
>   		adev->in_s0ix = true;
>   	else if (amdgpu_acpi_is_s3_active(adev))
> @@ -2716,6 +2750,15 @@ static int amdgpu_pmops_resume(struct device *dev)
>   	struct amdgpu_device *adev = drm_to_adev(drm_dev);
>   	int r;
>   
> +	if (adev->in_s2idle_baco) {
> +		r = amdgpu_device_baco_exit(adev);
> +		if (!r)
> +			r = amdgpu_device_resume(drm_dev, true);
> +		adev->in_runpm = false;
> +		adev->in_s2idle_baco = false;
> +		return r;
> +	}
> +
>   	if (!adev->in_s0ix && !adev->in_s3)
>   		return 0;
>   

