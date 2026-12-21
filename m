Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7760A606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 14:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4PSXmeax
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B0C510F6C2;
	Mon, 21 Dec 2026 14:47:53 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F07B710F6C2
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:47:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PjT45tXdnOwFxpA29aBJGKO6osxQmngTnnnylCuGRFLV30hxhAOMUz+D+MMdwhYpnUDPUw4hMs7P8Lp1z6dxNfa9bBDsfxp/2O0MmN0s3V0u4iuL4JUKWYfrDKD7AYS989BUQ43uj0aX7enP4/tuaDmoD5li+9HJMk8qMIISvboRCYX8oXVtqW4V+JVVRAq5OLj5su3bsbwOWC/c4Jqb4kZ6jhtmovRUlf5bJmuXohUkfzsUAQdcwrHZf8yM9105FLJglHjOaCvSErWES+zz5s8phGMWFdsb6P/MBBVkPbLawCWNtwhluq2ZMrOPEzn06lOi5sA37QxXVEBryB8E0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4TPG3HZqWOLrjMFdsKaRCJ0mH3MElF/tsNvNWovIewA=;
 b=OV796c6S4zL0RBZMs3Xl9cS+rpWoASm/+yBkWsPDRuKHJNTKBDYeLYk11Is6zPN1oDvMvWkUqJaTpc81sRSIi8cN15T74NkrtwR2xY2EUKLhgj2UlHZB6A7hmJxqDL2x8Se9lW9J5B6zehSfktSBxXxbSofSPBgXkhPCE+dY2Ivd4thja45UivlEzGFcavVH9F1NpvtozcqNB7+NF14Ie268zPlQZonWWRAqEm0PT+Iz1Eai7kNS+3btTCL8wPHzozfZF3NIrdrEn32u4rcewgMEw7FVH/sogmDVft5Q0lvwJXxw2iCFz/sH9wjA3b/YTIvfjMucXMtywPfIgqPmAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4TPG3HZqWOLrjMFdsKaRCJ0mH3MElF/tsNvNWovIewA=;
 b=4PSXmeaxgl/Un/BbJivaMIeaffIpnnGYY5nASXwpdrC1qVB0htgYHf3b4Rnn0iBQ7fDCMbq5j06jDXMyknjoaMVkHNJWEHqk9DJGKD0sOVSRmYY6IZfMZzYDJDAJxqsFzln3lzzbs+YxwquhIJnATTIbRds/Z1LQeQJSWvdjv/o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by DS0PR12MB6437.namprd12.prod.outlook.com (2603:10b6:8:cb::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 14:47:41 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 14:47:41 +0000
Content-Type: multipart/alternative;
 boundary="------------578VNpTmfYrKbw0xWVHSTAKC"
Message-ID: <418b55ba-cc19-492d-86b1-7085ba24916c@amd.com>
Date: Mon, 21 Dec 2026 09:47:39 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 3/3] drm/amdkfd: Enable HMM device-private THP
 migration in wqKFD SVM driver
To: "Xiaogang.Chen" <xiaogang.chen@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261218164255.234115-1-xiaogang.chen@amd.com>
 <20261218164255.234115-4-xiaogang.chen@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261218164255.234115-4-xiaogang.chen@amd.com>
X-ClientProxiedBy: YQ1P288CA0023.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::10) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|DS0PR12MB6437:EE_
X-MS-Office365-Filtering-Correlation-Id: ebd460a3-5c6c-4898-fa94-08df5f715d25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261009223027099003|261022105027099003|261022113327099003|261022075727099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|56012099006|5023799004|4143699003|11063799006|8096899003;
X-Microsoft-Antispam-Message-Info: /+dSfU3SaxNTvQThl2MbEfxV99rfk1k2p2U51ZloK86pcwM1lBwTS5Jp/C6e6Dggst99Kp7wY4KzDXwSqJvNZrvgueBh633a3sGHNCoDtfgXYWHe2I/AbxjJv4Wqilqs1xrPbqVWr6JxEaGB9lSqxIzNg+Ve34PIpa7/9JcKLUsIhZYIsRnfIuDnuK9pchqH2Pg/UodYK9A1dpd9dRC1jxi0KUn9p6AzHBvBJVGLZEuVvWCRHVrpENBojPQ5rq5un/FV2U2bw3fbTdCJ0y84P2BY8xWNbSK9mVl5OvE4r7eJy6wugD/0nrKlERh1VHtvyvTqOB/gdLrqpEVaJAWwHco330znRazVZHE1cewQVwpNmd5G828L6wr6bwd7fOvc6EkkS01fr0/yoG19FDn9K7+2H90xYlEoPsQ5ye+FjNisElOk0iQ4bR2M2O8pBGvA7TGs/23UakVqcUAyYYKD/xoEZ5klwaOyZsPVft1fIYMMhSINHnS10EA1GDbxrQ90ca9h25/Eo85YQFo/DEzmHKZc9BU+tKbOlEMSqJyx+AoJdVg2W3dAAUvfGmimgpQbzxMovaoulXZVVabBe/5xcdsc/yS07RKy+YbepatTklgDyhD3ktu/AzJtfJJJumSEyM25tyo+Sj4ttI1Shikh7onLPqzlrvhRi8BdY9LaKxo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(5023799004)(4143699003)(11063799006)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TFhpSzh2MkRSN2l5bXowTHJhZ21jc2dheHBJd1FWOVVVTzlQVzlJbWsxc0oz?=
 =?utf-8?B?eGRQRHJKbDZrT1JEMTBwbUZTa3lTL2lxeElOL0ZPdlNmMFQ2MnZvNmFNZ0NG?=
 =?utf-8?B?R25YVDBoYUtTaWVENUdMS1BiQ2FOcEtMOHMzRWF3Q3JSY0RmdmhiMmVKTFFV?=
 =?utf-8?B?NWJkdmpmd3oyc3hmMWRpZEd4S2NRVXBBQlBKbFJqSDdwYmI4MUduVmtvNUtz?=
 =?utf-8?B?ekNWV1gzSnBLcm5nL1RoRmZOVFQrZEl1SUt6N1VIWldVYzBmdDRPbGlEam41?=
 =?utf-8?B?eU1GcW1ieGJDT2tabDJwQ3JPZnZZODA0T1ZKVDhYRnZOekNxS2J4MTBoSGs1?=
 =?utf-8?B?M0NSK1dUZk5FS1I3aUxyVVhNTjRBWVQ1QzhCdTE5eHd5Nmpic2hqSjBsN2dr?=
 =?utf-8?B?MXFkTFJaYkFtVFdFMEJISUZ3ZS9Ic3FSRkthL2tUZGRWaDg2YThERnN6d0FX?=
 =?utf-8?B?WDJqQU5KdDBNaFh2MEdZVzQ5Z0NXNUFaOVVDZVlPWTdUZFRXOVJRVDNLaGVH?=
 =?utf-8?B?R1FSU3hwQU8rZHdRaEkwdDFRZXNUeThRa250YngyZExEZUwwdjZRalM0di9K?=
 =?utf-8?B?SUtDRnNMWlNCV2dGS1VpK1p5cHB1WVI2Lys1OHRrTWY0UmNJUGhaRzRVNHQ3?=
 =?utf-8?B?ZzFGMEFZVFZ6SkFFUGtEVS8wWWxBbGRaR3ArdVQyR3NSUTVKN2JSa3V6NVlE?=
 =?utf-8?B?ZkNDdHdBMTZ2SlFsZVZkNkFtQW94aGp4SVlUTER4NzYxYVc3TUdxTmlRQk9i?=
 =?utf-8?B?UHI0RVhIMFQ1UXAzbUkrV0N1SkxmTExhMlh5ak03SzVBL3crUjU4alg3SjNW?=
 =?utf-8?B?eWdiM1ZGQWpadTVyd0psbjdqd3Yrc00wbXFlZ2diTXZSWkpUMytscFNCRTk2?=
 =?utf-8?B?OU5DbTYrd25qdEdyVlM5SzJmR1lzYkFZVElxN2JGaUcxOHk5ejdyUkZXV0dy?=
 =?utf-8?B?U1NTTDNRK3dhUjNJVWpRNi9iUXFuRnlXN21nMjYvaHRVa2dlcWhMZlRKTFZt?=
 =?utf-8?B?YThEblJ0MlB2cXJGcVhrMUgwNGI3eXptcnJBKzFrQmk3SmdMZEFpRHBxRDkx?=
 =?utf-8?B?cUdmVXl0L3kwUk5tNFJxcURIZW9qZnVML2xVNlBCcXF1V3k0UmJ0MlFGL1FQ?=
 =?utf-8?B?QmsvZE1rWkdrMEc5Sk8yRGxkM1FnQVZiKzUxT21MNGpZL21EWVJ2Z2hCYmJn?=
 =?utf-8?B?cUJIT2xrUG92ZnpSOVBzdUZPeTd5UUV1NXFodWRrRHNoa1JwVFY3ZmZuemEy?=
 =?utf-8?B?VEZWenlpNy80dTF4L3UyTUFUMHMxODNGLzcrN0s0YVZseEJEUHBHZDdoTTZR?=
 =?utf-8?B?K0VjWW12VCttNU01cnp6amtjTTZQN1JRUU4yQUVlaXAvTUxtVVJTM3VlbjBr?=
 =?utf-8?B?d2lsOFVrSDlpMTduTERWSWpuSVR5RE9xVTVpOU51aFVlUm1nTWR0RGtWdkV4?=
 =?utf-8?B?Yy92WFVIVjZvaUZ1L3lyWHhlVUFSSEp4SUN4M1ZFcDNRZUp2QTlPd1Flc0w0?=
 =?utf-8?B?eFJvOWZraXJvQVppMHJDTFZzOGtFL0RqL0s1bllyZUFzVTBLbkIxTDZ3cmVZ?=
 =?utf-8?B?Wk80cisremJjUVZ5M3VIWVJ4b0s4WHdvZVNRaHVPZnp5czhsSW9TeEhGdmEx?=
 =?utf-8?B?cHpnMlhuWmJTRTl5MzJDcU5yS0JZV0F0dmYzQ3ZFcjROZWxlcGJQLzhPSnIw?=
 =?utf-8?B?a2JMOFVKUmdLaDdpb1lrakVEL3ZudmVWd1ZkeXFPTHowQ2ZvckhyOVM3MW9q?=
 =?utf-8?B?NW9ZNllJS0NEcnRlSHA3dERwd2NMZmdsbE5NaDhPc0xrR1R1ejRiQ1ZoZ3hD?=
 =?utf-8?B?SDUra1FtYUwvK2hxM0dCeWhPNG5WeVFKUkczcTEwRkFPR0dLcVZJL2ZJV3Bo?=
 =?utf-8?B?dUIzWGp2MWpUbnB0NXRUU0I2RllhUEx1WElCKzZzcDZjNWZuY09ENW5YUVhX?=
 =?utf-8?B?WTBOeFNFc0lEb3c0QmkvWjJ1KzRtTUxoemZrTTFoUUFXWi9SNEF4d3F0Ympj?=
 =?utf-8?B?SGdVdklhYmx1ZUg4bW8wNVZoRjhzc1VPVERreVlVS1d0aEwxS0ZYZy8wZ0ho?=
 =?utf-8?B?bS9yb090cTQ3Z2xmY3NPb1NRcU1sNGpYTGVCWC84Q3N6SzlHRVhhZUZPNk1a?=
 =?utf-8?B?bzZNdElST2piSm9NbEsrMGtVUFRzSk9rNnUxTFZ6Nlpqd00zRXpWZXlSTmxy?=
 =?utf-8?B?Sm1sRkJjN1MvZ0JQZks1ZWZKTy9TTUVFdkJEbjBVZnZjSEFNOFh3N0tMUlJl?=
 =?utf-8?B?d05OcUFuQ2JNWk5KRzQzZmtxcmFyK0grRnFzeU1DWk40aEFPMkw5ZG50L2Zy?=
 =?utf-8?Q?5yNvNyQAJ9oT9zN1Ng?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ebd460a3-5c6c-4898-fa94-08df5f715d25
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:47:41.0502 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q7v1NoiOvXlvYgIdzuq3ryZwwGZ6YyeiBlbJ4+cu7xFEDYDe50UXpwTu1VY75aDy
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

--------------578VNpTmfYrKbw0xWVHSTAKC
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 2026-12-18 11:42, Xiaogang.Chen wrote:
> From: Xiaogang Chen<xiaogang.chen@amd.com>
>
> HMM migrates a PMD-mapped THP as one compound folio when migrate_vma_setup()
> is passed MIGRATE_VMA_SELECT_COMPOUND.
>
> Without that flag at dst the collect path splits the source THP to 4K
> pages. If split_folio() fails because of extra refs or pins, those pages
> are skipped.
>
> Set SELECT_COMPOUND for device-private ranges whose migrate window is
> at least HPAGE_PMD_NR pages. RAM<->VRAM copy path follows
> MIGRATE_PFN_COMPOUND in src[](HPAGE_PMD_ORDER folio, THP DMA) and use
> regular page size path otherwise.
>
> Coherent zone-device memory still uses regular page size during migration.
This looks good to me overall. I have a few minor comments below, mostly 
about naming and code simplification.

The current implementation for handling both 2 MB and 4 KB pages looks 
reasonable. As a follow-up, I think we could eliminate the additional 
loop in svm_migrate_copy_pages() by tracking contiguous VRAM ranges 
while preparing the migration entries in the callers. This could 
simplify the copy path and reduce the overhead of walking the page 
arrays multiple times.


>
> Signed-off-by: Xiaogang Chen<xiaogang.chen@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 502 +++++++++++++++--------
>   1 file changed, 329 insertions(+), 173 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> index bc4c74651129..6b2ee46dc6e3 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> @@ -235,17 +235,6 @@ svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn,
>   	svm_range_bo_ref(prange->svm_bo);
>   }
>   
> -
> -static void
> -svm_migrate_put_vram_page(struct amdgpu_device *adev, unsigned long addr)
> -{
> -	struct page *page;
> -
> -	page = pfn_to_page(svm_migrate_addr_to_pfn(adev, addr));
> -	unlock_page(page);
> -	put_page(page);
> -}
> -
>   static unsigned long
>   svm_migrate_addr(struct amdgpu_device *adev, struct page *page)
>   {
> @@ -320,6 +309,117 @@ static unsigned long svm_migrate_successful_pages(struct migrate_vma *migrate)
>   	return mpages;
>   }
>   
> +/* Unlock and release the destination pages published in slots [start, end). */
> +static void
> +svm_migrate_put_dst_pages(struct migrate_vma *migrate, u64 start, u64 end)
> +{
> +	u64 i;
> +
> +	for (i = start; i < end; i++) {
> +		struct page *page = migrate_pfn_to_page(migrate->dst[i]);
> +
> +		if (!page)
> +			continue;
> +
> +		unlock_page(page);
> +		put_page(page);
> +		migrate->dst[i] = 0;
> +	}
> +}
> +
> +/*
> + * DMA map @nr physically contiguous system pages starting at @page, and fill
> + * one address per page in @addr as svm_migrate_copy_pages() needs. After the
> + * copy of a THP, call svm_migrate_dma_mark_thp().
> + */
> +static int
> +svm_migrate_dma_map(struct device *dev, struct page *page, dma_addr_t *addr,
> +		    u64 nr)
> +{
> +	u64 l;
u64 i;

i and j are conventional indices for single and nested loops. Although 
the kernel coding style does not explicitly prohibit lowercase l, it can 
easily be confused with the digit 1. I would prefer using i here.

> +	int r;
> +
> +	addr[0] = dma_map_page(dev, page, 0, nr << PAGE_SHIFT, DMA_BIDIRECTIONAL);
> +	r = dma_mapping_error(dev, addr[0]);
> +	if (r) {
> +		dev_err(dev, "%s: fail %d dma_map_page\n", __func__, r);
> +		addr[0] = 0;
> +		return r;
> +	}
> +
> +	for (l = 1; l < nr; l++)
> +		addr[l] = addr[0] + (l << PAGE_SHIFT);
> +
> +	return 0;
> +}
> +
> +/*
> + * A THP has a single DMA mapping. Mark the head address and clear the tails,
> + * so svm_range_dma_unmap_dev() unmaps it once with the right size.
> + */
> +static void svm_migrate_dma_mark_thp(dma_addr_t *addr)
> +{
> +	addr[0] |= SVM_RANGE_DMA_THP;
> +	memset(addr + 1, 0, (SVM_PMD_NR - 1) * sizeof(*addr));
> +}
> +
> +/*
> + * Copy slots [start, end) between system pages @sys and VRAM pages @vram.
> + * Slots without a system DMA address have nothing to copy. SDMA needs
> + * contiguous VRAM, so each contiguous VRAM run is copied separately.
> + */
> +static int
> +svm_migrate_copy_pages(struct amdgpu_device *adev, dma_addr_t *sys, u64 *vram,
> +		       u64 start, u64 end, enum MIGRATION_COPY_DIR direction,
> +		       struct dma_fence **mfence)
> +{
> +	u64 i, nr;
> +	int r;
> +
> +	for (i = start; i < end; i += nr) {
> +		nr = 1;
> +		if (!sys[i])
> +			continue;
> +
> +		while (i + nr < end && sys[i + nr] &&
> +		       vram[i + nr] == vram[i + nr - 1] + PAGE_SIZE)
> +			nr++;
> +
> +		r = svm_migrate_copy_memory_gart(adev, sys + i, vram + i, nr,
> +						 direction, mfence);
> +		if (r)
> +			return r;
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * A reused svm_bo VRAM page may still be held by someone else, ex:
> + * (do_swap_page -> svm_migrate_to_ram). Migrating to VRAM re-initializes
> + * the page and resets its refcount, so the other's put_page() would
> + * free it mid-migration. Report whether any of the @nr VRAM pages in @vram
> + * is still referenced.
> + *
> + * Check the folio, not the page: a tail page of a live device THP always
> + * has a zero refcount while its folio is held.
> + */
> +static bool
> +svm_migrate_vram_busy(struct amdgpu_device *adev, const u64 *vram, u64 nr)
> +{
> +	u64 l;
same here, use u64 i;
> +
> +	for (l = 0; l < nr; l++) {
> +		struct page *page;
> +
> +		page = pfn_to_page(svm_migrate_addr_to_pfn(adev, vram[l]));
> +		if (folio_ref_count(page_folio(page)))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>   static int
>   svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
>   			 struct migrate_vma *migrate, struct dma_fence **mfence,
> @@ -328,117 +428,137 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
>   	u64 npages = migrate->npages;
>   	struct amdgpu_device *adev = node->adev;
>   	struct dev_pagemap *pgmap = &adev->kfd.pgmap;
> -	struct device *dev = adev->dev;
>   	struct amdgpu_res_cursor cursor;
> +	dma_addr_t *src = scratch;
> +	u64 *dst = (u64 *)(scratch + npages);
>   	u64 mpages = 0;
> -	dma_addr_t *src;
> -	u64 *dst;
> -	u64 i, j;
> +	u64 i, l, nr;
Use u64 i, j, nr; here.
> +	u64 copied = 0;		/* slots below this are already copied */
>   	int r = 0;
>   
>   	pr_debug("svms 0x%p [0x%lx 0x%lx 0x%llx]\n", prange->svms, prange->start,
>   		 prange->last, ttm_res_offset);
>   
> -	src = scratch;
> -	dst = (u64 *)(scratch + npages);
> -
>   	amdgpu_res_first(prange->ttm_res, ttm_res_offset,
>   			 npages << PAGE_SHIFT, &cursor);
> -	for (i = j = 0; (i < npages) && (mpages < migrate->cpages); i++) {
> +
> +	/* cpages counts a compound entry once, and so does mpages */
> +	for (i = 0; i < npages && mpages < migrate->cpages; i += nr) {
>   		struct page *spage = migrate_pfn_to_page(migrate->src[i]);
> +		unsigned long pfn = svm_migrate_addr_to_pfn(adev, cursor.start);
> +		bool thp_dst;
> +
> +		/*
> +		 * Each iteration handles one entry of nr pages. An entry with
> +		 * MIGRATE_PFN_COMPOUND is a 2MB system THP, or an empty 2MB
> +		 * aligned range (no source page), and covers
> +		 * SVM_PMD_NR slots. Any other entry is one page.
> +		 */
> +		nr = (thp_migration_supported() &&
> +		     (migrate->src[i] & MIGRATE_PFN_COMPOUND)) ?
> +		     SVM_PMD_NR : 1;
> +
> +		/* HMM collects a compound entry only for a PMD inside the window */
> +		if (WARN_ON_ONCE(i + nr > npages)) {
> +			r = -EINVAL;
> +			goto out;
> +		}
> +
> +		/*
> +		 * A device THP needs a PMD aligned pfn and SVM_PMD_NR
> +		 * pages inside the current VRAM block. Otherwise the driver
> +		 * fills every dst slot with a 4K page, and HMM splits the
> +		 * compound source.
> +		 */
> +		thp_dst = nr > 1 &&
> +			  cursor.size >= PMD_SIZE &&
> +			  IS_ALIGNED(pfn, SVM_PMD_NR);
> +
> +		/*
> +		 * Every slot gets its own VRAM page, even if it is not
> +		 * migrated. amdgpu_res_next() moves to the next VRAM block
> +		 * when needed, so nr pages may cross blocks without extra
> +		 * checks.
> +		 */
> +		for (l = 0; l < nr; l++) {
> +			dst[i + l] = cursor.start;
> +			amdgpu_res_next(&cursor, PAGE_SIZE);
> +		}
> +
> +		/*
> +		 * Skip the entry, leaving migrate->dst[i] empty so that
> +		 * migrate_vma_pages() leaves it where it is, if HMM cannot
> +		 * migrate it (e.g. the page is pinned or already in device
> +		 * memory) or if any of its VRAM pages is busy. A compound
> +		 * entry is all or nothing, see below.
> +		 */
> +		if (!(migrate->src[i] & MIGRATE_PFN_MIGRATE) ||
> +		    svm_migrate_vram_busy(adev, dst + i, nr))
> +			continue;
>   
> -		if (migrate->src[i] & MIGRATE_PFN_MIGRATE) {
> -			dst[i] = cursor.start + (j << PAGE_SHIFT);
> -			migrate->dst[i] = svm_migrate_addr_to_pfn(adev, dst[i]);
> +		if (thp_dst) {
> +			/* All SVM_PMD_NR pages are in the current VRAM block */
> +			svm_migrate_get_vram_page(prange, pfn, PMD_ORDER, pgmap);
> +			migrate->dst[i] = migrate_pfn(pfn) | MIGRATE_PFN_COMPOUND;
> +		} else {
>   			/*
> -			 * A reused svm_bo page may still be held by a CPU fault.
> -			 * Reinitializing it would free it under this migration,
> -			 * so leave this page in system memory.
> +			 * No device THP: fall back to 4K pages. If the source
> +			 * is compound, migrate_vma_pages() splits it and then
> +			 * reads every tail dst slot without a NULL check, so
> +			 * fill all of them.
>   			 */
> -			if (page_ref_count(pfn_to_page(migrate->dst[i]))) {
> -				dst[i] = 0;
> -				migrate->dst[i] = 0;
> -				spage = NULL;
> -			} else {
> -				svm_migrate_get_vram_page(prange, migrate->dst[i], 0, pgmap);
> -				migrate->dst[i] = migrate_pfn(migrate->dst[i]);
> -				mpages++;
> +			for (l = 0; l < nr; l++) {
> +				pfn = svm_migrate_addr_to_pfn(adev, dst[i + l]);
> +				svm_migrate_get_vram_page(prange, pfn, 0, pgmap);
> +				migrate->dst[i + l] = migrate_pfn(pfn);
>   			}
>   		}
> -		if (spage && !is_zone_device_page(spage)) {
> -			src[i] = dma_map_page(dev, spage, 0, PAGE_SIZE,
> -					      DMA_BIDIRECTIONAL);
> -			r = dma_mapping_error(dev, src[i]);
> -			if (r) {
> -				src[i] = 0;
> -				dev_err(dev, "%s: fail %d dma_map_page\n",
> -					__func__, r);
> -				goto out_free_vram_pages;
> -			}
> -		} else {
> -			if (j) {
> -				r = svm_migrate_copy_memory_gart(
> -						adev, src + i - j,
> -						dst + i - j, j,
> -						FROM_RAM_TO_VRAM,
> -						mfence);
> -				if (r)
> -					goto out_free_vram_pages;
> -				amdgpu_res_next(&cursor, (j + 1) << PAGE_SHIFT);
> -				j = 0;
> -			} else {
> -				amdgpu_res_next(&cursor, PAGE_SIZE);
> -			}
> +
> +		/*
> +		 * mpages counts entries, like cpages: a compound entry counts
> +		 * once, whether it becomes a device THP or 4K pages.
> +		 */
> +		mpages++;
> +
> +		/*
> +		 * A hole has no data to copy, but its VRAM page in
> +		 * migrate->dst is still mapped by migrate_vma_pages().
> +		 */
> +		if (!spage)
>   			continue;
> -		}
>   
> -		pr_debug_ratelimited("dma mapping src to 0x%llx, pfn 0x%lx\n",
> -				     src[i] >> PAGE_SHIFT, page_to_pfn(spage));
> +		r = svm_migrate_dma_map(adev->dev, spage, src + i, nr);
> +		if (r)
> +			goto out;
> +
> +		pr_debug_ratelimited("dma mapping %lld pages, src to 0x%llx, pfn 0x%lx\n",
> +				     nr, src[i] >> PAGE_SHIFT, page_to_pfn(spage));
>   
> -		/* accumulated j + 1 pages reach end of current drm_buddy_block */
> -		if (j + 1 >= (cursor.size >> PAGE_SHIFT)) {
> -			r = svm_migrate_copy_memory_gart(adev, src + i - j,
> -							 dst + i - j, j + 1,
> -							 FROM_RAM_TO_VRAM,
> -							 mfence);
> +		/* Copy 4K pages in batches, and a THP right away */
> +		if (i + nr - copied >= SVM_PMD_NR) {
> +			r = svm_migrate_copy_pages(adev, src, dst, copied, i + nr,
> +						   FROM_RAM_TO_VRAM, mfence);
> +			if (thp_migration_supported() && nr > 1)
> +				svm_migrate_dma_mark_thp(src + i);
>   			if (r)
> -				goto out_free_vram_pages;
> -			amdgpu_res_next(&cursor, (j + 1) * PAGE_SIZE);
> -			j = 0;
> -		} else {
> -			j++;
> +				goto out;
> +			copied = i + nr;
>   		}
>   	}
>   
> -	if (j > 0)
> -		r = svm_migrate_copy_memory_gart(adev, src + i - j, dst + i - j, j,
> -					 FROM_RAM_TO_VRAM, mfence);
> +	/* Only 4K pages can be left here; a THP is copied in the loop */
> +	r = svm_migrate_copy_pages(adev, src, dst, copied, i, FROM_RAM_TO_VRAM,
> +				   mfence);
>   
> -out_free_vram_pages:
> +out:
>   	if (r) {
>   		pr_debug("failed %d to copy memory to vram\n", r);
> -		for (i = 0; i < npages && mpages; i++) {
> -			if (!dst[i])
> -				continue;
> -			svm_migrate_put_vram_page(adev, dst[i]);
> -			migrate->dst[i] = 0;
> -			mpages--;
> -		}
> +		svm_migrate_put_dst_pages(migrate, 0, npages);
>   	}
>   
>   #ifdef DEBUG_FORCE_MIXED_DOMAINS
> -	for (i = 0, j = 0; i < npages; i += 4, j++) {
> -		if (j & 1)
> -			continue;
> -		svm_migrate_put_vram_page(adev, dst[i]);
> -		migrate->dst[i] = 0;
> -		svm_migrate_put_vram_page(adev, dst[i + 1]);
> -		migrate->dst[i + 1] = 0;
> -		svm_migrate_put_vram_page(adev, dst[i + 2]);
> -		migrate->dst[i + 2] = 0;
> -		svm_migrate_put_vram_page(adev, dst[i + 3]);
> -		migrate->dst[i + 3] = 0;
> -	}
> +	for (i = 0; i < npages; i += 8)
> +		svm_migrate_put_dst_pages(migrate, i, min(i + 4, npages));
>   #endif
>   
>   	return r;
> @@ -495,6 +615,7 @@ svm_migrate_vma_to_vram(struct kfd_node *node, struct svm_range *prange,
>   	struct kfd_process_device *pdd;
>   	struct dma_fence *mfence = NULL;
>   	struct migrate_vma migrate = { 0 };
> +	bool is_private_device = false;
>   	unsigned long cpages = 0;
>   	unsigned long mpages = 0;
>   	dma_addr_t *scratch;
> @@ -507,11 +628,18 @@ svm_migrate_vma_to_vram(struct kfd_node *node, struct svm_range *prange,
>   	if (svm_range_window_resident(node, prange, start, end))
>   		return 0;
>   
> +	is_private_device = svm_is_private_zone(adev);
> +
>   	memset(&migrate, 0, sizeof(migrate));
>   	migrate.vma = vma;
>   	migrate.start = start;
>   	migrate.end = end;
>   	migrate.flags = MIGRATE_VMA_SELECT_SYSTEM;
> +
> +	if (thp_migration_supported() && is_private_device &&
> +	    ((end - start) >> PAGE_SHIFT) >= SVM_PMD_NR)
> +		migrate.flags = migrate.flags | MIGRATE_VMA_SELECT_COMPOUND;
> +

How about introducing a common helper for the compound migration 
eligibility checks? We can reuse it in both svm_migrate_vma_to_vram() 
and svm_migrate_vma_to_ram().


static bool svm_migrate_thp_supported(struct amdgpu_device *adev, u64 
npages)
{
     return thp_migration_supported() &&
            adev->kfd.pgmap.type == MEMORY_DEVICE_PRIVATE &&
            npages >= SVM_PMD_NR;
}

Then simply use:

     if (svm_migrate_thp_supported(adev, npages))
         migrate.flags |= MIGRATE_VMA_SELECT_COMPOUND;

With the GPU page table walk removed as suggested in my previous review, 
we can also drop svm_is_private_zone() and its stub.

>   	migrate.pgmap_owner = SVM_ADEV_PGMAP_OWNER(adev);
>   
>   	buf = kvcalloc(npages,
> @@ -685,95 +813,130 @@ static void svm_migrate_folio_free(struct folio *folio)
>   	}
>   }
>   
> +/*
> + * Allocate, DMA map and publish one system page of @order as the destination
> + * of slot @idx. On error nothing is left behind for this slot.
> + */
> +static int
> +svm_migrate_add_sys_page(struct device *dev, struct migrate_vma *migrate,
> +			 dma_addr_t *dst, u64 idx, unsigned int order)
> +{
> +	struct page *dpage;
> +	int r;
> +
> +	dpage = svm_migrate_get_sys_page(migrate->vma,
> +					 migrate->start + (idx << PAGE_SHIFT),
> +					 order);
> +	if (!dpage)
> +		return -ENOMEM;
> +
> +	r = svm_migrate_dma_map(dev, dpage, dst + idx, 1ULL << order);
> +	if (r) {
> +		unlock_page(dpage);
> +		put_page(dpage);
> +		return r;
> +	}
> +
> +	migrate->dst[idx] = migrate_pfn(page_to_pfn(dpage));
> +	if (order)
> +		migrate->dst[idx] |= MIGRATE_PFN_COMPOUND;
> +
> +	return 0;
> +}
> +
>   static int
>   svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
>   			struct migrate_vma *migrate, struct dma_fence **mfence,
>   			dma_addr_t *scratch, u64 npages)
>   {
>   	struct device *dev = adev->dev;
> -	struct page *dpage = NULL;
> -	dma_addr_t *dst;
> -	u64 *src;
> -
> -	u64 i = 0, j;
> -	u64 addr;
> +	dma_addr_t *dst = scratch;
> +	u64 *src = (u64 *)(scratch + npages);
> +	u64 i, l, nr;
u64 i, j, nr;
> +	u64 copied = 0;		/* slots below this are already copied */
>   	int r = 0;
>   
>   	pr_debug("svms 0x%p [0x%lx 0x%lx]\n", prange->svms, prange->start,
>   		 prange->last);
>   
> -	addr = migrate->start;
> -
> -	src = (u64 *)(scratch + npages);
> -	dst = scratch;
> +	for (i = 0; i < npages; i += nr) {
> +		struct page *spage = migrate_pfn_to_page(migrate->src[i]);
> +		bool thp_dst;
>   
> -	for (i = 0, j = 0; i < npages; i++, addr += PAGE_SIZE) {
> -		struct page *spage;
> +		/*
> +		 * Each iteration handles one entry of nr pages. An entry with
> +		 * MIGRATE_PFN_COMPOUND is a 2MB device THP, or an empty 2MB
> +		 * aligned range (no source page), and covers
> +		 * SVM_PMD_NR slots. Any other entry is one page.
> +		 */
> +		nr = (thp_migration_supported() &&
> +		     (migrate->src[i] & MIGRATE_PFN_COMPOUND))
> +		     ? SVM_PMD_NR : 1;
> +
> +		/* HMM collects a compound entry only for a PMD inside the window */
> +		if (WARN_ON_ONCE(i + nr > npages)) {
> +			r = -EINVAL;
> +			goto out;
> +		}
>   
> -		spage = migrate_pfn_to_page(migrate->src[i]);
> +		/*
> +		 * No device page here (not collected by HMM, or a hole):
> +		 * leave migrate->dst[i] empty so the address stays as it is.
> +		 */
>   		if (!spage || !is_zone_device_page(spage)) {
>   			pr_debug("invalid page. Could be in CPU already svms 0x%p [0x%lx 0x%lx]\n",
>   				 prange->svms, prange->start, prange->last);
> -			if (j) {
> -				r = svm_migrate_copy_memory_gart(adev, dst + i - j,
> -								 src + i - j, j,
> -								 FROM_VRAM_TO_RAM,
> -								 mfence);
> -				if (r)
> -					goto out_oom;
> -				j = 0;
> -			}
>   			continue;
>   		}
> -		src[i] = svm_migrate_addr(adev, spage);
> -		if (j > 0 && src[i] != src[i - 1] + PAGE_SIZE) {
> -			r = svm_migrate_copy_memory_gart(adev, dst + i - j,
> -							 src + i - j, j,
> -							 FROM_VRAM_TO_RAM,
> -							 mfence);
> -			if (r)
> -				goto out_oom;
> -			j = 0;
> -		}
> -
> -		dpage = svm_migrate_get_sys_page(migrate->vma, addr, 0);
> -		if (!dpage) {
> -			pr_debug("failed get page svms 0x%p [0x%lx 0x%lx]\n",
> -				 prange->svms, prange->start, prange->last);
> -			r = -ENOMEM;
> -			goto out_oom;
> -		}
>   
> -		dst[i] = dma_map_page(dev, dpage, 0, PAGE_SIZE, DMA_BIDIRECTIONAL);
> -		r = dma_mapping_error(dev, dst[i]);
> -		if (r) {
> -			dev_err(adev->dev, "%s: fail %d dma_map_page\n", __func__, r);
> -			dst[i] = 0;
> -			goto out_oom;
> -		}
> +		/*
> +		 * A device folio is contiguous in VRAM: all SVM_PMD_NR
> +		 * pages of a compound entry are in the same VRAM block.
> +		 */
> +		for (l = 0; l < nr; l++)
> +			src[i + l] = svm_migrate_addr(adev, spage) + (l << PAGE_SHIFT);
>   
> -		pr_debug_ratelimited("dma mapping dst to 0x%llx, pfn 0x%lx\n",
> -				     dst[i] >> PAGE_SHIFT, page_to_pfn(dpage));
> +		thp_dst = thp_migration_supported() && nr > 1 &&
> +			  IS_ALIGNED(page_to_pfn(spage), SVM_PMD_NR) &&
> +			  IS_ALIGNED(migrate->start + (i << PAGE_SHIFT),
> +				     PMD_SIZE) &&
> +			  !svm_migrate_add_sys_page(dev, migrate, dst, i,
> +						    PMD_ORDER);
>   
> -		migrate->dst[i] = migrate_pfn(page_to_pfn(dpage));
> +		/*
> +		 * Without a THP destination, use 4K pages. If the source is
> +		 * compound, migrate_vma_pages() splits it and then reads every
> +		 * tail dst slot without a NULL check, so fill all of them.
> +		 */
> +		for (l = 0; !thp_dst && l < nr; l++) {
> +			r = svm_migrate_add_sys_page(dev, migrate, dst, i + l, 0);
> +			if (r) {
> +				pr_debug("failed %d get page svms 0x%p [0x%lx 0x%lx]\n",
> +					 r, prange->svms, prange->start, prange->last);
> +				goto out;
> +			}
> +		}
>   
> -		dpage = NULL;
> -		j++;
> +		/* Copy 4K pages in batches, and a THP right away */
> +		if (i + nr - copied >= SVM_PMD_NR) {
> +			r = svm_migrate_copy_pages(adev, dst, src, copied, i + nr,
> +						   FROM_VRAM_TO_RAM, mfence);
> +			if (thp_dst)
> +				svm_migrate_dma_mark_thp(dst + i);
> +			if (r)
> +				goto out;
> +			copied = i + nr;
> +		}
>   	}
>   
> -	if (j > 0)
> -		r = svm_migrate_copy_memory_gart(adev, dst + i - j, src + i - j, j,
> -						 FROM_VRAM_TO_RAM, mfence);
> -out_oom:
> +	/* Only 4K pages can be left here; a THP is copied in the loop */
> +	r = svm_migrate_copy_pages(adev, dst, src, copied, npages,
> +				   FROM_VRAM_TO_RAM, mfence);
> +
> +out:
>   	if (r) {
>   		pr_debug("failed %d copy to ram\n", r);
>   
> -		/* first release current dpage when dma_map_page fail */
> -		if (dpage) {
> -			unlock_page(dpage);
> -			put_page(dpage);
> -		}
> -
>   		/*
>   		 * Copies queued before the failure may still be writing into
>   		 * the destination pages. Wait for the last SDMA fence (copies
> @@ -785,23 +948,9 @@ svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
>   			dma_fence_put(*mfence);
>   		}
>   
> -		/* release previous allocated sys pages and unmap dma address */
> -		while (i--) {
> -
> -			if (dst[i]) {
> -				dma_unmap_page(dev, dst[i], PAGE_SIZE,
> -					       DMA_BIDIRECTIONAL);
> -				dst[i] = 0;
> -			}
> -
> -			dpage = migrate_pfn_to_page(migrate->dst[i]);
> -			if (!dpage)
> -				continue;
> -
> -			unlock_page(dpage);
> -			put_page(dpage);
> -			migrate->dst[i] = 0;
> -		}
> +		/* unmap dma address and release the allocated sys pages */
> +		svm_range_dma_unmap_dev(dev, dst, 0, npages);
> +		svm_migrate_put_dst_pages(migrate, 0, npages);
>   	}
>   
>   	return r;
> @@ -834,6 +983,7 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
>   	unsigned long cpages = 0;
>   	unsigned long mpages = 0;
>   	struct amdgpu_device *adev = node->adev;
> +	bool is_private_device = false;
>   	struct kfd_process_device *pdd;
>   	struct dma_fence *mfence = NULL;
>   	struct migrate_vma migrate = { 0 };
> @@ -841,6 +991,8 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
>   	void *buf;
>   	int r = -ENOMEM;
>   
> +	is_private_device = svm_is_private_zone(adev);
> +
>   	memset(&migrate, 0, sizeof(migrate));
>   	migrate.vma = vma;
>   	migrate.start = start;
> @@ -851,6 +1003,10 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
>   	else
>   		migrate.flags = MIGRATE_VMA_SELECT_DEVICE_PRIVATE;
>   
> +	if (thp_migration_supported() && is_private_device &&
> +	    ((end - start) >> PAGE_SHIFT) >= SVM_PMD_NR)
> +		migrate.flags = migrate.flags | MIGRATE_VMA_SELECT_COMPOUND;
> +
     if (svm_migrate_thp_supported(adev, npages))
         migrate.flags |= MIGRATE_VMA_SELECT_COMPOUND;

Regards,
Philip
>   	buf = kvcalloc(npages,
>   		       2 * sizeof(*migrate.src) + sizeof(u64) + sizeof(dma_addr_t),
>   		       GFP_KERNEL);

--------------578VNpTmfYrKbw0xWVHSTAKC
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-18 11:42, Xiaogang.Chen
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261218164255.234115-4-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">From: Xiaogang Chen <a class="moz-txt-link-rfc2396E" href="mailto:xiaogang.chen@amd.com">&lt;xiaogang.chen@amd.com&gt;</a>

HMM migrates a PMD-mapped THP as one compound folio when migrate_vma_setup()
is passed MIGRATE_VMA_SELECT_COMPOUND.

Without that flag at dst the collect path splits the source THP to 4K
pages. If split_folio() fails because of extra refs or pins, those pages
are skipped.

Set SELECT_COMPOUND for device-private ranges whose migrate window is
at least HPAGE_PMD_NR pages. RAM&lt;-&gt;VRAM copy path follows
MIGRATE_PFN_COMPOUND in src[](HPAGE_PMD_ORDER folio, THP DMA) and use
regular page size path otherwise.

Coherent zone-device memory still uses regular page size during migration.</pre>
    </blockquote>
    This looks good to me overall. I have a few minor comments below,
    mostly about naming and code simplification.<br>
    <br>
    The current implementation for handling both 2 MB and 4 KB pages
    looks reasonable. As a follow-up, I think we could eliminate the
    additional loop in svm_migrate_copy_pages() by tracking contiguous
    VRAM ranges while preparing the migration entries in the callers.
    This could simplify the copy path and reduce the overhead of walking
    the page arrays multiple times.<br>
    <br>
    <br>
    <blockquote type="cite" cite="mid:20261218164255.234115-4-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">

Signed-off-by: Xiaogang Chen <a class="moz-txt-link-rfc2396E" href="mailto:xiaogang.chen@amd.com">&lt;xiaogang.chen@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 502 +++++++++++++++--------
 1 file changed, 329 insertions(+), 173 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index bc4c74651129..6b2ee46dc6e3 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -235,17 +235,6 @@ svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn,
 	svm_range_bo_ref(prange-&gt;svm_bo);
 }
 
-
-static void
-svm_migrate_put_vram_page(struct amdgpu_device *adev, unsigned long addr)
-{
-	struct page *page;
-
-	page = pfn_to_page(svm_migrate_addr_to_pfn(adev, addr));
-	unlock_page(page);
-	put_page(page);
-}
-
 static unsigned long
 svm_migrate_addr(struct amdgpu_device *adev, struct page *page)
 {
@@ -320,6 +309,117 @@ static unsigned long svm_migrate_successful_pages(struct migrate_vma *migrate)
 	return mpages;
 }
 
+/* Unlock and release the destination pages published in slots [start, end). */
+static void
+svm_migrate_put_dst_pages(struct migrate_vma *migrate, u64 start, u64 end)
+{
+	u64 i;
+
+	for (i = start; i &lt; end; i++) {
+		struct page *page = migrate_pfn_to_page(migrate-&gt;dst[i]);
+
+		if (!page)
+			continue;
+
+		unlock_page(page);
+		put_page(page);
+		migrate-&gt;dst[i] = 0;
+	}
+}
+
+/*
+ * DMA map @nr physically contiguous system pages starting at @page, and fill
+ * one address per page in @addr as svm_migrate_copy_pages() needs. After the
+ * copy of a THP, call svm_migrate_dma_mark_thp().
+ */
+static int
+svm_migrate_dma_map(struct device *dev, struct page *page, dma_addr_t *addr,
+		    u64 nr)
+{
+	u64 l;</pre>
    </blockquote>
    u64 i;<br>
    <br>
    i and j are conventional indices for single and nested loops.
    Although the kernel coding style does not explicitly prohibit
    lowercase l, it can easily be confused with the digit 1. I would
    prefer using i here.<br>
    <br>
    <blockquote type="cite" cite="mid:20261218164255.234115-4-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
+	int r;
+
+	addr[0] = dma_map_page(dev, page, 0, nr &lt;&lt; PAGE_SHIFT, DMA_BIDIRECTIONAL);
+	r = dma_mapping_error(dev, addr[0]);
+	if (r) {
+		dev_err(dev, &quot;%s: fail %d dma_map_page\n&quot;, __func__, r);
+		addr[0] = 0;
+		return r;
+	}
+
+	for (l = 1; l &lt; nr; l++)
+		addr[l] = addr[0] + (l &lt;&lt; PAGE_SHIFT);
+
+	return 0;
+}
+
+/*
+ * A THP has a single DMA mapping. Mark the head address and clear the tails,
+ * so svm_range_dma_unmap_dev() unmaps it once with the right size.
+ */
+static void svm_migrate_dma_mark_thp(dma_addr_t *addr)
+{
+	addr[0] |= SVM_RANGE_DMA_THP;
+	memset(addr + 1, 0, (SVM_PMD_NR - 1) * sizeof(*addr));
+}
+
+/*
+ * Copy slots [start, end) between system pages @sys and VRAM pages @vram.
+ * Slots without a system DMA address have nothing to copy. SDMA needs
+ * contiguous VRAM, so each contiguous VRAM run is copied separately.
+ */
+static int
+svm_migrate_copy_pages(struct amdgpu_device *adev, dma_addr_t *sys, u64 *vram,
+		       u64 start, u64 end, enum MIGRATION_COPY_DIR direction,
+		       struct dma_fence **mfence)
+{
+	u64 i, nr;
+	int r;
+
+	for (i = start; i &lt; end; i += nr) {
+		nr = 1;
+		if (!sys[i])
+			continue;
+
+		while (i + nr &lt; end &amp;&amp; sys[i + nr] &amp;&amp;
+		       vram[i + nr] == vram[i + nr - 1] + PAGE_SIZE)
+			nr++;
+
+		r = svm_migrate_copy_memory_gart(adev, sys + i, vram + i, nr,
+						 direction, mfence);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+/*
+ * A reused svm_bo VRAM page may still be held by someone else, ex:
+ * (do_swap_page -&gt; svm_migrate_to_ram). Migrating to VRAM re-initializes
+ * the page and resets its refcount, so the other's put_page() would
+ * free it mid-migration. Report whether any of the @nr VRAM pages in @vram
+ * is still referenced.
+ *
+ * Check the folio, not the page: a tail page of a live device THP always
+ * has a zero refcount while its folio is held.
+ */
+static bool
+svm_migrate_vram_busy(struct amdgpu_device *adev, const u64 *vram, u64 nr)
+{
+	u64 l;</pre>
    </blockquote>
    same here, use u64 i;
    <blockquote type="cite" cite="mid:20261218164255.234115-4-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
+
+	for (l = 0; l &lt; nr; l++) {
+		struct page *page;
+
+		page = pfn_to_page(svm_migrate_addr_to_pfn(adev, vram[l]));
+		if (folio_ref_count(page_folio(page)))
+			return true;
+	}
+
+	return false;
+}
+
 static int
 svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 			 struct migrate_vma *migrate, struct dma_fence **mfence,
@@ -328,117 +428,137 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 	u64 npages = migrate-&gt;npages;
 	struct amdgpu_device *adev = node-&gt;adev;
 	struct dev_pagemap *pgmap = &amp;adev-&gt;kfd.pgmap;
-	struct device *dev = adev-&gt;dev;
 	struct amdgpu_res_cursor cursor;
+	dma_addr_t *src = scratch;
+	u64 *dst = (u64 *)(scratch + npages);
 	u64 mpages = 0;
-	dma_addr_t *src;
-	u64 *dst;
-	u64 i, j;
+	u64 i, l, nr;</pre>
    </blockquote>
    Use u64 i, j, nr; here.
    <blockquote type="cite" cite="mid:20261218164255.234115-4-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
+	u64 copied = 0;		/* slots below this are already copied */
 	int r = 0;
 
 	pr_debug(&quot;svms 0x%p [0x%lx 0x%lx 0x%llx]\n&quot;, prange-&gt;svms, prange-&gt;start,
 		 prange-&gt;last, ttm_res_offset);
 
-	src = scratch;
-	dst = (u64 *)(scratch + npages);
-
 	amdgpu_res_first(prange-&gt;ttm_res, ttm_res_offset,
 			 npages &lt;&lt; PAGE_SHIFT, &amp;cursor);
-	for (i = j = 0; (i &lt; npages) &amp;&amp; (mpages &lt; migrate-&gt;cpages); i++) {
+
+	/* cpages counts a compound entry once, and so does mpages */
+	for (i = 0; i &lt; npages &amp;&amp; mpages &lt; migrate-&gt;cpages; i += nr) {
 		struct page *spage = migrate_pfn_to_page(migrate-&gt;src[i]);
+		unsigned long pfn = svm_migrate_addr_to_pfn(adev, cursor.start);
+		bool thp_dst;
+
+		/*
+		 * Each iteration handles one entry of nr pages. An entry with
+		 * MIGRATE_PFN_COMPOUND is a 2MB system THP, or an empty 2MB
+		 * aligned range (no source page), and covers
+		 * SVM_PMD_NR slots. Any other entry is one page.
+		 */
+		nr = (thp_migration_supported() &amp;&amp;
+		     (migrate-&gt;src[i] &amp; MIGRATE_PFN_COMPOUND)) ?
+		     SVM_PMD_NR : 1;
+
+		/* HMM collects a compound entry only for a PMD inside the window */
+		if (WARN_ON_ONCE(i + nr &gt; npages)) {
+			r = -EINVAL;
+			goto out;
+		}
+
+		/*
+		 * A device THP needs a PMD aligned pfn and SVM_PMD_NR
+		 * pages inside the current VRAM block. Otherwise the driver
+		 * fills every dst slot with a 4K page, and HMM splits the
+		 * compound source.
+		 */
+		thp_dst = nr &gt; 1 &amp;&amp;
+			  cursor.size &gt;= PMD_SIZE &amp;&amp;
+			  IS_ALIGNED(pfn, SVM_PMD_NR);
+
+		/*
+		 * Every slot gets its own VRAM page, even if it is not
+		 * migrated. amdgpu_res_next() moves to the next VRAM block
+		 * when needed, so nr pages may cross blocks without extra
+		 * checks.
+		 */
+		for (l = 0; l &lt; nr; l++) {
+			dst[i + l] = cursor.start;
+			amdgpu_res_next(&amp;cursor, PAGE_SIZE);
+		}
+
+		/*
+		 * Skip the entry, leaving migrate-&gt;dst[i] empty so that
+		 * migrate_vma_pages() leaves it where it is, if HMM cannot
+		 * migrate it (e.g. the page is pinned or already in device
+		 * memory) or if any of its VRAM pages is busy. A compound
+		 * entry is all or nothing, see below.
+		 */
+		if (!(migrate-&gt;src[i] &amp; MIGRATE_PFN_MIGRATE) ||
+		    svm_migrate_vram_busy(adev, dst + i, nr))
+			continue;
 
-		if (migrate-&gt;src[i] &amp; MIGRATE_PFN_MIGRATE) {
-			dst[i] = cursor.start + (j &lt;&lt; PAGE_SHIFT);
-			migrate-&gt;dst[i] = svm_migrate_addr_to_pfn(adev, dst[i]);
+		if (thp_dst) {
+			/* All SVM_PMD_NR pages are in the current VRAM block */
+			svm_migrate_get_vram_page(prange, pfn, PMD_ORDER, pgmap);
+			migrate-&gt;dst[i] = migrate_pfn(pfn) | MIGRATE_PFN_COMPOUND;
+		} else {
 			/*
-			 * A reused svm_bo page may still be held by a CPU fault.
-			 * Reinitializing it would free it under this migration,
-			 * so leave this page in system memory.
+			 * No device THP: fall back to 4K pages. If the source
+			 * is compound, migrate_vma_pages() splits it and then
+			 * reads every tail dst slot without a NULL check, so
+			 * fill all of them.
 			 */
-			if (page_ref_count(pfn_to_page(migrate-&gt;dst[i]))) {
-				dst[i] = 0;
-				migrate-&gt;dst[i] = 0;
-				spage = NULL;
-			} else {
-				svm_migrate_get_vram_page(prange, migrate-&gt;dst[i], 0, pgmap);
-				migrate-&gt;dst[i] = migrate_pfn(migrate-&gt;dst[i]);
-				mpages++;
+			for (l = 0; l &lt; nr; l++) {
+				pfn = svm_migrate_addr_to_pfn(adev, dst[i + l]);
+				svm_migrate_get_vram_page(prange, pfn, 0, pgmap);
+				migrate-&gt;dst[i + l] = migrate_pfn(pfn);
 			}
 		}
-		if (spage &amp;&amp; !is_zone_device_page(spage)) {
-			src[i] = dma_map_page(dev, spage, 0, PAGE_SIZE,
-					      DMA_BIDIRECTIONAL);
-			r = dma_mapping_error(dev, src[i]);
-			if (r) {
-				src[i] = 0;
-				dev_err(dev, &quot;%s: fail %d dma_map_page\n&quot;,
-					__func__, r);
-				goto out_free_vram_pages;
-			}
-		} else {
-			if (j) {
-				r = svm_migrate_copy_memory_gart(
-						adev, src + i - j,
-						dst + i - j, j,
-						FROM_RAM_TO_VRAM,
-						mfence);
-				if (r)
-					goto out_free_vram_pages;
-				amdgpu_res_next(&amp;cursor, (j + 1) &lt;&lt; PAGE_SHIFT);
-				j = 0;
-			} else {
-				amdgpu_res_next(&amp;cursor, PAGE_SIZE);
-			}
+
+		/*
+		 * mpages counts entries, like cpages: a compound entry counts
+		 * once, whether it becomes a device THP or 4K pages.
+		 */
+		mpages++;
+
+		/*
+		 * A hole has no data to copy, but its VRAM page in
+		 * migrate-&gt;dst is still mapped by migrate_vma_pages().
+		 */
+		if (!spage)
 			continue;
-		}
 
-		pr_debug_ratelimited(&quot;dma mapping src to 0x%llx, pfn 0x%lx\n&quot;,
-				     src[i] &gt;&gt; PAGE_SHIFT, page_to_pfn(spage));
+		r = svm_migrate_dma_map(adev-&gt;dev, spage, src + i, nr);
+		if (r)
+			goto out;
+
+		pr_debug_ratelimited(&quot;dma mapping %lld pages, src to 0x%llx, pfn 0x%lx\n&quot;,
+				     nr, src[i] &gt;&gt; PAGE_SHIFT, page_to_pfn(spage));
 
-		/* accumulated j + 1 pages reach end of current drm_buddy_block */
-		if (j + 1 &gt;= (cursor.size &gt;&gt; PAGE_SHIFT)) {
-			r = svm_migrate_copy_memory_gart(adev, src + i - j,
-							 dst + i - j, j + 1,
-							 FROM_RAM_TO_VRAM,
-							 mfence);
+		/* Copy 4K pages in batches, and a THP right away */
+		if (i + nr - copied &gt;= SVM_PMD_NR) {
+			r = svm_migrate_copy_pages(adev, src, dst, copied, i + nr,
+						   FROM_RAM_TO_VRAM, mfence);
+			if (thp_migration_supported() &amp;&amp; nr &gt; 1)
+				svm_migrate_dma_mark_thp(src + i);
 			if (r)
-				goto out_free_vram_pages;
-			amdgpu_res_next(&amp;cursor, (j + 1) * PAGE_SIZE);
-			j = 0;
-		} else {
-			j++;
+				goto out;
+			copied = i + nr;
 		}
 	}
 
-	if (j &gt; 0)
-		r = svm_migrate_copy_memory_gart(adev, src + i - j, dst + i - j, j,
-					 FROM_RAM_TO_VRAM, mfence);
+	/* Only 4K pages can be left here; a THP is copied in the loop */
+	r = svm_migrate_copy_pages(adev, src, dst, copied, i, FROM_RAM_TO_VRAM,
+				   mfence);
 
-out_free_vram_pages:
+out:
 	if (r) {
 		pr_debug(&quot;failed %d to copy memory to vram\n&quot;, r);
-		for (i = 0; i &lt; npages &amp;&amp; mpages; i++) {
-			if (!dst[i])
-				continue;
-			svm_migrate_put_vram_page(adev, dst[i]);
-			migrate-&gt;dst[i] = 0;
-			mpages--;
-		}
+		svm_migrate_put_dst_pages(migrate, 0, npages);
 	}
 
 #ifdef DEBUG_FORCE_MIXED_DOMAINS
-	for (i = 0, j = 0; i &lt; npages; i += 4, j++) {
-		if (j &amp; 1)
-			continue;
-		svm_migrate_put_vram_page(adev, dst[i]);
-		migrate-&gt;dst[i] = 0;
-		svm_migrate_put_vram_page(adev, dst[i + 1]);
-		migrate-&gt;dst[i + 1] = 0;
-		svm_migrate_put_vram_page(adev, dst[i + 2]);
-		migrate-&gt;dst[i + 2] = 0;
-		svm_migrate_put_vram_page(adev, dst[i + 3]);
-		migrate-&gt;dst[i + 3] = 0;
-	}
+	for (i = 0; i &lt; npages; i += 8)
+		svm_migrate_put_dst_pages(migrate, i, min(i + 4, npages));
 #endif
 
 	return r;
@@ -495,6 +615,7 @@ svm_migrate_vma_to_vram(struct kfd_node *node, struct svm_range *prange,
 	struct kfd_process_device *pdd;
 	struct dma_fence *mfence = NULL;
 	struct migrate_vma migrate = { 0 };
+	bool is_private_device = false;
 	unsigned long cpages = 0;
 	unsigned long mpages = 0;
 	dma_addr_t *scratch;
@@ -507,11 +628,18 @@ svm_migrate_vma_to_vram(struct kfd_node *node, struct svm_range *prange,
 	if (svm_range_window_resident(node, prange, start, end))
 		return 0;
 
+	is_private_device = svm_is_private_zone(adev);
+
 	memset(&amp;migrate, 0, sizeof(migrate));
 	migrate.vma = vma;
 	migrate.start = start;
 	migrate.end = end;
 	migrate.flags = MIGRATE_VMA_SELECT_SYSTEM;
+
+	if (thp_migration_supported() &amp;&amp; is_private_device &amp;&amp;
+	    ((end - start) &gt;&gt; PAGE_SHIFT) &gt;= SVM_PMD_NR)
+		migrate.flags = migrate.flags | MIGRATE_VMA_SELECT_COMPOUND;
+</pre>
    </blockquote>
    <br>
    How about introducing a common helper for the compound migration
    eligibility checks? We can reuse it in both
    svm_migrate_vma_to_vram() and svm_migrate_vma_to_ram().<br>
    <br>
    <br>
    static bool svm_migrate_thp_supported(struct amdgpu_device *adev,
    u64 npages)<br>
    {<br>
    &nbsp; &nbsp; return thp_migration_supported() &amp;&amp;<br>
    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;adev-&gt;kfd.pgmap.type == MEMORY_DEVICE_PRIVATE
    &amp;&amp;<br>
    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;npages &gt;= SVM_PMD_NR;<br>
    }<br>
    <br>
    Then simply use:<br>
    <br>
    &nbsp; &nbsp; if (svm_migrate_thp_supported(adev, npages))<br>
    &nbsp; &nbsp; &nbsp; &nbsp; migrate.flags |= MIGRATE_VMA_SELECT_COMPOUND;<br>
    <br>
    With the GPU page table walk removed as suggested in my previous
    review, we can also drop svm_is_private_zone() and its stub.<br>
    <br>
    <blockquote type="cite" cite="mid:20261218164255.234115-4-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
 	migrate.pgmap_owner = SVM_ADEV_PGMAP_OWNER(adev);
 
 	buf = kvcalloc(npages,
@@ -685,95 +813,130 @@ static void svm_migrate_folio_free(struct folio *folio)
 	}
 }
 
+/*
+ * Allocate, DMA map and publish one system page of @order as the destination
+ * of slot @idx. On error nothing is left behind for this slot.
+ */
+static int
+svm_migrate_add_sys_page(struct device *dev, struct migrate_vma *migrate,
+			 dma_addr_t *dst, u64 idx, unsigned int order)
+{
+	struct page *dpage;
+	int r;
+
+	dpage = svm_migrate_get_sys_page(migrate-&gt;vma,
+					 migrate-&gt;start + (idx &lt;&lt; PAGE_SHIFT),
+					 order);
+	if (!dpage)
+		return -ENOMEM;
+
+	r = svm_migrate_dma_map(dev, dpage, dst + idx, 1ULL &lt;&lt; order);
+	if (r) {
+		unlock_page(dpage);
+		put_page(dpage);
+		return r;
+	}
+
+	migrate-&gt;dst[idx] = migrate_pfn(page_to_pfn(dpage));
+	if (order)
+		migrate-&gt;dst[idx] |= MIGRATE_PFN_COMPOUND;
+
+	return 0;
+}
+
 static int
 svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
 			struct migrate_vma *migrate, struct dma_fence **mfence,
 			dma_addr_t *scratch, u64 npages)
 {
 	struct device *dev = adev-&gt;dev;
-	struct page *dpage = NULL;
-	dma_addr_t *dst;
-	u64 *src;
-
-	u64 i = 0, j;
-	u64 addr;
+	dma_addr_t *dst = scratch;
+	u64 *src = (u64 *)(scratch + npages);
+	u64 i, l, nr;</pre>
    </blockquote>
    u64 i, j, nr;
    <blockquote type="cite" cite="mid:20261218164255.234115-4-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
+	u64 copied = 0;		/* slots below this are already copied */
 	int r = 0;
 
 	pr_debug(&quot;svms 0x%p [0x%lx 0x%lx]\n&quot;, prange-&gt;svms, prange-&gt;start,
 		 prange-&gt;last);
 
-	addr = migrate-&gt;start;
-
-	src = (u64 *)(scratch + npages);
-	dst = scratch;
+	for (i = 0; i &lt; npages; i += nr) {
+		struct page *spage = migrate_pfn_to_page(migrate-&gt;src[i]);
+		bool thp_dst;
 
-	for (i = 0, j = 0; i &lt; npages; i++, addr += PAGE_SIZE) {
-		struct page *spage;
+		/*
+		 * Each iteration handles one entry of nr pages. An entry with
+		 * MIGRATE_PFN_COMPOUND is a 2MB device THP, or an empty 2MB
+		 * aligned range (no source page), and covers
+		 * SVM_PMD_NR slots. Any other entry is one page.
+		 */
+		nr = (thp_migration_supported() &amp;&amp;
+		     (migrate-&gt;src[i] &amp; MIGRATE_PFN_COMPOUND))
+		     ? SVM_PMD_NR : 1;
+
+		/* HMM collects a compound entry only for a PMD inside the window */
+		if (WARN_ON_ONCE(i + nr &gt; npages)) {
+			r = -EINVAL;
+			goto out;
+		}
 
-		spage = migrate_pfn_to_page(migrate-&gt;src[i]);
+		/*
+		 * No device page here (not collected by HMM, or a hole):
+		 * leave migrate-&gt;dst[i] empty so the address stays as it is.
+		 */
 		if (!spage || !is_zone_device_page(spage)) {
 			pr_debug(&quot;invalid page. Could be in CPU already svms 0x%p [0x%lx 0x%lx]\n&quot;,
 				 prange-&gt;svms, prange-&gt;start, prange-&gt;last);
-			if (j) {
-				r = svm_migrate_copy_memory_gart(adev, dst + i - j,
-								 src + i - j, j,
-								 FROM_VRAM_TO_RAM,
-								 mfence);
-				if (r)
-					goto out_oom;
-				j = 0;
-			}
 			continue;
 		}
-		src[i] = svm_migrate_addr(adev, spage);
-		if (j &gt; 0 &amp;&amp; src[i] != src[i - 1] + PAGE_SIZE) {
-			r = svm_migrate_copy_memory_gart(adev, dst + i - j,
-							 src + i - j, j,
-							 FROM_VRAM_TO_RAM,
-							 mfence);
-			if (r)
-				goto out_oom;
-			j = 0;
-		}
-
-		dpage = svm_migrate_get_sys_page(migrate-&gt;vma, addr, 0);
-		if (!dpage) {
-			pr_debug(&quot;failed get page svms 0x%p [0x%lx 0x%lx]\n&quot;,
-				 prange-&gt;svms, prange-&gt;start, prange-&gt;last);
-			r = -ENOMEM;
-			goto out_oom;
-		}
 
-		dst[i] = dma_map_page(dev, dpage, 0, PAGE_SIZE, DMA_BIDIRECTIONAL);
-		r = dma_mapping_error(dev, dst[i]);
-		if (r) {
-			dev_err(adev-&gt;dev, &quot;%s: fail %d dma_map_page\n&quot;, __func__, r);
-			dst[i] = 0;
-			goto out_oom;
-		}
+		/*
+		 * A device folio is contiguous in VRAM: all SVM_PMD_NR
+		 * pages of a compound entry are in the same VRAM block.
+		 */
+		for (l = 0; l &lt; nr; l++)
+			src[i + l] = svm_migrate_addr(adev, spage) + (l &lt;&lt; PAGE_SHIFT);
 
-		pr_debug_ratelimited(&quot;dma mapping dst to 0x%llx, pfn 0x%lx\n&quot;,
-				     dst[i] &gt;&gt; PAGE_SHIFT, page_to_pfn(dpage));
+		thp_dst = thp_migration_supported() &amp;&amp; nr &gt; 1 &amp;&amp;
+			  IS_ALIGNED(page_to_pfn(spage), SVM_PMD_NR) &amp;&amp;
+			  IS_ALIGNED(migrate-&gt;start + (i &lt;&lt; PAGE_SHIFT),
+				     PMD_SIZE) &amp;&amp;
+			  !svm_migrate_add_sys_page(dev, migrate, dst, i,
+						    PMD_ORDER);
 
-		migrate-&gt;dst[i] = migrate_pfn(page_to_pfn(dpage));
+		/*
+		 * Without a THP destination, use 4K pages. If the source is
+		 * compound, migrate_vma_pages() splits it and then reads every
+		 * tail dst slot without a NULL check, so fill all of them.
+		 */
+		for (l = 0; !thp_dst &amp;&amp; l &lt; nr; l++) {
+			r = svm_migrate_add_sys_page(dev, migrate, dst, i + l, 0);
+			if (r) {
+				pr_debug(&quot;failed %d get page svms 0x%p [0x%lx 0x%lx]\n&quot;,
+					 r, prange-&gt;svms, prange-&gt;start, prange-&gt;last);
+				goto out;
+			}
+		}
 
-		dpage = NULL;
-		j++;
+		/* Copy 4K pages in batches, and a THP right away */
+		if (i + nr - copied &gt;= SVM_PMD_NR) {
+			r = svm_migrate_copy_pages(adev, dst, src, copied, i + nr,
+						   FROM_VRAM_TO_RAM, mfence);
+			if (thp_dst)
+				svm_migrate_dma_mark_thp(dst + i);
+			if (r)
+				goto out;
+			copied = i + nr;
+		}
 	}
 
-	if (j &gt; 0)
-		r = svm_migrate_copy_memory_gart(adev, dst + i - j, src + i - j, j,
-						 FROM_VRAM_TO_RAM, mfence);
-out_oom:
+	/* Only 4K pages can be left here; a THP is copied in the loop */
+	r = svm_migrate_copy_pages(adev, dst, src, copied, npages,
+				   FROM_VRAM_TO_RAM, mfence);
+
+out:
 	if (r) {
 		pr_debug(&quot;failed %d copy to ram\n&quot;, r);
 
-		/* first release current dpage when dma_map_page fail */
-		if (dpage) {
-			unlock_page(dpage);
-			put_page(dpage);
-		}
-
 		/*
 		 * Copies queued before the failure may still be writing into
 		 * the destination pages. Wait for the last SDMA fence (copies
@@ -785,23 +948,9 @@ svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
 			dma_fence_put(*mfence);
 		}
 
-		/* release previous allocated sys pages and unmap dma address */
-		while (i--) {
-
-			if (dst[i]) {
-				dma_unmap_page(dev, dst[i], PAGE_SIZE,
-					       DMA_BIDIRECTIONAL);
-				dst[i] = 0;
-			}
-
-			dpage = migrate_pfn_to_page(migrate-&gt;dst[i]);
-			if (!dpage)
-				continue;
-
-			unlock_page(dpage);
-			put_page(dpage);
-			migrate-&gt;dst[i] = 0;
-		}
+		/* unmap dma address and release the allocated sys pages */
+		svm_range_dma_unmap_dev(dev, dst, 0, npages);
+		svm_migrate_put_dst_pages(migrate, 0, npages);
 	}
 
 	return r;
@@ -834,6 +983,7 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
 	unsigned long cpages = 0;
 	unsigned long mpages = 0;
 	struct amdgpu_device *adev = node-&gt;adev;
+	bool is_private_device = false;
 	struct kfd_process_device *pdd;
 	struct dma_fence *mfence = NULL;
 	struct migrate_vma migrate = { 0 };
@@ -841,6 +991,8 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
 	void *buf;
 	int r = -ENOMEM;
 
+	is_private_device = svm_is_private_zone(adev);
+
 	memset(&amp;migrate, 0, sizeof(migrate));
 	migrate.vma = vma;
 	migrate.start = start;
@@ -851,6 +1003,10 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
 	else
 		migrate.flags = MIGRATE_VMA_SELECT_DEVICE_PRIVATE;
 
+	if (thp_migration_supported() &amp;&amp; is_private_device &amp;&amp;
+	    ((end - start) &gt;&gt; PAGE_SHIFT) &gt;= SVM_PMD_NR)
+		migrate.flags = migrate.flags | MIGRATE_VMA_SELECT_COMPOUND;
+</pre>
    </blockquote>
    &nbsp; &nbsp; if (svm_migrate_thp_supported(adev, npages))<br>
    &nbsp; &nbsp; &nbsp; &nbsp; migrate.flags |= MIGRATE_VMA_SELECT_COMPOUND;<br>
    <br>
    Regards,<br>
    Philip
    <blockquote type="cite" cite="mid:20261218164255.234115-4-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
 	buf = kvcalloc(npages,
 		       2 * sizeof(*migrate.src) + sizeof(u64) + sizeof(dma_addr_t),
 		       GFP_KERNEL);
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------578VNpTmfYrKbw0xWVHSTAKC--
