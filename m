Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC10606A32F
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 10:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QDZakqVm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D3A310E647;
	Wed,  9 Dec 2026 10:44:26 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013035.outbound.protection.outlook.com
 [40.93.196.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1EA010E689
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 10:44:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UxZWR0sJKe3bxEc4HbJmaJ+eufRocOCP54SyI5vI5plp4lU4vhMRWHMZMPJkHR5GUhspH+ao5OjbWRVVG0k+AQQp7mPgJMMGAOn5CNbA6DG6DwIJsrwwzabEMRqBvD2XGW+6etMwti8RGiInkwdHUqorgtHDrRqnZRNCM+yqWNVyX4arGefgu60zg+pQOA6F61+9w17s85yOye/4HgfcOe1RGxKtqLAWVFNNS4Ds7Ia16vAlNAKpnLy2nhENO4BU6GMGgRFyH9UoXs6+s5PO/YapvSNM53wJGPjZwwiRSwkhOJYtTFFsr5cgLZAqR7WeIDDwLA++NdsQPj+NyQjhpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4uwTUgLB6K+gF1HwrroLBU5P8SBIN7XjKN1gLNFevtU=;
 b=i2T7onL7y6DliBohCPcuLiuwLtC7PxHDxoro/NFjcTGjfVoNycguZ/8rBMWzmBoWdvv+3GU86EjAvf3hAB63Uk3QsIXXkkgqPN6OA63i6aKsM2Q0B1nk7qEKQlgb8bjRmwtNjZEqYsc2po99vGzwHR+O6pf0w8pB0ifw/kSIA5NFVwEYe2RWi9ZHN8SmQZsGeRgZfEYYUem4Gnj7s6YSrlT9Am88nlYjCFYe5LNPok4JGurJJ5PuBuM1HnJCuQJKbOPLqaFuUvqXGWddWV3CgaYG1EH377UXajQMxPhEpDcnjuZuty5CW5Hj9MsIlIUbh5Mtq22juYPQ1nP6mA20/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4uwTUgLB6K+gF1HwrroLBU5P8SBIN7XjKN1gLNFevtU=;
 b=QDZakqVmCt1UxTOMKEcqV194v/afIIRevXnR0t1S2dZ47EMmzSvQz5wv78ltBX8GF967K+p0XlZZ2mRpOrMjYvy3hn2vDte0vtkWb9hunlG8IJVm7FkHBYJvAO3T672VYypwNaFAE9QnBolJ6zNXWd5YgxQ6JjUJ+CjVQGB6Yxc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by SN7PR12MB7883.namprd12.prod.outlook.com (2603:10b6:806:32b::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:44:16 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:44:15 +0000
Message-ID: <09ec55d7-4cde-4e8c-a01d-09dbd3b77e58@amd.com>
Date: Wed, 9 Dec 2026 16:14:10 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: add an apu sysfs file
To: Mario Limonciello <mario.limonciello@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
References: <20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0110.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::10) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|SN7PR12MB7883:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f11cf22-fd8c-46a6-d148-08df55e15ebe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261026121527099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: BlqYQAkqLRtl5VNXDGL8HX0E6v7Nnpz4wL+AMRuvbVrqwwtRMEl3YXEQhye31YgHwWgjb946l8rhuKf2ODxt+SkFQvxxVH5ygyhASoZpx6d0JdjMfIWBby1TD3DzqLRTcEYnHVZfVtSCTK0cSf6lc5JVdu0YNuB2rYn0reeJ/wZe3tujTm29b/e1AXBfvGNUNr6R8RyGXEZ2jSuqf6dZ2nD3tPMZk7Kwd9VQDajVIzh39lQhN5+De2UCl/WanvM0YfOHRRWhD7+60t74dlvJUX3a0nCd+i3B9Br0sQbHR+LI+fXZ/PmIeiOMnFKniG7EHZt8ceNYeItOTLg8yRB/F71stGvB75c61/UUqynKNLGuk5aXrFhET+KKJnNlzie7x0LIVz775fDVjJpCcSSdSSDW0oc5LiB8cbB8ZGyfdgWlGuuJf7kWNxN+P5iXlZnICdEnC3pcuAFqLsK91KIeZYV7jG4ynMZ8+MHyiUYplgpMR/wduQmPcKxfQJddGAflhI3nw+FsrKSMoSF3tLX6RbSFOPaM/FrLj6rbxR+M22zWY2Veoy76lM6cNqJDr8YzwVeVVU/WbvikVwvwJCbXqs3qfx2n4R8KqeQysrIl9qOMEa+iRlENzzsJygwOD8OqDHmHSJlI5gHNu7Ypsx7bzRyvAfvJOuFFEHefDxmJTQU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UlRicWl2Zmd3cHFoUVFTL2lnZTc3TGJ5S1g0c0NuNkRuVTZPaXJRb2ZSVVdk?=
 =?utf-8?B?RGJCOHJSRDJxUEtvQTJ5N1lMNWZHakVGclhVcG1WL0tqUmg0dlcxSmdyYTFI?=
 =?utf-8?B?ekZRa3pOQ2NwbXRIMUQxLzBKZlpUcEtKcURQT3NkNWRKVStrelMxM1RMQkFJ?=
 =?utf-8?B?Ym1uSTRjU3ZNQ3lUMldhdU9JY3crdUFLN2drdUZYU0hwMlVycXZNeExOMjZD?=
 =?utf-8?B?UG5kUTF4RG9ibE04czA1b3N1eTVwVDV6ejJDeDArZlVOU1J6SVFaZ3hHSEd6?=
 =?utf-8?B?QjdzZ2l6VWp5MTlOOTdHVFh4WkYxMHBBdGhlbVJ1SXlsYThpV0M4UFlnT09V?=
 =?utf-8?B?bS82aFJ5dlpON25GRjlHUnd5czI3QkxRZGdoRXAyQURUclVyVUkzazlKak9r?=
 =?utf-8?B?S1BzdGZUalFjY1VEbCtWT25CMm5JTmhkY2RkQmNISGY1T29mSnFvS2QrVEds?=
 =?utf-8?B?TS83NStYNzZrZTgrWW43SUJNMVo1MUtuQWlhUXhrSjZMNDhqWGxnSjZKL3RE?=
 =?utf-8?B?WjhZd2lQVUVUU01WK0tVWFZVR2dTOW9ZTXEvUDZCZzVyMmNKcjhEMlVObjFX?=
 =?utf-8?B?TlR2cDgySXhXM3l6M0dJTVJYRG1EYU42UWtsWlNSMzhWbG0ybXQyWHBCNWUv?=
 =?utf-8?B?TUtrK1c4UVVMNWJRV2RWZnpTaVJpVC9OTjRNWThKWGo3NWVRVytOeDdpUkt1?=
 =?utf-8?B?M3gxM0JsdC9jS3FHT2YvMTlZLzNBcGp4RDZBMisrWFZQZ2pMcHRmcEtacm4z?=
 =?utf-8?B?Z2x6YjgveGFJMjFKTlJBbkVEQXVsTDRJODV5M1pKU0hHcERMWklwRitxSzVK?=
 =?utf-8?B?c0VDNEloaXRIelptZTV5YlcxY1VGVVZuZ2R2WC9jK0NQOWo0eVNlMXRYM3hO?=
 =?utf-8?B?YTJqT1ROUGhHSkFsb2ZxNGlTRmlxSjA4MUZYUUczNFBEK0QyNDFGZjhjdEFC?=
 =?utf-8?B?eTI1d3paRDhpSGxzRHBWYldvMHoyOU9KWXNSYnVGbUhxTnBGU3Fpb0JyR0tp?=
 =?utf-8?B?UFluZk9iMDgvWmF4TUhlcjN6ZkdDVHRZejNCSTc0OGsvREhKOERvZ1g1M1Rx?=
 =?utf-8?B?L25KalVJejRGV0xwU0tIMlUzazFhUjZ4SEhKUEU5ZVc1eEQwallFbWdvb3o1?=
 =?utf-8?B?QnZvSlpEUWtnRDVFaWZKOUpsSWZkSHhhMzVReFZKSHBFRXl0U0FCYUUxMzAw?=
 =?utf-8?B?ZkRtRTRjVnUrK0N0am1TYTVyc0pLeExpN3ErWm80UXBiRlhOYmdqTllXcmt6?=
 =?utf-8?B?cnF0dFd2Y2pKNm9MMHgwQWdScjlYSGtjdEd1TXprZ2tURDBNOWh0ZldRS0tO?=
 =?utf-8?B?blZMaUxldVl6cVAra0laNlpOc051bGVLTTJNOFpSd1g2Rkp3K0w5QWxRK2xD?=
 =?utf-8?B?UUUvRnpVUnNHbkVrS2xFVjhQcW5aMEY3RERxcm80Sldwc29LQ3Rxamg5M1pl?=
 =?utf-8?B?RzBkcUNHdndzWDdmNFJPQWNDTWVnSUxXNzlWdnQrWXZQKzdFTXB2RTM3Vldu?=
 =?utf-8?B?MkliNUw4NXArLzFncDdPY2RHSW9DTXBWeXpzZFdWQXVsZjVabmx2dG9VUDFz?=
 =?utf-8?B?UEVLUTBJQWRBTFV2b2NHRW45WkFLTFRxQmNpdWZLenJOQXgreTZjQlZDM3M3?=
 =?utf-8?B?eVZPYlVKOXpBM1pWakN0MkpCdlhoOG1uM1NhUDBXUUVrTTB5QjBUZU1zV04w?=
 =?utf-8?B?dStzc0NvV0pMdTBQYmI0RTFDVWVxQmxsaTNmUGZLeHprc0Q4RkptRjUzL1ow?=
 =?utf-8?B?OHp3N28rUmh6WUZlRlpoYmhFQXdqckxLcDBSUXZVVXI2SGlnY0tjdWxZbnc4?=
 =?utf-8?B?V3NDVURwYXFrWEp2TStjeTdyd0RUVS9XN2MrRmdhUWJqNTIxcGUyYXhlUnlC?=
 =?utf-8?B?VnpHeWYyTVVoMXBHaE91ejkyZUxRSDFWWU9HbkpNTWlmM2ZrT0hnUmhQT0VL?=
 =?utf-8?B?OXd4ZXY2Q3N5cUhUTFBuMmozdnBCNUZvMzloSEpNanJxTlgyZGN1ekxJMUhi?=
 =?utf-8?B?NDVaTC91dTZiaFZmY29oUzltYmlDK0x1Y0orenRIcmpIYnVFSFJla3d2MTZz?=
 =?utf-8?B?ZTFVekNWTkZPMUc0bDhNeUpUUWVHSE5Ga2dEaWJTbThnWlVOTWZjRnRkd2Zi?=
 =?utf-8?B?RGJMVlE3U0RJUHNBdzRwd2xLejFJL0FDL3VhY05Va3VKbHhzY3NiYit4emQ0?=
 =?utf-8?B?MWkvWjFkbVc3UjAyenhYN3NXWEhFVTNIalR6eDdUSlIvSENKZjFOMDRLNEVp?=
 =?utf-8?B?M0FFSXVCU2dNVkpCNXZBOE92cDNMR3NTYTgwKzh1RkFvMjQ5SzhESHJocHpj?=
 =?utf-8?Q?a2YQwsFtW//md+G0qv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f11cf22-fd8c-46a6-d148-08df55e15ebe
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:44:15.7205 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ijJfZrAVZarp4M+M6cxmKuCi5QMmX8aWAbsGsKK1DJxrKzXLv5tMFkZLg5FxTlNH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7883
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 09-Dec-26 3:38 AM, Mario Limonciello wrote:
> Scripting software currently has no direct way to tell whether an amdgpu
> device is an APU or a dGPU, and has to infer it from heuristics such as
> the presence of other sysfs files or PCI IDs.  Lower level software
> could use an IOCTL.
> 
> Add a read-only apu file that reports 1 for an APU and 0 for a discrete
> GPU, and document it in the amdgpu driver-misc documentation.

An indirect way is - for a discrete board, we keep a board_info 
attribute. That will be missing for APU

https://github.com/torvalds/linux/blob/master/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c#L386

Thanks,
Lijo

> 
> Suggested-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> ---
>   Documentation/gpu/amdgpu/driver-misc.rst   |  6 ++++++
>   drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 26 ++++++++++++++++++++++++++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c    |  1 +
>   4 files changed, 34 insertions(+)
> 
> diff --git a/Documentation/gpu/amdgpu/driver-misc.rst b/Documentation/gpu/amdgpu/driver-misc.rst
> index e1a964c3add2a..b5648d96635f9 100644
> --- a/Documentation/gpu/amdgpu/driver-misc.rst
> +++ b/Documentation/gpu/amdgpu/driver-misc.rst
> @@ -50,6 +50,12 @@ board_info
>   .. kernel-doc:: drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>      :doc: board_info
>   
> +apu
> +---
> +
> +.. kernel-doc:: drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +   :doc: apu
> +
>   GPU Memory Usage Information
>   ============================
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> index 9d7fa1aa63a0b..5c0cae9fa86d0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> @@ -1357,6 +1357,7 @@ int amdgpu_in_reset(struct amdgpu_device *adev);
>   extern const struct attribute_group amdgpu_vram_mgr_attr_group;
>   extern const struct attribute_group amdgpu_gtt_mgr_attr_group;
>   extern const struct attribute_group amdgpu_flash_attr_group;
> +extern const struct attribute_group amdgpu_asic_type_attrs_group;
>   
>   void amdgpu_set_init_level(struct amdgpu_device *adev,
>   			   enum amdgpu_init_lvl_id lvl);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> index 557292ea265f7..e7a9dded71c39 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -372,6 +372,23 @@ static ssize_t amdgpu_device_get_board_info(struct device *dev,
>   
>   static DEVICE_ATTR(board_info, 0444, amdgpu_device_get_board_info, NULL);
>   
> +/**
> + * DOC: apu
> + *
> + * This is a read-only file that indicates whether the GPU is an APU
> + * (integrated GPU sharing system memory) or a discrete GPU. It returns
> + * 1 for an APU and 0 for a discrete GPU.
> + */
> +static ssize_t apu_show(struct device *dev,
> +			   struct device_attribute *attr, char *buf)
> +{
> +	struct drm_device *ddev = dev_get_drvdata(dev);
> +	struct amdgpu_device *adev = drm_to_adev(ddev);
> +
> +	return sysfs_emit(buf, "%d\n", !!(adev->flags & AMD_IS_APU));
> +}
> +static DEVICE_ATTR_RO(apu);
> +
>   static struct attribute *amdgpu_board_attrs[] = {
>   	&dev_attr_board_info.attr,
>   	NULL,
> @@ -395,6 +412,15 @@ static const struct attribute_group amdgpu_board_attrs_group = {
>   	.is_visible = amdgpu_board_attrs_is_visible
>   };
>   
> +static struct attribute *amdgpu_asic_type_attrs[] = {
> +	&dev_attr_apu.attr,
> +	NULL,
> +};
> +
> +const struct attribute_group amdgpu_asic_type_attrs_group = {
> +	.attrs = amdgpu_asic_type_attrs,
> +};
> +
>   /**
>    * DOC: uma/carveout_options
>    *
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> index 60d1c194d8cff..df602b9bbdea8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -3272,6 +3272,7 @@ static const struct attribute_group *amdgpu_sysfs_groups[] = {
>   	&amdgpu_vram_mgr_attr_group,
>   	&amdgpu_gtt_mgr_attr_group,
>   	&amdgpu_flash_attr_group,
> +	&amdgpu_asic_type_attrs_group,
>   	NULL,
>   };
>   
> 
> ---
> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
> change-id: 20261208-amd-staging-drm-next-6015a363c743
> 
> Best regards,
> --
> Mario Limonciello <mario.limonciello@amd.com>

