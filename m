Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6676606A33F
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 05:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ATru0WEn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB2601124F4;
	Thu, 10 Dec 2026 05:28:51 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010053.outbound.protection.outlook.com [52.101.85.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 872FF11243E;
 Thu, 10 Dec 2026 05:28:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vUjf+FJumeQTt7QFsCMjssSRkgrnIVEXqdR8IB90FMHB8jv8SD2Jbu7YakeexVOdNB0nRAEiR0zUC5bIo/wZtjhv1KfzMkBbp2fHvGmE10fviIGOrGUtjAS7QalrHs6FotlSOc0Am9eJorOhGesQYDPloHuNdEuTvB5zieJttKyw+rMZLAlGEx2xtIgir3CDwLZzgUFD8nxFucjqyml16WpQZrF/Jn2XC9FaFaBfYiUuowYgX7FLdeNuHtrS5j4UeEzblKDH6JEqxLgrllny2lk7x0OstWXoAblfJmbItQNegy8P1wGXBcx/5YIPq/y3Qew/o0SF+kkotft83AE3ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pyd7kcfiIJ3ufZK7uMEBfYlW6Xmjxz4zgNzX0WoNOfY=;
 b=S/Bx/7VXmU1VeH0ilcDnsesS9TylEmICtoHYrFuk43z8XpT3uoQq1YbDidvTm2fmTM99PG0XOvvrzuSVckwa7rhUU4/u+w4IzzRmu2uQUsfYVfmkHgQTfVjWFQzg32h4QW0yjww4J6Zv4De9eFrWx3ZUWjfn4aceQ7Gq9TUioBmQP30pDnZstYJP3u/IHBPzuAwDbVOOY7M4uM0mB5I4Q2M5/HepTDr/uoCTdd59bItMK0PbGLlHk01mosFFIDG3gbu5nmX/PIQHdfSSn8jDFGpkw1tzE3UOatNODnQ+wWkpflBu2bSWtt1OgcrRwX4cGw2sgNoGMT7nuZdn+/wIJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pyd7kcfiIJ3ufZK7uMEBfYlW6Xmjxz4zgNzX0WoNOfY=;
 b=ATru0WEnRTwiaYls1CqMI8GhSOvJJQhI37cwGTS2QrYDcLGHsmXIWVa1IdWNgZpaZUEK0MyboT348392Fvz5hNYT/LpgKnOtya72sOQNLRF1Y0tfF5FT2meYTWpB80QSwSpnwJm0iOh2LiN0cXShPnLVr4osKXqeC6tPNg8emGY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by MW6PR12MB8900.namprd12.prod.outlook.com (2603:10b6:303:244::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 05:28:43 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 05:28:42 +0000
Message-ID: <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
Date: Thu, 10 Dec 2026 10:58:32 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
To: Mario Limonciello <mario.limonciello@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0096.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a8::8) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|MW6PR12MB8900:EE_
X-MS-Office365-Filtering-Correlation-Id: 51257535-1baf-4123-ba42-08df567e73f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|921020|10067099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|4143699003|56012099006|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: c+7E+aRnzMGdBhGLF4h2Zzwtrjgy+Ld7OK5ra2545KhVA8/Yww0Im2FGsdr8SD4rUViVJX1KwS9nsh3luXs8CkMgUnyzn/bpfNMMkivLhyXfp7lyXVEcvnQhXeSHy6LLM5QPJho/D6q7LTyXPs5AzmMWaVadCB9kAMg9MwsKPuaoXauPz+XzMMidKiDRDdp1+em2dFdkYTQBCQ0itTbC0RIbKjnQAO3Eh6TodR/PSFcY2IX/UxoVBCOZb3JQPUIg81gidjMPYI8oIgAkYePOV5zktts9F9ipJBknjL07HcG8T43gi4CVxvDwTo4KdY7HundsukSr+xBE7432cbeMRQUILFTHuyiaolLH3CdBtoH5qLxepsYqH2yNeIT7r0rD4TeIeoOPMH1LCrd/b4PagOSFDghtW1tFqUWqPv/L5Vpbgj4UEpjJBIlYkwRL9qECv/RcRke+VqKJKAdQZ1K5SkkdB381XodeUU+lnSO4HR2dWaeZwFR9NF28VXZpwJRmMX+kVkeMb+1gpqLzM0RcFvJ9cLkvs8xzOqwce8q59Na3u/1uZ2hAYF7Ix7La+z+OCneZthbiXv9M54TY4VR/RcahDJleTueU9Z+8jBg+cCFs9KicVLxU0yvqLjl8I7poJPAnC/Jd9OpRRUFSRdFE8gfkjaqyYsc/YuVin5eQGg8bttnOVCNBTfR5JLgCTMrzqqAllra4nW/q/wXCqT0GnA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(4143699003)(56012099006)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K0xxcXY5N2t3VCs0V1FwTnBqa2w0aUlGNDczRi9ZcFcyNkJNQ01xSnhPM0pE?=
 =?utf-8?B?M2tib0pNZHlDTWVUQjNTT1dlb2lhTmRrRWVwK3RxT3ZpMWc5NFVVU0ZKakZi?=
 =?utf-8?B?YTZMRzE3NWVRL2RFRTZrbk95cFEvT0c0azFKNFdoM3MyQzFtSHp1eWNkVkJ5?=
 =?utf-8?B?M0FiZXhXQXJzWkJ3RlpnWndpSjN4OEJXL2xBM0FtVk0yeXlMTFkwT0FmYmxI?=
 =?utf-8?B?VDExbW1LeHJCUmpJYUVXYlBLdHVjSmRDajhjaFd5MDhsOTBaSVJPalpqR1V1?=
 =?utf-8?B?NWdNVnM3VHVOYXpTc3hiSHFoQ0VDTndMdktYT3VqN282N0liL1ltT0dndDVn?=
 =?utf-8?B?UmdqeU9EbXovc3JMWXRYMkZpTGZPdXVSN0FCRTNqc0c3ZnRRZ3Zqb1pDNFd0?=
 =?utf-8?B?U1Vpa0JsZjBZMVJWN3lDd0xUUDdLWkh1YTRKTHk0WkZndHJrN003M2UrTnh6?=
 =?utf-8?B?NG1oWGJCNTBqb2ltQ0dFT2tRVkJQNVB2ZFlWVFdFM0daRDNxajJMSElEbUNs?=
 =?utf-8?B?cmVadGh1QU9XYzBLMUxhSVJwbitzQ3pJazdRa1ZsSkRuQisrR3RSdHlEaTNv?=
 =?utf-8?B?WFExODYzL2tNV0U3UERCaFlzOUlac2hFV042a0ZDM3lLYlRuK2NFKzIya1lL?=
 =?utf-8?B?UEZaZ3F2VVA0emRSWDZzZzhqZlRGNXppRll6UjRiclBZNS84OUlZdkVHdks0?=
 =?utf-8?B?ZURPWGtJbHY2VDhLd1lUTGxPTkpBS3JEUkQ3NTZYcTNRWlZxL0F1ZTRLMXBp?=
 =?utf-8?B?ZC82N2hmL0d2TnJtZUtxdEFNVTJvNXZoK3R5aW9sc2FuOGdvVitES0g0K3pM?=
 =?utf-8?B?M3duTEZHeVF3K3hLYjd2S3FoM25DWHBSdWlCM3RFa3g4QjlGcVVzZ01yR1BK?=
 =?utf-8?B?ZVF2L1pyZkx1b1hYdStkTkJDZ2Erd1FRQzB5M2xQN2FWciswNUVnQmFrNjk0?=
 =?utf-8?B?eWk0MkRFNERac1VNOWs4UkNkRzl4OE9KbjNNTm5FM2Rmc09ESkd0Z2NacXBp?=
 =?utf-8?B?L3RRMUV4dzBtKy9Ma25EdjE2WTFyTkp4YnljY2N5T0Rra29SNjdaTmtQZEQ0?=
 =?utf-8?B?UlprSTZVNklvY2hZTzZEU2JYQ09qRFZ3NTlnNENMUFBIMWJMVitYd05qZzl4?=
 =?utf-8?B?RjNpSmVuWFdlMGF2K2pHaHplU1RmZVkxYmREd2drbjU0MnM3aWpMbHcrWmU5?=
 =?utf-8?B?NWkvQzhUQy9qTEtnOWlzai9ndlpWTGt6MVZ6Y2RhNHp3OWNPNWRSUG9KSDJZ?=
 =?utf-8?B?NXVLMWZNM2hmSEFJcEx5OUw2cGFHTyt0QStUR0h4YUpmeGVPdmlFaHBTV0pB?=
 =?utf-8?B?MTE2T1ZTZTVFZm9nYi81NENMZkRiNHhWdWlKeG91VHA3WkpHQWlWMkdIS09R?=
 =?utf-8?B?NVBDWDQxMkZ1aUVJZHZGNlhKZjRMUjdNcHhCNW9hOUZiUXhHSTErcVBJYjlR?=
 =?utf-8?B?cHpUQ2VQdlI0WWNRaHY2c21SRUxiNC9Cako0WFVXWFRRZjB6OVl3UVRWTk1U?=
 =?utf-8?B?Ym45TllxaTM1cmtlbTV0K1ZJNGdlMzEvdXNZbDRMSU1EclFmUlVpOHhHejVo?=
 =?utf-8?B?WHBqc200ekIzQzk2ajkyTXFOWlFBRkNuUk9WSEJoaElGTG42M1RSY1ZpTGEw?=
 =?utf-8?B?NVNXL3ZDVGJIWXBhNy9remttbnVLTWwyNnEzM242WjBYb296NHh1ZUpZZEp1?=
 =?utf-8?B?OW0zRnRVZ1c5aGplUWg2WGs3VXA1RVdINGJaK2dBaFp1NjZXWm5NNWdaWmhr?=
 =?utf-8?B?eHUyYmNJY21nR1NpTHhXRnV1czBFU25jZUszeURhR3NwR1ozWTNEMGl5clNQ?=
 =?utf-8?B?ZlNWUS91bENVa203V0hBQmcwanhlYk8rY1ExOGRQQTdwTy9uVEdkQkhiQUk0?=
 =?utf-8?B?eXNxdERJb1JDNXljVGFYT1pBSVg2a3dDTnBpOTI2N1k2R0FmL0VOYzl0cFhQ?=
 =?utf-8?B?OW1ZSjBCdFlYSXlCamRGWFI5Tnk0dFNIakNldks1Kzc3QTY1OU5zM0VSZnVG?=
 =?utf-8?B?NTRCU0MreXRqTDdjWld6cGdJaG95eUYvZ1hGcHdNdGRBNmgyWTdOdHVLZ0w3?=
 =?utf-8?B?UFBUNEVzb0E0OEZtMWZMNWhCNFNTZm4rbWNLby9BQlltTC95clkvVUdoSzBx?=
 =?utf-8?B?MDJLbkhTZkxpMndSd1VMcU1jK2tSdmVvV2k5b1ZkN3VYYldKNHl2YWVTcFo1?=
 =?utf-8?B?aFM2c2x6RmQ3Nzd1T0kwRUN1WHZjUmlaSDE0TWhPYm44RUtpbFcyZ1p4VFNk?=
 =?utf-8?B?UTFHWkNhTFhjVld6a3RQck1kY2V0Z3QrL0J0WFNiWkYwdmpDRXN2Ky9ENmlZ?=
 =?utf-8?Q?UigzB0QCG9KEjaQpHE?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51257535-1baf-4123-ba42-08df567e73f1
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:28:42.2832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gPgWsD2AMBllxD0dcIXh3MPUzsMK0a5H0bPl5TnRgPQIfBUyc1DtMDy1gZ1UIGor
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8900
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
> Userspace has no generic way to tell whether a DRM device is a
> discrete or an integrated GPU.  A sysfs file can be read directly by
> scripts and udev rules, while an IOCTL needs a program to open the
> device and issue it.
> 
> Add a gpu_type enum to struct drm_device that drivers can set before
> registering the device, and expose it as a read-only gpu_type file on
> the card and render nodes.  It reads "integrated" or "discrete".
> 
> The file is only present when a driver sets the type, so a driver that
> has not been converted does not report a wrong answer.
> 
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> ---
>   Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
>   drivers/gpu/drm/drm_sysfs.c               | 38 +++++++++++++++++++++++++++++++
>   include/drm/drm_device.h                  | 25 ++++++++++++++++++++
>   3 files changed, 72 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/Documentation/ABI/testing/sysfs-class-drm
> index d23fed5e29a74..fc28b32357293 100644
> --- a/Documentation/ABI/testing/sysfs-class-drm
> +++ b/Documentation/ABI/testing/sysfs-class-drm
> @@ -6,3 +6,12 @@ Description:
>   		used to display the boot sequence.  If a display connected to
>   		the device was used to display the boot sequence the file will
>   		be present and contain "1".
> +
> +What:		/sys/class/drm/.../gpu_type

Can this be made as a generic dev_type?

Thanks,
Lijo

> +Date:		December 2026
> +Contact:	Linux DRI developers <dri-devel@vger.kernel.org>
> +Description:
> +		This file indicates whether the device is an integrated or a
> +		discrete GPU.  It contains "integrated" or "discrete".  The
> +		file is not present if the driver does not report the GPU
> +		type.
> diff --git a/drivers/gpu/drm/drm_sysfs.c b/drivers/gpu/drm/drm_sysfs.c
> index 7b16d32b6ff65..5307c251981ba 100644
> --- a/drivers/gpu/drm/drm_sysfs.c
> +++ b/drivers/gpu/drm/drm_sysfs.c
> @@ -543,8 +543,46 @@ static const struct attribute_group display_attr_group = {
>   	.is_visible = boot_display_visible,
>   };
>   
> +static ssize_t gpu_type_show(struct device *dev, struct device_attribute *attr,
> +			     char *buf)
> +{
> +	struct drm_minor *minor = dev_get_drvdata(dev);
> +
> +	switch (minor->dev->gpu_type) {
> +	case DRM_GPU_INTEGRATED:
> +		return sysfs_emit(buf, "integrated\n");
> +	case DRM_GPU_DISCRETE:
> +		return sysfs_emit(buf, "discrete\n");
> +	default:
> +		return -ENODEV;
> +	}
> +}
> +static DEVICE_ATTR_RO(gpu_type);
> +
> +static struct attribute *gpu_type_attrs[] = {
> +	&dev_attr_gpu_type.attr,
> +	NULL
> +};
> +
> +static umode_t gpu_type_visible(struct kobject *kobj, struct attribute *a,
> +				int n)
> +{
> +	struct drm_minor *minor = dev_get_drvdata(kobj_to_dev(kobj));
> +
> +	if (minor->dev->gpu_type == DRM_GPU_UNKNOWN)
> +		return 0;
> +
> +	return a->mode;
> +}
> +
> +static const struct attribute_group gpu_type_attr_group = {
> +	.attrs = gpu_type_attrs,
> +	.is_visible = gpu_type_visible,
> +};
> +
>   static const struct attribute_group *card_dev_groups[] = {
>   	&display_attr_group,
> +	&gpu_type_attr_group,
>   	NULL
>   };
>   
> diff --git a/include/drm/drm_device.h b/include/drm/drm_device.h
> index 75f030d027ee4..bae2acfd51d4f 100644
> --- a/include/drm/drm_device.h
> +++ b/include/drm/drm_device.h
> @@ -67,6 +67,21 @@ enum switch_power_state {
>   	DRM_SWITCH_POWER_DYNAMIC_OFF = 3,
>   };
>   
> +/**
> + * enum drm_gpu_type - kind of GPU a &drm_device drives
> + */
> +enum drm_gpu_type {
> +	/** @DRM_GPU_UNKNOWN: The driver does not report the GPU type. */
> +	DRM_GPU_UNKNOWN = 0,
> +	/**
> +	 * @DRM_GPU_INTEGRATED: An integrated GPU, for example an APU or SoC
> +	 * GPU sharing system memory.
> +	 */
> +	DRM_GPU_INTEGRATED,
> +	/** @DRM_GPU_DISCRETE: A discrete GPU. */
> +	DRM_GPU_DISCRETE,
> +};
> +
>   /**
>    * struct drm_device - DRM device structure
>    *
> @@ -105,6 +120,16 @@ struct drm_device {
>   	 */
>   	struct device *dma_dev;
>   
> +	/**
> +	 * @gpu_type:
> +	 *
> +	 * Whether the device is a discrete or an integrated GPU. Drivers that
> +	 * know should set this before calling drm_dev_register(). It is
> +	 * exposed to userspace through the "gpu_type" sysfs attribute, which
> +	 * is hidden while this is %DRM_GPU_UNKNOWN.
> +	 */
> +	enum drm_gpu_type gpu_type;
> +
>   	/**
>   	 * @managed:
>   	 *
> 

