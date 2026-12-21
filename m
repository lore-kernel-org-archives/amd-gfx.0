Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8C5606A337
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 15:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EUBxvHCC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0859810E4A7;
	Mon, 21 Dec 2026 15:54:49 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012029.outbound.protection.outlook.com [52.101.48.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8285410E4A7
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 15:54:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hb3HMHmER3BLagov4gBJ5jV7I0yEoFba3+mQzSB54xyynwG6g8w3KkR+jSlXoONlQlFXJDMQr7ATfK/YY7hCZYISAY8ulRNgGN28ORU4PckulcpehZMdmadeWhyDGl9TnrGl4Nccc+ufiwBIFohNieFd0BIhoUxcZw5gwirj3CfA30pnewz29WsaZjJx1x58B39WzJdsoeM0ELDcItVsgV67ktzvKXRpJ+1uRkZmwh16yGYDmGokveePbCoatueauxe1oaTFsGbZGHDL7+saOa9wfqczbdZxaV11bJiicRSXTDwWazXVXi5k6d4hOE292c9oKinFzBtJbVzwP2tsAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MmVBf7oSOkEdM0Sn43sXIE+5O74QM+lER+iDltQwMpk=;
 b=IcVUEC6+S0lnFTsmb9cbkD3ONjroVF0DxCxCd0Fcj+Y84mhBBTS5mg1bOVWlqt4IGOEBh50r54ZDMCjFMwvXYEQqfnDW84OGxwiIdiTPPcPyfTcIirgNYxGKlcwtlo6jWsBPFsE7wN8dQ4+o4PUZowQW4LYxz6I1nvFmfFBtEZ5LyaRShNgPOp6n1yNs3SagJjKjY//XqFXAXFGpa5LtnctduVGT4jEvlJ0Xf5vKv5x8HwvK68Ulcs1e2qtGs/Eex8mvxknpLwRBsUNgLriFoBmLjOd7lf1yb5dV+C+FhU8cVdY/ztP8tjZutjVpZIeOWnX7zm9fb0/bp6cOuKrFkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MmVBf7oSOkEdM0Sn43sXIE+5O74QM+lER+iDltQwMpk=;
 b=EUBxvHCCcL+1VZ8yloooscVWCeHqrasdQ0SvN0XGswlFjg+uQtqp+H70V2xZp45ZxqCzf7GUNw3LYX0QgtPIuH3/DBbBcHE5s+rklvkiCzCbJD9Hp/tpIx0CbGMgLN3sTEHIYwH+Sl93FZJAlAk6HY80Ik71HYvj/IB9FEdnF2E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by DS4PR12MB9681.namprd12.prod.outlook.com (2603:10b6:8:281::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 15:54:38 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 15:54:37 +0000
Content-Type: multipart/alternative;
 boundary="------------igQ9ajlUt00xtcyBKXlAG60x"
Message-ID: <5d5791f9-3404-45ce-8a67-af20fad48ecd@amd.com>
Date: Mon, 21 Dec 2026 10:54:36 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 1/3] drm/amdkfd: Add awareness of THP of device and
 system RAM in kfd svm driver
To: "Xiaogang.Chen" <xiaogang.chen@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261218164255.234115-1-xiaogang.chen@amd.com>
 <20261218164255.234115-2-xiaogang.chen@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261218164255.234115-2-xiaogang.chen@amd.com>
X-ClientProxiedBy: YT4PR01CA0227.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::20) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|DS4PR12MB9681:EE_
X-MS-Office365-Filtering-Correlation-Id: bbd2af41-3aaa-4dce-d3ae-08df5f7ab733
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261022113327099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261102130727099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|6133799003|56012099006|4143699003|11063799006|8096899003;
X-Microsoft-Antispam-Message-Info: AV3uJ3s0H6apiw3azyBn3jDT1NxxIOZhUk5jng4lk61A62aquJUZx3X5q9Rn9Ku3BOQyHmQiJBtu2Fau9hYS4PENoMEPGT6aqyAWyXRf7jFQtK4gj1C/IC0Hma+Y+YXG4xfeOTVC957Ro1p+5faH+i9lvyrsAk3i98r1j46EoQeDeqW/obLKBkDNXGdVPg7We4DmVsduIXwZ+JJD95HOaM2dcP74KBsqERb6Lwd+ZoGnw0m/jRaV5i+TZvAi7FJR4AOwSsmBKr3EbtwvlgPi/gk9ar6leSwwFNsQHu89VoK0W27vFU/nmzapigJVN7xGA8C046fKzxjS956ZxE7WFL4brx0trzAwrdnBxMwCmU1M55UWc5Ofsmmo6ToxWtMDGkQ9LoMaq3TqvbkGzzQ/of/MPKd/A4Eh/zHm4IhI+gk+c+qKZV714oHN4vajSB0uIh4a+IvMv9RsngCDhoXJG2+eVvfs5+gS1Oi07gXifyBjq0iUL6ZuOg0SQLx6hWcIKNMy31R80U+VR/USWP9ZYm05468gm+UOyjXJHIa0R26J/92/nZH598NgLttl6m/W89EM43MBAAxgO/5BSWB15ZG+pDx2RhuFSLmYclNuPoCWa4uA3JxbTvrxveDROkaZ7/qNnr7hk5cnP2fjSpA/f6pW+l0BASv5QgRVmGmwv0M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261022113327099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aEtaTTBBcWpEbXVpK2dyc2hlbVdrVk1UbE0vLzBSWUh4VHhGanYyajd5bFhh?=
 =?utf-8?B?NW9EZHNYTUtITW9SREVEazd0Vk9uamN5THNMODlnc0d3SENPMTRRS2xCV2sv?=
 =?utf-8?B?OUlmS3F5Ym1kUDJEaU80MmN3eGp5OWZIUnc5Kzh4Qm5sSmtVc0xyWDZhYlhN?=
 =?utf-8?B?SGFBOC9WdnNUNHNNWmw1SjRaZkdYN1hPVmlBT2p4MHJYOWFKSnBRTnRUb3cr?=
 =?utf-8?B?M0RvbnNQOGZIWjMvNEpYNVdPeWxMNkp1dHJGRmo2azF6WjhHMTE4cWVWZDlF?=
 =?utf-8?B?a3I4aGpsM0t2THU2TGViNGdFZ0JOT3JmUXNtcnRtZ0poTTk5ZUtoYW1mZVA1?=
 =?utf-8?B?cHRyQWxHYm1HUjY1a1JDSWxwSmZ2U2FFYzVIejFid1ZnL3FraG11WEpmZkRY?=
 =?utf-8?B?djVYTWIyNmhqMjM4dDJIYzJtZzE0UWtUc1FteVc4SG1vOS9BZm5adHFJQ2RE?=
 =?utf-8?B?QXBPMmJCVTNldnFycU1QWGV5alAxOEoyS1B0T2F3dStkeFhydEJmODQrci9M?=
 =?utf-8?B?dnQ2K1Q2RDJKRVpNQXp6dVZGemdZV0loZUw4QjhReTZ5SHYwQXYyN0dZZXRP?=
 =?utf-8?B?cHFYNHg3L283ZThXc01OQytFYWdIN3gyLzFNeWdZQk1tVWxQcGNhclZzWXl3?=
 =?utf-8?B?VDRLWTZaakZ2M0xXMElsUEVQWW9VblpWcWhXU1F5MC9FbFNRZ3RucnVSUnNH?=
 =?utf-8?B?Y29IZ1BEQnk1akIrOHgzbUltREhCOG83OXcxVWRERGNCYXlNNjZxNTZCRXFR?=
 =?utf-8?B?TWxBY0t0WGI1SGgyS1kwSjRqVGFEeTJnSFprWW1Yb0V6aUNvRlFBWU5ONU5O?=
 =?utf-8?B?SUkxMUhDWUhZcFJJUnFyQ3hrTkhWalRxTm5rMmNoeDJLQ0RPZGhzYnBSY0E4?=
 =?utf-8?B?VkZxdVBNTFRkcVlPSThuNUFWWmxYVndZRGVPcWR3dnhtWGtGUWNWNWM5Y0Fs?=
 =?utf-8?B?eG82ZVIxODNPeUhRYm1acTRVMXFEcElha3dwV25DbGtHdFVQaEJLQ3A1WEhJ?=
 =?utf-8?B?QUw5Q3JFeWZxTmU2ZytGN0hsbk1WNEdMT3VkYUpyOTl3Yk5qK3NJTjdwSXVV?=
 =?utf-8?B?Qmo1Zm1IWm1ZbGFwUnlWR1B3Y1BMMnZPSE5Ldk9qNGVjSmRhamsrdEdzVGpZ?=
 =?utf-8?B?VWxlblJuV3U4TnloL3drb3EyeDVCYUxBcjhTVEJhZGJjem4yQS9lUUVteUJU?=
 =?utf-8?B?MnY2amNjRnB3Y1ZHNWlpVElpdVFUQ3JzZ2hQaWJ4bndZaEtxNHF3cUxXRk9t?=
 =?utf-8?B?d0pMZUwwQTFhTXRTdlk1WnFlaHVXellTRFIrSTZHNWtuTEE1VkF6emFBZS91?=
 =?utf-8?B?UFpGSWxSVW45WGJBV0ZPZXA4U1ZlQi95cE4rSnZpWE1MaWZ6dGdsbU9DdDFu?=
 =?utf-8?B?VVRBNWtzanBuNVdKazJnL090ZjJrOWQ2U0RGOEN4QUY4NnJkSGJ6ZE0ycmlr?=
 =?utf-8?B?SVh5UEh5eXNBUXNhYS9iZnFKRVdlOEViVkpYTXYweDRwSlNSSTZLaGNwRVZB?=
 =?utf-8?B?c0VZT29IaUhxck95SElaU01jRTRia1RyMlNoSWtoRVlpUzdjQU04NkxGTTJR?=
 =?utf-8?B?UklqTXdyQytXZWtyT3ZqMUIveFk1aWRYdUk3S1JBOHdsWmVVVHBlWklENFAy?=
 =?utf-8?B?dXlnaWhkVldKczAreEtDOUlDVk12aTR4eGZuWUZLdnZvRC9RczFYRXRNY055?=
 =?utf-8?B?cGJvUVNtMFE5Y1ZVbjZ0NUI0TGdvdGNrYlBiQk1ydlFxWTAvVWRKZjBVcm50?=
 =?utf-8?B?Mmlqa0NjMDhzZU5PMEZmNy9mTDQ0QnM2dmdkM0V6ZnZpZ3YvRXNiUS9WT0Uy?=
 =?utf-8?B?VG05dThXN0MweXR6QkhvVXh0dXJiSTlHYUE3dEl5TDljRHh3U3JrR0xzaTkx?=
 =?utf-8?B?N1FKTlllVG1Hc3JKZWxMcWp5aDgzS1lDQkFQeGlKVkd3QVl3YzkrMXg1dFcz?=
 =?utf-8?B?S3dvL2dENktCSGdvR1RJMCsxTENVRlhWRGxSaVQycGs2OVUxL00vOVQ3K29C?=
 =?utf-8?B?Qm5UNlFPbU5iOFNIaUtRbjRxNjJGVXRYbmdyUkY1RG9MUDkvekNyUHR4M09R?=
 =?utf-8?B?Z1krOVI1L1AyVU5aeFRqVng1aDZWcGhoQTlranFUWU1IWWdxSjh5T0EvaVNp?=
 =?utf-8?B?T3huOUtCa0tiN1lZbk1Nbk9rZ08xSFpnRzh2M0NheTdabGpKV0hDZGhYcWxr?=
 =?utf-8?B?a2VFeEEzUUNEa3RXQ0ZRdTg5bVovK0Q3c3pNT3hLOEo4RjROS2F6T2FEQmdk?=
 =?utf-8?B?OGNKWXpERWtEbVJGYzVVVnk5QnpXcnZ1c2trd3I3RC9kR2JVVGZ0REwxa3Jn?=
 =?utf-8?Q?MQ1UWfDnjVxNxQmisw?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbd2af41-3aaa-4dce-d3ae-08df5f7ab733
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:54:37.6862 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5H/6hpqNHZTdwD3Ir7M6JBhzJhlxWYQdyz27PF5wW7rjUZInlIyMoS/wbJsV/o3N
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9681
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

--------------igQ9ajlUt00xtcyBKXlAG60x
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 2026-12-18 11:42, Xiaogang.Chen wrote:
> From: Xiaogang Chen<xiaogang.chen@amd.com>
>
> Extend kfd/svm functions to allocate HPAGE_PMD_SIZE based device memory by
> buddy allocator, each drm_buddy_block is HPAGE_PMD_SIZE aligned; and to
> allocate THP system ram by vma_alloc_folio.
>
> Introduce SVM_RANGE_DMA_THP flag that indicates dma map of THP. THP dma
> addresss will use this flag.
>
> Add dev_pagemap_ops->folio_split callback that is called by folio_split when
> core MM splits device memory folio.
>
> Reset compound folio of device memory after it got released from core HMM.
> So, TTM can reuse this VRAM as 4K pages on next range.
Please remove this paragraph since the corresponding reset function has 
been removed.
>
> These are preparations for following support for (THP) migration of zone
> device-private memory, no function change.
>
> Signed-off-by: Xiaogang Chen<xiaogang.chen@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 90 +++++++++++++++++++++---
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c     | 43 +++++++++--
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.h     |  5 ++
>   3 files changed, 120 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> index 18652ecc0eb9..09e5eba94ed2 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> @@ -219,16 +219,23 @@ svm_migrate_addr_to_pfn(struct amdgpu_device *adev, unsigned long addr)
>   }
>   
>   static void
> -svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn)
> +svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn,
> +			   int order, struct dev_pagemap *pgmap)
>   {
> -	struct page *page;
> +	struct page *page = pfn_to_page(pfn);
>   
> -	page = pfn_to_page(pfn);
> -	svm_range_bo_ref(prange->svm_bo);
> +	/* Init this pfn, not page_folio() — that follows
> +	 * a leftover tail to the old head.
> +	 */
> +	zone_device_folio_init((struct folio *)page, pgmap, order);
Please add a blank line after zone_device_folio_init() for readability.
> +	/* folio_set_zone_device_data restricts to device private folio
> +	 * set page->zone_device_data directly
> +	 */
>   	page->zone_device_data = prange->svm_bo;
> -	zone_device_page_init(page, page_pgmap(page), 0);
> +	svm_range_bo_ref(prange->svm_bo);
>   }
>   
> +
>   static void
>   svm_migrate_put_vram_page(struct amdgpu_device *adev, unsigned long addr)
>   {
> @@ -249,11 +256,45 @@ svm_migrate_addr(struct amdgpu_device *adev, struct page *page)
>   }
>   
>   static struct page *
> -svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long addr)
> +svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long addr,
> +			  unsigned long order)
>   {
>   	struct page *page;
>   
> -	page = alloc_page_vma(GFP_HIGHUSER, vma, addr);
> +	if (order) {
> +#ifdef CONFIG_TRANSPARENT_HUGEPAGE
A nonzero order is only passed when thp_migration_supported() returns 
true, which already implies that CONFIG_TRANSPARENT_HUGEPAGE is enabled. 
In kernel config:

               select ARCH_ENABLE_THP_MIGRATION if X86_64 && 
TRANSPARENT_HUGEPAGE

so thp_migration_supported() means CONFIG_TRANSPARENT_HUGEPAGE is 
enabled too, please remove it

> +		struct folio *folio;
> +		gfp_t gfp;
> +
> +		/*
> +		 * Honour MADV_NOHUGEPAGE and prctl(PR_SET_THP_DISABLE). The
> +		 * sysfs THP policy (thp_vma_allowable_orders()) and
> +		 * vma_thp_gfp_mask() are not exported to modules.
> +		 */
> +		if (vma_thp_disabled(vma, vma->vm_flags, false))
> +			return NULL;
> +
I haven't seen applications explicitly setting MADV_NOHUGEPAGE for SVM 
allocations, but it makes sense to keep this check to respect the 
application's THP policy. Guard vma_thp_disabled with macro to avoid 
compile issue:

#ifdef CONFIG_TRANSPARENT_HUGEPAGE
     if (vma_thp_disabled(vma, vma->vm_flags, false))
         return NULL;
#endif
> +		/*
> +		 * Used by every VRAM to RAM migration (CPU/GPU fault,
> +		 * prefetch, TTM eviction), and the caller falls back to 4K
> +		 * pages on failure. Fail fast like the default "madvise"
> +		 * defrag policy: no direct reclaim or compaction unless the
> +		 * VMA asked for huge pages. Eviction in particular runs under
> +		 * memory pressure, where compaction stalls are most costly.
> +		 */
> +		gfp = GFP_TRANSHUGE_LIGHT;
> +		if (vma->vm_flags & VM_HUGEPAGE)
> +			gfp |= __GFP_DIRECT_RECLAIM;
> +
I agree with using GFP_TRANSHUGE_LIGHT instead of GFP_HIGHUSER for 2 MB 
page allocations. GFP_HIGHUSER does not include __GFP_NOWARN, so 
high-order allocation failures may generate unnecessary kernel warning 
backtraces. It also enables reclaim, which may introduce additional 
allocation latency and page migration.

However, I am concerned about adding __GFP_DIRECT_RECLAIM when 
VM_HUGEPAGE is set.

The Thunk already calls madvise(..., MADV_HUGEPAGE) for SVM allocations 
of 2 MB or larger in relevant allocation paths, so this condition may be 
true for most large SVM allocations.

Under memory fragmentation, __GFP_DIRECT_RECLAIM can trigger direct 
compaction, which may migrate other system pages belonging to GPU-mapped 
SVM ranges. This can trigger MMU notifier invalidations and additional 
KFD queue evictions, potentially impacting application performance.

We have previously recommended disabling THP defrag through sysfs when 
THP-related page migration causes performance regressions. Explicitly 
enabling direct reclaim here would allow synchronous compaction 
regardless of the system THP defrag policy.

Since we already support falling back to 4 KB pages, would it be better 
to use GFP_TRANSHUGE_LIGHT only and avoid direct reclaim and compaction 
for high-order allocations?

> +		folio = vma_alloc_folio(gfp, order, vma, addr);
> +		page = folio ? folio_page(folio, 0) : NULL;
> +#else
> +		return NULL;
> +#endif
> +	} else {
> +		page = alloc_page_vma(GFP_HIGHUSER, vma, addr);
> +	}
> +
>   	if (page)
>   		lock_page(page);
>   
> @@ -267,8 +308,14 @@ static unsigned long svm_migrate_successful_pages(struct migrate_vma *migrate)
>   
>   	for (i = 0; i < migrate->npages; i++) {
>   		if (migrate->dst[i] & MIGRATE_PFN_VALID &&
> -		    migrate->src[i] & MIGRATE_PFN_MIGRATE)
> -			mpages++;
> +		    migrate->src[i] & MIGRATE_PFN_MIGRATE) {
> +
> +			if (thp_migration_supported() &&
> +			    migrate->dst[i] & MIGRATE_PFN_COMPOUND)
> +				mpages += SVM_PMD_NR;
> +			else
> +				mpages++;
> +		}
>   	}
>   	return mpages;
>   }
> @@ -280,6 +327,7 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
>   {
>   	u64 npages = migrate->npages;
>   	struct amdgpu_device *adev = node->adev;
> +	struct dev_pagemap *pgmap = &adev->kfd.pgmap;
>   	struct device *dev = adev->dev;
>   	struct amdgpu_res_cursor cursor;
>   	u64 mpages = 0;
> @@ -312,7 +360,7 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
>   				migrate->dst[i] = 0;
>   				spage = NULL;
>   			} else {
> -				svm_migrate_get_vram_page(prange, migrate->dst[i]);
> +				svm_migrate_get_vram_page(prange, migrate->dst[i], 0, pgmap);
>   				migrate->dst[i] = migrate_pfn(migrate->dst[i]);
>   				mpages++;
>   			}
> @@ -625,6 +673,7 @@ svm_migrate_ram_to_vram(struct svm_range *prange, uint32_t best_loc,
>   	return r < 0 ? r : 0;
>   }
>   
> +/* folio can be compound folio or single page */
>   static void svm_migrate_folio_free(struct folio *folio)
>   {
>   	struct page *page = &folio->page;
> @@ -687,7 +736,7 @@ svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
>   			j = 0;
>   		}
>   
> -		dpage = svm_migrate_get_sys_page(migrate->vma, addr);
> +		dpage = svm_migrate_get_sys_page(migrate->vma, addr, 0);
>   		if (!dpage) {
>   			pr_debug("failed get page svms 0x%p [0x%lx 0x%lx]\n",
>   				 prange->svms, prange->start, prange->last);
> @@ -1102,9 +1151,28 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
>   	return r ? VM_FAULT_SIGBUS : 0;
>   }
>   
> +static void svm_migrate_folio_split(struct folio *head, struct folio *tail)
> +{
> +	struct svm_range_bo *svm_bo;
> +
> +	if (tail == NULL)
> +		return;
> +
> +	tail->pgmap = head->pgmap;
> +	tail->mapping = head->mapping;
> +
> +	/* folio_zone_device_data and folio_set_zone_device_data restrict
> +	 * to device private folio, set values directly
> +	 */
> +	svm_bo = head->page.zone_device_data;
> +	tail->page.zone_device_data = svm_bo;
> +	svm_range_bo_ref(svm_bo);
> +}
> +
>   static const struct dev_pagemap_ops svm_migrate_pgmap_ops = {
>   	.folio_free		= svm_migrate_folio_free,
>   	.migrate_to_ram		= svm_migrate_to_ram,
> +	.folio_split		= svm_migrate_folio_split,
>   };
>   
>   /* Each VRAM page uses sizeof(struct page) on system memory */
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> index fe4e33e06a6a..fc1ac33d6c4e 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -165,6 +165,7 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
>   	dma_addr_t *addr = prange->dma_addr[gpuidx];
>   	struct device *dev = adev->dev;
>   	void *zone_device_data;
> +	struct folio *folio;
>   	struct page *page;
>   	int i, r;
>   
> @@ -190,8 +191,9 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
>   			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
>   
>   		page = hmm_pfn_to_page(hmm_pfns[i]);
> +		folio = page_folio(page);
>   		if (zone_device_data && is_zone_device_page(page) &&
> -		    page->zone_device_data == zone_device_data) {
> +		    folio->page.zone_device_data == zone_device_data) {
>   			struct amdgpu_device *bo_adev = prange->svm_bo->node->adev;
>   
>   			addr[i] = (hmm_pfns[i] << PAGE_SHIFT) +
> @@ -267,7 +269,16 @@ void svm_range_dma_unmap_dev(struct device *dev, dma_addr_t *dma_addr,
>   		if (!svm_is_valid_dma_mapping_addr(dev, dma_addr[i]))
>   			continue;
>   		pr_debug_ratelimited("unmap 0x%llx\n", dma_addr[i] >> PAGE_SHIFT);
> -		dma_unmap_page(dev, dma_addr[i], PAGE_SIZE, dir);
> +
> +		/* dma unmap of THP */
> +		if (thp_migration_supported() && dma_addr[i] & SVM_RANGE_DMA_THP) {
> +			dma_addr[i] &= ~SVM_RANGE_DMA_THP;
> +			dma_unmap_page(dev, dma_addr[i], PAGE_SIZE*SVM_PMD_NR,
> +				       DMA_BIDIRECTIONAL);
Please use dir here for consistency with the regular page DMA unmap 
path. Also, add spaces around the multiplication operator.

dma_unmap_page(dev, dma_addr[i], PAGE_SIZE * SVM_PMD_NR, dir);

> +		} else {
> +			dma_unmap_page(dev, dma_addr[i], PAGE_SIZE, dir);
> +		}
> +
>   		dma_addr[i] = 0;
>   	}
>   }
> @@ -609,10 +620,20 @@ svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
>   	}
>   
>   	memset(&bp, 0, sizeof(bp));
> +	/*
> +	 * Keep bp.size equal to the prange size so it matches the
> +	 * amdgpu_amdkfd_reserve_mem_limit() reservation made by the caller.
> +	 * A 2MB byte_align makes the VRAM manager allocate 2MB-aligned 2MB
> +	 * buddy blocks and trim only the last one to the requested size, so
> +	 * every full 2MB chunk can still back a device THP.
> +	 */
>   	bp.size = prange->npages * PAGE_SIZE;
> +	if (thp_migration_supported() && prange->npages >= SVM_PMD_NR)
> +		bp.byte_align = PMD_SIZE;
> +	else
> +		bp.byte_align = PAGE_SIZE;
>   	bp.bo_ptr_size = sizeof(struct svm_range_bo);
>   	bp.destroy = svm_range_bo_destroy;
> -	bp.byte_align = PAGE_SIZE;
>   	bp.domain = AMDGPU_GEM_DOMAIN_VRAM;
>   	bp.flags = AMDGPU_GEM_CREATE_NO_CPU_ACCESS;
>   	bp.flags |= clear ? AMDGPU_GEM_CREATE_VRAM_CLEARED : 0;
> @@ -624,9 +645,16 @@ svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
>   
>   	r = amdgpu_bo_create(node->adev, &bp, &bo);
>   	if (r) {
> -		pr_debug("failed %d to create bo\n", r);
> -		mmput(mm);
> -		goto create_bo_failed;
> +		if (thp_migration_supported() && bp.byte_align == PMD_SIZE) {
> +			/* fall back PAGE_SIZE granularity */
> +			bp.byte_align = PAGE_SIZE;
> +			r = amdgpu_bo_create(node->adev, &bp, &bo);
> +		}
> +		if (r) {
> +			pr_debug("failed %d to create bo\n", r);
> +			mmput(mm);
> +			goto create_bo_failed;
> +		}
>   	}
>   
>   	svm_bo = to_svm_range_bo(bo);
> @@ -994,6 +1022,7 @@ svm_range_copy_array(void *psrc, size_t size, uint64_t num_elements,
>   	*vram_pages = 0;
>   	for (i = 0; i < num_elements; i++) {
>   		dma_addr_t *temp;
> +
>   		temp = (dma_addr_t *)dst + i;
>   		*temp = *((dma_addr_t *)src + i);
>   		if (*temp&SVM_RANGE_VRAM_DOMAIN)
> @@ -1706,7 +1735,7 @@ static int svm_range_reserve_bos(struct svm_validate_context *ctx, bool intr)
>   	uint32_t gpuidx;
>   	int r;
>   
> -	drm_exec_init(&ctx->exec, intr ? DRM_EXEC_INTERRUPTIBLE_WAIT: 0, 0);
> +	drm_exec_init(&ctx->exec, intr ? DRM_EXEC_INTERRUPTIBLE_WAIT : 0, 0);
Please drop the unrelated whitespace changes to keep this patch focused 
on THP support.

Regards,
Philip
>   	drm_exec_until_all_locked(&ctx->exec) {
>   		for_each_set_bit(gpuidx, ctx->bitmap, MAX_GPU_INSTANCE) {
>   			pdd = kfd_process_device_from_gpuidx(ctx->process, gpuidx);
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
> index 38744e716f74..bc0edf1bb819 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
> @@ -34,7 +34,12 @@
>   #include "amdgpu.h"
>   #include "kfd_priv.h"
>   
> +/* Pages in a PMD-mapped folio; valid with or without THP */
> +#define SVM_PMD_NR      (1UL << PMD_ORDER)
> +
>   #define SVM_RANGE_VRAM_DOMAIN (1UL << 0)
> +#define SVM_RANGE_DMA_THP (1UL << 1)
> +
>   #define SVM_ADEV_PGMAP_OWNER(adev)\
>   			((adev)->hive ? (void *)(adev)->hive : (void *)(adev))
>   

--------------igQ9ajlUt00xtcyBKXlAG60x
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
    <blockquote type="cite" cite="mid:20261218164255.234115-2-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">From: Xiaogang Chen <a class="moz-txt-link-rfc2396E" href="mailto:xiaogang.chen@amd.com">&lt;xiaogang.chen@amd.com&gt;</a>

Extend kfd/svm functions to allocate HPAGE_PMD_SIZE based device memory by
buddy allocator, each drm_buddy_block is HPAGE_PMD_SIZE aligned; and to
allocate THP system ram by vma_alloc_folio.

Introduce SVM_RANGE_DMA_THP flag that indicates dma map of THP. THP dma
addresss will use this flag.

Add dev_pagemap_ops-&gt;folio_split callback that is called by folio_split when
core MM splits device memory folio.

Reset compound folio of device memory after it got released from core HMM.
So, TTM can reuse this VRAM as 4K pages on next range.</pre>
    </blockquote>
    Please remove this paragraph since the corresponding reset function
    has been removed.
    <blockquote type="cite" cite="mid:20261218164255.234115-2-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">

These are preparations for following support for (THP) migration of zone
device-private memory, no function change.

Signed-off-by: Xiaogang Chen <a class="moz-txt-link-rfc2396E" href="mailto:xiaogang.chen@amd.com">&lt;xiaogang.chen@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 90 +++++++++++++++++++++---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c     | 43 +++++++++--
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h     |  5 ++
 3 files changed, 120 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 18652ecc0eb9..09e5eba94ed2 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -219,16 +219,23 @@ svm_migrate_addr_to_pfn(struct amdgpu_device *adev, unsigned long addr)
 }
 
 static void
-svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn)
+svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn,
+			   int order, struct dev_pagemap *pgmap)
 {
-	struct page *page;
+	struct page *page = pfn_to_page(pfn);
 
-	page = pfn_to_page(pfn);
-	svm_range_bo_ref(prange-&gt;svm_bo);
+	/* Init this pfn, not page_folio() — that follows
+	 * a leftover tail to the old head.
+	 */
+	zone_device_folio_init((struct folio *)page, pgmap, order);</pre>
    </blockquote>
    Please add a blank line after zone_device_folio_init() for
    readability.
    <blockquote type="cite" cite="mid:20261218164255.234115-2-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
+	/* folio_set_zone_device_data restricts to device private folio
+	 * set page-&gt;zone_device_data directly
+	 */
 	page-&gt;zone_device_data = prange-&gt;svm_bo;
-	zone_device_page_init(page, page_pgmap(page), 0);
+	svm_range_bo_ref(prange-&gt;svm_bo);
 }
 
+
 static void
 svm_migrate_put_vram_page(struct amdgpu_device *adev, unsigned long addr)
 {
@@ -249,11 +256,45 @@ svm_migrate_addr(struct amdgpu_device *adev, struct page *page)
 }
 
 static struct page *
-svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long addr)
+svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long addr,
+			  unsigned long order)
 {
 	struct page *page;
 
-	page = alloc_page_vma(GFP_HIGHUSER, vma, addr);
+	if (order) {
+#ifdef CONFIG_TRANSPARENT_HUGEPAGE</pre>
    </blockquote>
    A nonzero order is only passed when thp_migration_supported()
    returns true, which already implies that CONFIG_TRANSPARENT_HUGEPAGE
    is enabled. In kernel config:<br>
    &nbsp; &nbsp; &nbsp;<br>
    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; select ARCH_ENABLE_THP_MIGRATION if X86_64 &amp;&amp;
    TRANSPARENT_HUGEPAGE<br>
    <br>
    so thp_migration_supported() means CONFIG_TRANSPARENT_HUGEPAGE is
    enabled too, please remove it<br>
    <br>
    <blockquote type="cite" cite="mid:20261218164255.234115-2-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
+		struct folio *folio;
+		gfp_t gfp;
+
+		/*
+		 * Honour MADV_NOHUGEPAGE and prctl(PR_SET_THP_DISABLE). The
+		 * sysfs THP policy (thp_vma_allowable_orders()) and
+		 * vma_thp_gfp_mask() are not exported to modules.
+		 */
+		if (vma_thp_disabled(vma, vma-&gt;vm_flags, false))
+			return NULL;
+</pre>
    </blockquote>
    I haven't seen applications explicitly setting MADV_NOHUGEPAGE for
    SVM allocations, but it makes sense to keep this check to respect
    the application's THP policy. Guard vma_thp_disabled with macro to
    avoid compile issue:<br>
    <br>
    #ifdef CONFIG_TRANSPARENT_HUGEPAGE<br>
    &nbsp; &nbsp; if (vma_thp_disabled(vma, vma-&gt;vm_flags, false))<br>
    &nbsp; &nbsp; &nbsp; &nbsp; return NULL;<br>
    #endif
    <blockquote type="cite" cite="mid:20261218164255.234115-2-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
+		/*
+		 * Used by every VRAM to RAM migration (CPU/GPU fault,
+		 * prefetch, TTM eviction), and the caller falls back to 4K
+		 * pages on failure. Fail fast like the default &quot;madvise&quot;
+		 * defrag policy: no direct reclaim or compaction unless the
+		 * VMA asked for huge pages. Eviction in particular runs under
+		 * memory pressure, where compaction stalls are most costly.
+		 */
+		gfp = GFP_TRANSHUGE_LIGHT;
+		if (vma-&gt;vm_flags &amp; VM_HUGEPAGE)
+			gfp |= __GFP_DIRECT_RECLAIM;
+</pre>
    </blockquote>
    I agree with using GFP_TRANSHUGE_LIGHT instead of GFP_HIGHUSER for 2
    MB page allocations. GFP_HIGHUSER does not include __GFP_NOWARN, so
    high-order allocation failures may generate unnecessary kernel
    warning backtraces. It also enables reclaim, which may introduce
    additional allocation latency and page migration.<br>
    <br>
    However, I am concerned about adding __GFP_DIRECT_RECLAIM when
    VM_HUGEPAGE is set.<br>
    <br>
    The Thunk already calls madvise(..., MADV_HUGEPAGE) for SVM
    allocations of 2 MB or larger in relevant allocation paths, so this
    condition may be true for most large SVM allocations.<br>
    <br>
    Under memory fragmentation, __GFP_DIRECT_RECLAIM can trigger direct
    compaction, which may migrate other system pages belonging to
    GPU-mapped SVM ranges. This can trigger MMU notifier invalidations
    and additional KFD queue evictions, potentially impacting
    application performance.<br>
    <br>
    We have previously recommended disabling THP defrag through sysfs
    when THP-related page migration causes performance regressions.
    Explicitly enabling direct reclaim here would allow synchronous
    compaction regardless of the system THP defrag policy.<br>
    <br>
    Since we already support falling back to 4 KB pages, would it be
    better to use GFP_TRANSHUGE_LIGHT only and avoid direct reclaim and
    compaction for high-order allocations?<br>
    <br>
    <blockquote type="cite" cite="mid:20261218164255.234115-2-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
+		folio = vma_alloc_folio(gfp, order, vma, addr);
+		page = folio ? folio_page(folio, 0) : NULL;
+#else
+		return NULL;
+#endif
+	} else {
+		page = alloc_page_vma(GFP_HIGHUSER, vma, addr);
+	}
+
 	if (page)
 		lock_page(page);
 
@@ -267,8 +308,14 @@ static unsigned long svm_migrate_successful_pages(struct migrate_vma *migrate)
 
 	for (i = 0; i &lt; migrate-&gt;npages; i++) {
 		if (migrate-&gt;dst[i] &amp; MIGRATE_PFN_VALID &amp;&amp;
-		    migrate-&gt;src[i] &amp; MIGRATE_PFN_MIGRATE)
-			mpages++;
+		    migrate-&gt;src[i] &amp; MIGRATE_PFN_MIGRATE) {
+
+			if (thp_migration_supported() &amp;&amp;
+			    migrate-&gt;dst[i] &amp; MIGRATE_PFN_COMPOUND)
+				mpages += SVM_PMD_NR;
+			else
+				mpages++;
+		}
 	}
 	return mpages;
 }
@@ -280,6 +327,7 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 {
 	u64 npages = migrate-&gt;npages;
 	struct amdgpu_device *adev = node-&gt;adev;
+	struct dev_pagemap *pgmap = &amp;adev-&gt;kfd.pgmap;
 	struct device *dev = adev-&gt;dev;
 	struct amdgpu_res_cursor cursor;
 	u64 mpages = 0;
@@ -312,7 +360,7 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 				migrate-&gt;dst[i] = 0;
 				spage = NULL;
 			} else {
-				svm_migrate_get_vram_page(prange, migrate-&gt;dst[i]);
+				svm_migrate_get_vram_page(prange, migrate-&gt;dst[i], 0, pgmap);
 				migrate-&gt;dst[i] = migrate_pfn(migrate-&gt;dst[i]);
 				mpages++;
 			}
@@ -625,6 +673,7 @@ svm_migrate_ram_to_vram(struct svm_range *prange, uint32_t best_loc,
 	return r &lt; 0 ? r : 0;
 }
 
+/* folio can be compound folio or single page */
 static void svm_migrate_folio_free(struct folio *folio)
 {
 	struct page *page = &amp;folio-&gt;page;
@@ -687,7 +736,7 @@ svm_migrate_copy_to_ram(struct amdgpu_device *adev, struct svm_range *prange,
 			j = 0;
 		}
 
-		dpage = svm_migrate_get_sys_page(migrate-&gt;vma, addr);
+		dpage = svm_migrate_get_sys_page(migrate-&gt;vma, addr, 0);
 		if (!dpage) {
 			pr_debug(&quot;failed get page svms 0x%p [0x%lx 0x%lx]\n&quot;,
 				 prange-&gt;svms, prange-&gt;start, prange-&gt;last);
@@ -1102,9 +1151,28 @@ static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
 	return r ? VM_FAULT_SIGBUS : 0;
 }
 
+static void svm_migrate_folio_split(struct folio *head, struct folio *tail)
+{
+	struct svm_range_bo *svm_bo;
+
+	if (tail == NULL)
+		return;
+
+	tail-&gt;pgmap = head-&gt;pgmap;
+	tail-&gt;mapping = head-&gt;mapping;
+
+	/* folio_zone_device_data and folio_set_zone_device_data restrict
+	 * to device private folio, set values directly
+	 */
+	svm_bo = head-&gt;page.zone_device_data;
+	tail-&gt;page.zone_device_data = svm_bo;
+	svm_range_bo_ref(svm_bo);
+}
+
 static const struct dev_pagemap_ops svm_migrate_pgmap_ops = {
 	.folio_free		= svm_migrate_folio_free,
 	.migrate_to_ram		= svm_migrate_to_ram,
+	.folio_split		= svm_migrate_folio_split,
 };
 
 /* Each VRAM page uses sizeof(struct page) on system memory */
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index fe4e33e06a6a..fc1ac33d6c4e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -165,6 +165,7 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 	dma_addr_t *addr = prange-&gt;dma_addr[gpuidx];
 	struct device *dev = adev-&gt;dev;
 	void *zone_device_data;
+	struct folio *folio;
 	struct page *page;
 	int i, r;
 
@@ -190,8 +191,9 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
 
 		page = hmm_pfn_to_page(hmm_pfns[i]);
+		folio = page_folio(page);
 		if (zone_device_data &amp;&amp; is_zone_device_page(page) &amp;&amp;
-		    page-&gt;zone_device_data == zone_device_data) {
+		    folio-&gt;page.zone_device_data == zone_device_data) {
 			struct amdgpu_device *bo_adev = prange-&gt;svm_bo-&gt;node-&gt;adev;
 
 			addr[i] = (hmm_pfns[i] &lt;&lt; PAGE_SHIFT) +
@@ -267,7 +269,16 @@ void svm_range_dma_unmap_dev(struct device *dev, dma_addr_t *dma_addr,
 		if (!svm_is_valid_dma_mapping_addr(dev, dma_addr[i]))
 			continue;
 		pr_debug_ratelimited(&quot;unmap 0x%llx\n&quot;, dma_addr[i] &gt;&gt; PAGE_SHIFT);
-		dma_unmap_page(dev, dma_addr[i], PAGE_SIZE, dir);
+
+		/* dma unmap of THP */
+		if (thp_migration_supported() &amp;&amp; dma_addr[i] &amp; SVM_RANGE_DMA_THP) {
+			dma_addr[i] &amp;= ~SVM_RANGE_DMA_THP;
+			dma_unmap_page(dev, dma_addr[i], PAGE_SIZE*SVM_PMD_NR,
+				       DMA_BIDIRECTIONAL);</pre>
    </blockquote>
    Please use dir here for consistency with the regular page DMA unmap
    path. Also, add spaces around the multiplication operator.<br>
    <br>
    dma_unmap_page(dev, dma_addr[i], PAGE_SIZE * SVM_PMD_NR, dir);<br>
    <br>
    <blockquote type="cite" cite="mid:20261218164255.234115-2-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
+		} else {
+			dma_unmap_page(dev, dma_addr[i], PAGE_SIZE, dir);
+		}
+
 		dma_addr[i] = 0;
 	}
 }
@@ -609,10 +620,20 @@ svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
 	}
 
 	memset(&amp;bp, 0, sizeof(bp));
+	/*
+	 * Keep bp.size equal to the prange size so it matches the
+	 * amdgpu_amdkfd_reserve_mem_limit() reservation made by the caller.
+	 * A 2MB byte_align makes the VRAM manager allocate 2MB-aligned 2MB
+	 * buddy blocks and trim only the last one to the requested size, so
+	 * every full 2MB chunk can still back a device THP.
+	 */
 	bp.size = prange-&gt;npages * PAGE_SIZE;
+	if (thp_migration_supported() &amp;&amp; prange-&gt;npages &gt;= SVM_PMD_NR)
+		bp.byte_align = PMD_SIZE;
+	else
+		bp.byte_align = PAGE_SIZE;
 	bp.bo_ptr_size = sizeof(struct svm_range_bo);
 	bp.destroy = svm_range_bo_destroy;
-	bp.byte_align = PAGE_SIZE;
 	bp.domain = AMDGPU_GEM_DOMAIN_VRAM;
 	bp.flags = AMDGPU_GEM_CREATE_NO_CPU_ACCESS;
 	bp.flags |= clear ? AMDGPU_GEM_CREATE_VRAM_CLEARED : 0;
@@ -624,9 +645,16 @@ svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
 
 	r = amdgpu_bo_create(node-&gt;adev, &amp;bp, &amp;bo);
 	if (r) {
-		pr_debug(&quot;failed %d to create bo\n&quot;, r);
-		mmput(mm);
-		goto create_bo_failed;
+		if (thp_migration_supported() &amp;&amp; bp.byte_align == PMD_SIZE) {
+			/* fall back PAGE_SIZE granularity */
+			bp.byte_align = PAGE_SIZE;
+			r = amdgpu_bo_create(node-&gt;adev, &amp;bp, &amp;bo);
+		}
+		if (r) {
+			pr_debug(&quot;failed %d to create bo\n&quot;, r);
+			mmput(mm);
+			goto create_bo_failed;
+		}
 	}
 
 	svm_bo = to_svm_range_bo(bo);
@@ -994,6 +1022,7 @@ svm_range_copy_array(void *psrc, size_t size, uint64_t num_elements,
 	*vram_pages = 0;
 	for (i = 0; i &lt; num_elements; i++) {
 		dma_addr_t *temp;
+
 		temp = (dma_addr_t *)dst + i;
 		*temp = *((dma_addr_t *)src + i);
 		if (*temp&amp;SVM_RANGE_VRAM_DOMAIN)
@@ -1706,7 +1735,7 @@ static int svm_range_reserve_bos(struct svm_validate_context *ctx, bool intr)
 	uint32_t gpuidx;
 	int r;
 
-	drm_exec_init(&amp;ctx-&gt;exec, intr ? DRM_EXEC_INTERRUPTIBLE_WAIT: 0, 0);
+	drm_exec_init(&amp;ctx-&gt;exec, intr ? DRM_EXEC_INTERRUPTIBLE_WAIT : 0, 0);</pre>
    </blockquote>
    Please drop the unrelated whitespace changes to keep this patch
    focused on THP support.<br>
    <br>
    Regards,<br>
    Philip
    <blockquote type="cite" cite="mid:20261218164255.234115-2-xiaogang.chen@amd.com">
      <pre wrap="" class="moz-quote-pre">
 	drm_exec_until_all_locked(&amp;ctx-&gt;exec) {
 		for_each_set_bit(gpuidx, ctx-&gt;bitmap, MAX_GPU_INSTANCE) {
 			pdd = kfd_process_device_from_gpuidx(ctx-&gt;process, gpuidx);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
index 38744e716f74..bc0edf1bb819 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
@@ -34,7 +34,12 @@
 #include &quot;amdgpu.h&quot;
 #include &quot;kfd_priv.h&quot;
 
+/* Pages in a PMD-mapped folio; valid with or without THP */
+#define SVM_PMD_NR      (1UL &lt;&lt; PMD_ORDER)
+
 #define SVM_RANGE_VRAM_DOMAIN (1UL &lt;&lt; 0)
+#define SVM_RANGE_DMA_THP (1UL &lt;&lt; 1)
+
 #define SVM_ADEV_PGMAP_OWNER(adev)\
 			((adev)-&gt;hive ? (void *)(adev)-&gt;hive : (void *)(adev))
 
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------igQ9ajlUt00xtcyBKXlAG60x--
