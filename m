Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F1D606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 14:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MDuzdDdU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53CCC10E194;
	Mon, 21 Dec 2026 14:46:36 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010020.outbound.protection.outlook.com [52.101.85.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B598C10E194
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:46:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I7it6mh+PpUmrt5oXbtUzBffjOP09924K1vsL1+JpYvCrtocEIyEDZuyvV/x536nwGcnFArkyTDtCYO046TEd4qpIXWU+L1GDXQK/T1nv+V7lOyUugT9vx/rk7aCwnAAFX4qr0jrqO/v6Gxivel1rXR32lQjVpMLhiWinJjBSnWlThiGpSL7kszWpzadaJ6PQMqZGda0MKBsHV/vzlM8l7WzLGsC7OBxblU8fftQnZ70ImHnsSUVRnANwNvSRCfY2myeylz5wuUPfyAG2ohsnzlrK8mYBsSnQpgitmZS2C8eKe7wPwRz2kimazuJiZNC8bubfwYN4KXkC+eK2KJNkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5e41V9+iq+w9TbeX85vbmEcllY63MFyClPBRSB9BLhQ=;
 b=upJ6BaJAazhpUfh9lkqiuN7k/C8DOahm1W0pNQa3buznR4eIOS6p7G4oBtd5syif5IIctq+uDkS1UqSMacRre1KzrREIzCAkUMpHeq6HAZyu4ynqPXX6REKDuoFZrsbsvbROx3mW/NCZg71sv9jaQVNnPIOWj1U3v9hdhNpjSFqSWOSMzEB98QfMgCguaWJIzhVOejjAksOq+Fvr7qVne8/0gVfIx9twZ1qCSU8UWQ6Vw93luLZnlo+OqGymNgOupLxidfolVcnZ8KXSI9KEiOn6t2ASGv5znZxIPxj9icUR51tPDl0EzQ6jkxaZS0UuDqUEY9CKiCfmOMM4jFumyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5e41V9+iq+w9TbeX85vbmEcllY63MFyClPBRSB9BLhQ=;
 b=MDuzdDdUwvzObTbAKGhamxDqeHEOHwvoSDYgaWeNA/j9gZWEOj4dGqBQZa8qx0pymqvbYNik1JWorbTwgZvu13QeWd69txQvx98AFkoLC1NyboQ44lQubLHVUMQP1ya+ZTGc3jZw41PZjD+PDnsqMwxGRC/AWz4+K4dyYcwkl+Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by DS0PR12MB6437.namprd12.prod.outlook.com (2603:10b6:8:cb::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 14:46:23 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 14:46:22 +0000
Content-Type: multipart/alternative;
 boundary="------------D0bVFTsuDX8kBjmjGiPPJcFA"
Message-ID: <af330b2d-a1af-47fb-8e5b-79cd538a08ac@amd.com>
Date: Mon, 21 Dec 2026 09:46:21 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 2/3] drm/amdkfd: Do not migrate partial THP memory at
 CPU/GPU page fault handler
To: "Xiaogang.Chen" <xiaogang.chen@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261218164255.234115-1-xiaogang.chen@amd.com>
 <20261218164255.234115-3-xiaogang.chen@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261218164255.234115-3-xiaogang.chen@amd.com>
X-ClientProxiedBy: YQ1P288CA0019.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::24) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|DS0PR12MB6437:EE_
X-MS-Office365-Filtering-Correlation-Id: 7728850d-0b3f-4163-efa8-08df5f712e5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261009223027099003|261022105027099003|261102130727099003|261022075727099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|56012099006|4143699003|11063799006|8096899003;
X-Microsoft-Antispam-Message-Info: ha+qvJbfja7Kzhq6g7/WmrfsCwwhYjawHjqI/0Hwl2c4yaX4lgAR959TB2wr7XAHKOrlblWd3lDW4+QtG/ZCFwCvOcJABuAoRHISmsYlrgrnkk1HfaVd33XhefhpP45SRyqMdG429HPpFtXsQG8PDLChGRZ27WbGN91Bk99q62qJSKa1Zf/maZHL/XVwq8SKzb70itx50aRfn/hOZvNOV99dxRsOyTuoSt2Ow7WzPxA6BvNCzo2FHEElfXd4BgAx5cKzsGSRkGfsDxsu25LseYg7hREdRGGedlG88KDKFUw5lCDEw1zjAr99mig2b3VsQVhSrmxQFfHxlAAt9tLkDvAksyoBzibsqmpsOBCez/ugJquJ0io6pw6jTsuryPxgUnEf/MH76dFbn1y7x4KWuYB1c5QmugwvvUZancTIMdjwcw2JFyefQdvQZxxv+3sgHv0lwoX0WQeZhKbXuSAZjvANuTlMpMa1nrWam8C1EEHDMZr0tUxvtJ8nTTA9UXULbDyo/eeLqKw1IpX0u5TgPFsCYu5PDndeWtAa9Ml+VYDQ+yqk4mYDKRc35x2wG7bPKgD5Ywzgz3A/26FZ3CxBJWECg1O6tG8i4NeJqZmLq79l9V1OD0vzQBO8eX7L1Szo2kwMyQxNX8zIk7kDGErVWIsJJ1AUH0r8Xi8oATUXC/Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102130727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(4143699003)(11063799006)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aEp1VHF0cVZqdjhkbzJYdXNBV0YrMmNwNzhyUlE2ZmZycnFyOWFtTjhqczh3?=
 =?utf-8?B?czFEdExvWThVb3k3NEJ1cGhFZVgxV1hGZUcxcnZSZ01IOHVYMTlWSE5vRjhF?=
 =?utf-8?B?dHp3bHllTHdhZStkVjRnNjBKRnhPZWg1aG9rU3lpVVFQejBXK09veVZjV2t0?=
 =?utf-8?B?dzJJVnhxYzkrdE1xZm01UlVuS0RJeVRob2VVcjNxRTBTblJqNUQzVW45Y3Nh?=
 =?utf-8?B?VGF2a2RlVkNGK0t2bUxXT1dpc1ZTK1QvZ0duOU1mVHJac3FYNFY3dC9DakJ6?=
 =?utf-8?B?V1Z4Q3BlYUYreFptUVNPYVk4QTNoTld2dHpwaHB5cmtNQUxjLy9ncEh3UXJL?=
 =?utf-8?B?T3BDeVg1MEQxY0FRTi9ibC9ubmx5czNhRnFQejBRR1c0WVdXL0M2VWR0ZWJH?=
 =?utf-8?B?dWo5MkU2VVhtWnJuQUZnOEV0NlNFL0NjTEo1anBnR3l6dUdUUHQwT0VGRllt?=
 =?utf-8?B?Y2dFUHhlWXhRN2M3eTRreGpqWVBIdDNnUzBsUk96YlVMbjdHb25kL0Z1NDlJ?=
 =?utf-8?B?UFZqVGVFZmVVV29kOHZSV0RzUGhKRkZWeTN1OGdWSWZSMVNwb0ZrdndidVhp?=
 =?utf-8?B?SmsyTkFpTDZuYW10NmZFZUt6ZlpPZEJJelh5TE9BdmpSTWFvY3h3TmtUcWl1?=
 =?utf-8?B?bDAwRUY4VXRtMmp5MjREMnBOeG5tQ3hyeVB0QnlYYldxaWJtVEtoRmF6MUxL?=
 =?utf-8?B?NSthaXlvME5OL1kza25HK0U2bGJkdG9jdHdEU3Z4OXN4Uk5IZEJCaS9OaUNY?=
 =?utf-8?B?eGg5Ny9OYVdlMnJMWkZVMmtpekg0QzNLYnhFWnNhaHhNc0pBdndpVUZrTFNJ?=
 =?utf-8?B?NWJPWHRLME1aVjVkQlRXUC9iODVxQ2Zndlk1dVJKQXNvemRhYTJNYW41b2JE?=
 =?utf-8?B?NVFSbWtFbDlKWXhiTlU3Q1FoSXpGRmF3Znh0cGJQT2tQU2tocGlPd2dMd3JE?=
 =?utf-8?B?emxnV0lhaUVaVlF4VklHaHVMUEpMNXJCdTJMOUpZYUJLWUxES0hOWkNueXBR?=
 =?utf-8?B?aFNybWFTTFFCZllYcjUxYjVkRUNObU9mSVhEMWFCMUVUTFB5a2NWalNzc1ln?=
 =?utf-8?B?N1NremVNRFpNWndJaGd4YXlONEhKZlo1L0hNYmZJN2E3ZmIwU1FZRWVFZTFJ?=
 =?utf-8?B?RXdBSjBCMjdqNjVLL0JEc1lxMENaSFV6R3ZkTEx5WlFmd3NlcllwcEs0VDJ1?=
 =?utf-8?B?K0hNY245SmpVM1psTm9RaFlpL2F5a0hqZlJ4QldCc0ozNUZjemh3ZDFNQmNE?=
 =?utf-8?B?bU5EeDhuc0xBM1RKRUFtanV4SElMektsb29GZFBpMVV4OFJHa1pJT3A3QnFX?=
 =?utf-8?B?ZWZrYnpKeGY3Ujk5NlFNZXEvT2xZcEZyOXRKUDFEMU80TWlpWmJHQ2J1U3Zh?=
 =?utf-8?B?d05pcmNTNVZaN1k0YmpkbzJJQWlNYkNmTmZjZGdOdjZudUdEcG9wRHlWK3dD?=
 =?utf-8?B?ZW9EZmQrTUNUeEU1VU9JUTJoYTl4d3ZRMEo5UVQvL1lWS3FLakFnamR4UXRs?=
 =?utf-8?B?UGJYNUxwNUowSTE1b3o2MGdWbmk1K1JSWVB6djVaWkZrbGt2R09ZQlgvaFBh?=
 =?utf-8?B?ZjJheUVkNFlWbkFrTDFqMXJ2dW5VNzhRSnJRbnBERkw3QkZFRFp1NVovdlk5?=
 =?utf-8?B?bmluOHpPalh6eEZkOEtCREJOVThXYllzZU5wbnhWSWVIZUlub0hSV05vMEhL?=
 =?utf-8?B?elF0Nkt3Sy9XUW5DU2htNVMrRlNybjgyVXJlbVdHVmtjRzJkUWplWTd5LzRP?=
 =?utf-8?B?amh4SXM1Nk1UOW5nN3AvWDVnR0pPUEcrdUVtYzBaZkFOZlA5d2Jjc3I2cTdE?=
 =?utf-8?B?STlXbHNyakhmODc1OEx3RFo5SEZIUTI3WHRQK0c4N3lBeGl5eGYvSnVQcE5F?=
 =?utf-8?B?QnFqeTc2WjJ1K3RiMEhGcCthaU9DUjhEdUlGN1o4a2h5NURiSVZraU84NUdB?=
 =?utf-8?B?bzgvUGtlcHJLMXB0aXFraGNPL042Z00wN21jWk1QaGhPOS81T05PTW13aWxB?=
 =?utf-8?B?MFRkK0VOejBDcFdWMVFLUFFadTlQSyt6bHV3M2xTQkdjb2RVaTBicWprRC9v?=
 =?utf-8?B?eUxvMi9XTWtYdXRNK3lWbHN3ZGhYeWhnK1BDL1dmaGV5My9RU1ZmZmhRY2Jz?=
 =?utf-8?B?RXNMbzk1SFUrMkVuZ3NMSS9VejJ4a2xLSlQrK2RXd1NaNlpmNG1XaC8zQzBT?=
 =?utf-8?B?MERmQjFVMkZ6V1BJWS91dTZjMUV4TC9ldW9uTExyUmVyZkx2NFl3TFNJTVNi?=
 =?utf-8?B?M2JyRlFxNk5VTGF0ellHTkswUVRIa0JqZXV1ZGpTc2VmVEtmWDRaY290OVBn?=
 =?utf-8?Q?AqW9uhW/pU2P5qY1Cw?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7728850d-0b3f-4163-efa8-08df5f712e5b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:46:22.7135 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T7jwlom+5wtFW5Uuyuo+KlvsAGfmrMUbjabL/FhgnmFtIHxCLy/CkzCSkv37Z6Zd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6437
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------D0bVFTsuDX8kBjmjGiPPJcFA
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026-12-18 11:42, Xiaogang.Chen wrote:
> From: Xiaogang Chen<xiaogang.chen@amd.com>
>
> After support device THP the page fault(either CPU or GPU) address can point
> to THP(device or anonymous THP).
>
> If the correspondent svm prange covers the whole compound folio migrate at
> folio order so HMM can collect MIGRATE_PFN_COMPOUND.
>
> Do not migrate partial THP memory. If do HMM will split THP folio. If the
> compound folio has extra ref/pin the split will fail, then skip migration,
> leave without page restore, then cpu/gpu keep retrying.
>
> If the prange was split and no longer covers the PMD, do not call
> split_folio(): it is not exported to modules. Walk only this prange and let
> migrate_vma_setup() split the PMD inside mm.
>
> If the fault address has PTE mapping memory use prange->granularity to decide
> migration size.
>
> Signed-off-by: Xiaogang Chen<xiaogang.chen@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 41 ++++++++++-
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c     | 86 +++++++++++++++++++++++-
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.h     | 12 ++++
>   3 files changed, 135 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> index 09e5eba94ed2..bc4c74651129 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> @@ -1083,9 +1083,12 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
>   	struct svm_range *prange;
>   	struct kfd_process *p;
>   	struct mm_struct *mm;
> +	struct folio *folio;
> +	unsigned int order;
>   	int r = 0;
>   
> -	svm_bo = vmf->page->zone_device_data;
> +	folio = page_folio(vmf->page);
> +	svm_bo = folio_zone_device_data(folio);
>   	if (!svm_bo) {
>   		pr_debug("failed get device page at addr 0x%lx\n", addr);
>   		return VM_FAULT_SIGBUS;
> @@ -1128,8 +1131,40 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
>   	if (!prange->actual_loc)
>   		goto out_unlock_prange;
>   
> -	/* Align migration range start and size to granularity size */
> -	size = 1UL << prange->granularity;
> +	order = folio_order(folio);
> +
> +	/*
> +	 * A PMD device-private fault always passes the folio head in
> +	 * vmf->page. If this prange still covers the whole folio, migrate
> +	 * at folio order so HMM can collect MIGRATE_PFN_COMPOUND.
> +	 *
> +	 * Do not want migrate partial THP device memory. If do HMM will split
> +	 * THP folio. If the compound folio has extra ref/pin the split will fail,
> +	 * then skip migration, leave without page restore, then cpu keep retry.
> +	 *
> +	 * If the prange was split and no longer covers the PMD, do not call
> +	 * split_folio() here: it is not exported to modules. Walk only this
> +	 * prange and let migrate_vma_setup() split the PMD inside mm.
> +	 *
> +	 * If the fault address has PTE mapping device-private memory use
> +	 * prange->granularity to decide migration size.
> +	 */
> +	if (order && !vmf->pte) {
> +		unsigned long folio_start = ALIGN_DOWN(addr, 1UL << order);
> +		unsigned long folio_last = folio_start + (1UL << order) - 1;
> +
> +		if (prange->start > folio_start || prange->last < folio_last) {
> +			pr_debug("partial prange on device THP svms 0x%p prange [0x%lx 0x%lx] folio [0x%lx 0x%lx]\n",
> +				 prange->svms, prange->start, prange->last,
> +				 folio_start, folio_last);
> +			size = 1UL << prange->granularity;
> +		} else {
> +			size = 1UL << max(prange->granularity, order);
> +		}
> +	} else {
> +		size = 1UL << prange->granularity;
> +	}
> +
>   	start = max(ALIGN_DOWN(addr, size), prange->start);
>   	last = min(ALIGN(addr + 1, size) - 1, prange->last);
>   
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> index fc1ac33d6c4e..9f29df19299b 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -39,6 +39,8 @@
>   #include "kfd_svm.h"
>   #include "kfd_migrate.h"
>   #include "kfd_smi_events.h"
> +#include <linux/mm.h>
> +#include <linux/leafops.h>
>   
>   #ifdef dev_fmt
>   #undef dev_fmt
> @@ -3185,6 +3187,57 @@ svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
>   	return (vma->vm_flags & requested) == requested;
>   }
>   
> +/*
> + * svm_range_cpu_huge_folio_order - folio order of a PMD-mapped CPU mapping
> + * @vma: VMA covering @va
> + * @va: CPU virtual address of the GPU retry fault
> + *
> + * GPU retry faults have no vmf->page. Walk to the PMD (mmap read lock is
> + * already held) and report whether that mapping is a huge PMD: anonymous
> + * THP or a device-private huge PMD. PTE-mapped pages return 0 so the caller
> + * keeps prange->granularity, matching svm_migrate_to_ram() which only
> + * expands on !vmf->pte.
> + *
> + * The PMD is read without the PMD lock and without a folio reference, so
> + * the folio behind it may be split, freed or reused concurrently (e.g. by
> + * MADV_DONTNEED, deferred split or migration, none of which need the mmap
> + * write lock). Do not dereference it: a huge PMD maps exactly one
> + * PMD_ORDER folio, so return that order directly. The result is only
> + * a sizing hint; migrate_vma_setup() re-checks the PMD under its lock.
> + *
> + * Return: PMD_ORDER, or 0 if the PMD is not a huge mapping
> + */
> +static unsigned int
> +svm_range_cpu_huge_folio_order(struct vm_area_struct *vma, unsigned long va)
> +{
> +	struct mm_struct *mm = vma->vm_mm;
> +	pgd_t *pgd;
> +	p4d_t *p4d;
> +	pud_t *pud;
> +	pmd_t *pmdp;
> +	pmd_t pmd;
> +
> +	pgd = pgd_offset(mm, va);
> +	if (pgd_none(*pgd) || unlikely(pgd_bad(*pgd)))
> +		return 0;
> +
> +	p4d = p4d_offset(pgd, va);
> +	if (p4d_none(*p4d) || unlikely(p4d_bad(*p4d)))
> +		return 0;
> +
> +	pud = pud_offset(p4d, va);
> +	if (pud_none(*pud) || unlikely(pud_bad(*pud)))
> +		return 0;
> +
> +	pmdp = pmd_offset(pud, va);
> +	pmd = pmdp_get_lockless(pmdp);
> +
> +	if (pmd_trans_huge(pmd) || pmd_is_device_private_entry(pmd))
> +		return PMD_ORDER;
> +
> +	return 0;
> +}
> +
I would prefer not to open-code a CPU page table walk in the GPU retry 
fault handler. migrate_vma_setup() already walks the page tables and 
determines whether each mapping is eligible for compound migration.

The default SVM granularity is already 9 (2 MB with 4 KB pages), which 
should cover the common THP migration case. If userspace explicitly 
requests a smaller granularity, I think we should respect that setting 
and let migrate_vma_setup() handle splitting the THP when necessary.

I would suggest dropping svm_range_cpu_huge_folio_order() and the 
corresponding changes in svm_range_restore_pages() below. This would 
also eliminate the need for svm_is_private_zone() and stub.

Keep the CPU fault handling changes, since vmf->page is already 
available there and we can determine the folio order without an 
additional page table walk.

Regards,
Philip

>   int
>   svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
>   			uint32_t vmid, uint32_t node_id,
> @@ -3354,8 +3407,39 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
>   	kfd_smi_event_page_fault_start(node, p->lead_thread, addr,
>   				       write_fault, timestamp);
>   
> -	/* Align migration range start and size to granularity size */
> +	/*
> +	 * Same policy as svm_migrate_to_ram(): if the CPU maps a device or
> +	 * anonymous THP at this address and this prange still covers the
> +	 * whole folio, migrate at folio order so HMM can collect
> +	 * MIGRATE_PFN_COMPOUND. A split prange that not convers the THP keeps
> +	 * using granularity. migrate_vma_setup() splits the PMD inside mm.
> +	 *
> +	 * GPU faults have no vmf->page, so inspect the PMD.
> +	 *
> +	 * If the fault address has PTE mapping use prange->granularity to decide
> +	 * migration size.
> +	 *
> +	 */
>   	size = 1UL << prange->granularity;
> +	if (thp_migration_supported() && svm_is_private_zone(adev)) {
> +		unsigned int order;
> +
> +		order = svm_range_cpu_huge_folio_order(vma, addr << PAGE_SHIFT);
> +		if (order) {
> +			unsigned long folio_start = ALIGN_DOWN(addr, 1UL << order);
> +			unsigned long folio_last = folio_start + (1UL << order) - 1;
> +
> +			if (prange->start > folio_start ||
> +			    prange->last < folio_last) {
> +				pr_debug("partial prange on CPU THP svms 0x%p prange [0x%lx 0x%lx] folio [0x%lx 0x%lx]\n",
> +					 svms, prange->start, prange->last,
> +					 folio_start, folio_last);
> +			} else {
> +				size = 1UL << max_t(unsigned int,
> +						    prange->granularity, order);
> +			}
> +		}
> +	}
>   	start = max_t(unsigned long, ALIGN_DOWN(addr, size), prange->start);
>   	last = min_t(unsigned long, ALIGN(addr + 1, size) - 1, prange->last);
>   	if (prange->actual_loc != 0 || best_loc != 0) {
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
> index bc0edf1bb819..90d694f86ba1 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
> @@ -218,6 +218,13 @@ void svm_range_bo_unref_async(struct svm_range_bo *svm_bo);
>   
>   void svm_range_set_max_pages(struct amdgpu_device *adev);
>   int svm_range_switch_xnack_reserve_mem(struct kfd_process *p, bool xnack_enabled);
> +/* check adev has device private zone memory */
> +static inline bool svm_is_private_zone(struct amdgpu_device *adev)
> +{
> +	struct amdgpu_kfd_dev *kfddev = &adev->kfd;
> +
> +	return (kfddev->pgmap.type == MEMORY_DEVICE_PRIVATE);
> +}
>   
>   #else
>   
> @@ -281,6 +288,11 @@ static inline void svm_range_set_max_pages(struct amdgpu_device *adev)
>   {
>   }
>   
> +static inline bool svm_is_private_zone(struct amdgpu_device *adev)
> +{
> +	return false;
> +}
> +
>   #define KFD_IS_SVM_API_SUPPORTED(dev) false
>   
>   #endif /* IS_ENABLED(CONFIG_HSA_AMD_SVM) */

--------------D0bVFTsuDX8kBjmjGiPPJcFA
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-18 11:42, Xiaogang.Chen
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261218164255.234115-3-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">From: Xiaogang Chen <a class="moz-txt-link-rfc2396E" href="mailto:xiaogang.chen@amd.com">&lt;xiaogang.chen@amd.com&gt;</a>

After support device THP the page fault(either CPU or GPU) address can point
to THP(device or anonymous THP).

If the correspondent svm prange covers the whole compound folio migrate at
folio order so HMM can collect MIGRATE_PFN_COMPOUND.

Do not migrate partial THP memory. If do HMM will split THP folio. If the
compound folio has extra ref/pin the split will fail, then skip migration,
leave without page restore, then cpu/gpu keep retrying.

If the prange was split and no longer covers the PMD, do not call
split_folio(): it is not exported to modules. Walk only this prange and let
migrate_vma_setup() split the PMD inside mm.

If the fault address has PTE mapping memory use prange-&gt;granularity to decide
migration size.

Signed-off-by: Xiaogang Chen <a class="moz-txt-link-rfc2396E" href="mailto:xiaogang.chen@amd.com">&lt;xiaogang.chen@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 41 ++++++++++-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c     | 86 +++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h     | 12 ++++
 3 files changed, 135 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 09e5eba94ed2..bc4c74651129 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -1083,9 +1083,12 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
 	struct svm_range *prange;
 	struct kfd_process *p;
 	struct mm_struct *mm;
+	struct folio *folio;
+	unsigned int order;
 	int r = 0;
 
-	svm_bo = vmf-&gt;page-&gt;zone_device_data;
+	folio = page_folio(vmf-&gt;page);
+	svm_bo = folio_zone_device_data(folio);
 	if (!svm_bo) {
 		pr_debug(&quot;failed get device page at addr 0x%lx\n&quot;, addr);
 		return VM_FAULT_SIGBUS;
@@ -1128,8 +1131,40 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
 	if (!prange-&gt;actual_loc)
 		goto out_unlock_prange;
 
-	/* Align migration range start and size to granularity size */
-	size = 1UL &lt;&lt; prange-&gt;granularity;
+	order = folio_order(folio);
+
+	/*
+	 * A PMD device-private fault always passes the folio head in
+	 * vmf-&gt;page. If this prange still covers the whole folio, migrate
+	 * at folio order so HMM can collect MIGRATE_PFN_COMPOUND.
+	 *
+	 * Do not want migrate partial THP device memory. If do HMM will split
+	 * THP folio. If the compound folio has extra ref/pin the split will fail,
+	 * then skip migration, leave without page restore, then cpu keep retry.
+	 *
+	 * If the prange was split and no longer covers the PMD, do not call
+	 * split_folio() here: it is not exported to modules. Walk only this
+	 * prange and let migrate_vma_setup() split the PMD inside mm.
+	 *
+	 * If the fault address has PTE mapping device-private memory use
+	 * prange-&gt;granularity to decide migration size.
+	 */
+	if (order &amp;&amp; !vmf-&gt;pte) {
+		unsigned long folio_start = ALIGN_DOWN(addr, 1UL &lt;&lt; order);
+		unsigned long folio_last = folio_start + (1UL &lt;&lt; order) - 1;
+
+		if (prange-&gt;start &gt; folio_start || prange-&gt;last &lt; folio_last) {
+			pr_debug(&quot;partial prange on device THP svms 0x%p prange [0x%lx 0x%lx] folio [0x%lx 0x%lx]\n&quot;,
+				 prange-&gt;svms, prange-&gt;start, prange-&gt;last,
+				 folio_start, folio_last);
+			size = 1UL &lt;&lt; prange-&gt;granularity;
+		} else {
+			size = 1UL &lt;&lt; max(prange-&gt;granularity, order);
+		}
+	} else {
+		size = 1UL &lt;&lt; prange-&gt;granularity;
+	}
+
 	start = max(ALIGN_DOWN(addr, size), prange-&gt;start);
 	last = min(ALIGN(addr + 1, size) - 1, prange-&gt;last);
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index fc1ac33d6c4e..9f29df19299b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -39,6 +39,8 @@
 #include &quot;kfd_svm.h&quot;
 #include &quot;kfd_migrate.h&quot;
 #include &quot;kfd_smi_events.h&quot;
+#include &lt;linux/mm.h&gt;
+#include &lt;linux/leafops.h&gt;
 
 #ifdef dev_fmt
 #undef dev_fmt
@@ -3185,6 +3187,57 @@ svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
 	return (vma-&gt;vm_flags &amp; requested) == requested;
 }
 
+/*
+ * svm_range_cpu_huge_folio_order - folio order of a PMD-mapped CPU mapping
+ * @vma: VMA covering @va
+ * @va: CPU virtual address of the GPU retry fault
+ *
+ * GPU retry faults have no vmf-&gt;page. Walk to the PMD (mmap read lock is
+ * already held) and report whether that mapping is a huge PMD: anonymous
+ * THP or a device-private huge PMD. PTE-mapped pages return 0 so the caller
+ * keeps prange-&gt;granularity, matching svm_migrate_to_ram() which only
+ * expands on !vmf-&gt;pte.
+ *
+ * The PMD is read without the PMD lock and without a folio reference, so
+ * the folio behind it may be split, freed or reused concurrently (e.g. by
+ * MADV_DONTNEED, deferred split or migration, none of which need the mmap
+ * write lock). Do not dereference it: a huge PMD maps exactly one
+ * PMD_ORDER folio, so return that order directly. The result is only
+ * a sizing hint; migrate_vma_setup() re-checks the PMD under its lock.
+ *
+ * Return: PMD_ORDER, or 0 if the PMD is not a huge mapping
+ */
+static unsigned int
+svm_range_cpu_huge_folio_order(struct vm_area_struct *vma, unsigned long va)
+{
+	struct mm_struct *mm = vma-&gt;vm_mm;
+	pgd_t *pgd;
+	p4d_t *p4d;
+	pud_t *pud;
+	pmd_t *pmdp;
+	pmd_t pmd;
+
+	pgd = pgd_offset(mm, va);
+	if (pgd_none(*pgd) || unlikely(pgd_bad(*pgd)))
+		return 0;
+
+	p4d = p4d_offset(pgd, va);
+	if (p4d_none(*p4d) || unlikely(p4d_bad(*p4d)))
+		return 0;
+
+	pud = pud_offset(p4d, va);
+	if (pud_none(*pud) || unlikely(pud_bad(*pud)))
+		return 0;
+
+	pmdp = pmd_offset(pud, va);
+	pmd = pmdp_get_lockless(pmdp);
+
+	if (pmd_trans_huge(pmd) || pmd_is_device_private_entry(pmd))
+		return PMD_ORDER;
+
+	return 0;
+}
+</pre>
    </blockquote>
    I would prefer not to open-code a CPU page table walk in the GPU
    retry fault handler. migrate_vma_setup() already walks the page
    tables and determines whether each mapping is eligible for compound
    migration.<br>
    <br>
    The default SVM granularity is already 9 (2 MB with 4 KB pages),
    which should cover the common THP migration case. If userspace
    explicitly requests a smaller granularity, I think we should respect
    that setting and let migrate_vma_setup() handle splitting the THP
    when necessary.<br>
    <br>
    I would suggest dropping svm_range_cpu_huge_folio_order() and the
    corresponding changes in svm_range_restore_pages() below. This would
    also eliminate the need for svm_is_private_zone() and stub.<br>
    <br>
    Keep the CPU fault handling changes, since vmf-&gt;page is already
    available there and we can determine the folio order without an
    additional page table walk.<br>
    <br>
    Regards,<br>
    Philip<br>
    <br>
    <blockquote type="cite" cite="mid:20261218164255.234115-3-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
 int
 svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 			uint32_t vmid, uint32_t node_id,
@@ -3354,8 +3407,39 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 	kfd_smi_event_page_fault_start(node, p-&gt;lead_thread, addr,
 				       write_fault, timestamp);
 
-	/* Align migration range start and size to granularity size */
+	/*
+	 * Same policy as svm_migrate_to_ram(): if the CPU maps a device or
+	 * anonymous THP at this address and this prange still covers the
+	 * whole folio, migrate at folio order so HMM can collect
+	 * MIGRATE_PFN_COMPOUND. A split prange that not convers the THP keeps
+	 * using granularity. migrate_vma_setup() splits the PMD inside mm.
+	 *
+	 * GPU faults have no vmf-&gt;page, so inspect the PMD.
+	 *
+	 * If the fault address has PTE mapping use prange-&gt;granularity to decide
+	 * migration size.
+	 *
+	 */
 	size = 1UL &lt;&lt; prange-&gt;granularity;
+	if (thp_migration_supported() &amp;&amp; svm_is_private_zone(adev)) {
+		unsigned int order;
+
+		order = svm_range_cpu_huge_folio_order(vma, addr &lt;&lt; PAGE_SHIFT);
+		if (order) {
+			unsigned long folio_start = ALIGN_DOWN(addr, 1UL &lt;&lt; order);
+			unsigned long folio_last = folio_start + (1UL &lt;&lt; order) - 1;
+
+			if (prange-&gt;start &gt; folio_start ||
+			    prange-&gt;last &lt; folio_last) {
+				pr_debug(&quot;partial prange on CPU THP svms 0x%p prange [0x%lx 0x%lx] folio [0x%lx 0x%lx]\n&quot;,
+					 svms, prange-&gt;start, prange-&gt;last,
+					 folio_start, folio_last);
+			} else {
+				size = 1UL &lt;&lt; max_t(unsigned int,
+						    prange-&gt;granularity, order);
+			}
+		}
+	}
 	start = max_t(unsigned long, ALIGN_DOWN(addr, size), prange-&gt;start);
 	last = min_t(unsigned long, ALIGN(addr + 1, size) - 1, prange-&gt;last);
 	if (prange-&gt;actual_loc != 0 || best_loc != 0) {
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
index bc0edf1bb819..90d694f86ba1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
@@ -218,6 +218,13 @@ void svm_range_bo_unref_async(struct svm_range_bo *svm_bo);
 
 void svm_range_set_max_pages(struct amdgpu_device *adev);
 int svm_range_switch_xnack_reserve_mem(struct kfd_process *p, bool xnack_enabled);
+/* check adev has device private zone memory */
+static inline bool svm_is_private_zone(struct amdgpu_device *adev)
+{
+	struct amdgpu_kfd_dev *kfddev = &amp;adev-&gt;kfd;
+
+	return (kfddev-&gt;pgmap.type == MEMORY_DEVICE_PRIVATE);
+}
 
 #else
 
@@ -281,6 +288,11 @@ static inline void svm_range_set_max_pages(struct amdgpu_device *adev)
 {
 }
 
+static inline bool svm_is_private_zone(struct amdgpu_device *adev)
+{
+	return false;
+}
+
 #define KFD_IS_SVM_API_SUPPORTED(dev) false
 
 #endif /* IS_ENABLED(CONFIG_HSA_AMD_SVM) */
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------D0bVFTsuDX8kBjmjGiPPJcFA--
