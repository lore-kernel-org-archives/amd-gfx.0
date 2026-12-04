Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFBB606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 20:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EB3cZH1C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 784C610EBD7;
	Fri,  4 Dec 2026 20:44:42 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012071.outbound.protection.outlook.com [40.107.209.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2594A10E649
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 20:44:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VuL/RIpt0WlI8NLS/SIFol4sYWf8bXc4USDB9Pa6ATqg4UJIKCKxsYDtXa0F7aIGL27QxcAE9hZmRguDKryXSPigdZ9PRZl4uPBQnQwhBwCWrgBrWURBynEzJUreOaaQ+mM9lr7yqmPxAnuJED+autfvqwQU5/BcQuwLHFDTomqfQXMXUyCI3iTRpq3LqVGbgEZ43UEZYbIk2Y9wSrT7iaNHJkdWIcXRyvGp77W43ZolAETM76TUH0pFIHxp5JiTkQ8dREZG5N1pn0+VC8qo2zDh76eWs1hQxqquEH7lAGsMSdzrj7cf5bMM52ruRpHqD3QajkIXCylEUQmAGl7DRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=78ar0a5kZo2Ihv7S6LrLoymUv/M25mcSVEVOiUK8z5A=;
 b=Z//6D8kePbTa5KSEJQffJsbrFOeThWmxabkt7tyliLgM/3lT2NmoyzogG3Tl6IPy7DOoir6prp70BmWbzxZ4Qs/T6HSz2reTWyE1usPrHbCgzbwczEHG7NZ0eMzMDc3PvM6QsZhF59jBKDILbVeh9x7pvbk08XyVNg/E+aarLn8w4C46ebA+xg5hqz336EXChDbcVQI2eoK99JPRfmHNVNlY1MWl+Vakcl8F/Ir86TtFinczXMqIeXY3HdLvGJf0VY6xoLeOfuypzpa54SRlN/oRM1zZ0S6DndNB/AYYxYx+YDJ64m+DuClKkvynvbOf+qRFIaaLGtq/bcAZQgW37A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=78ar0a5kZo2Ihv7S6LrLoymUv/M25mcSVEVOiUK8z5A=;
 b=EB3cZH1C1JHEkT4U62YwicRoir4YDZ0+Q7cUBFiCkl0YZjTp15K7aVBNooUIDlxlCPpt4Th/DASwz0JrnBfE3ZxJ4U85g5kKxOH9tqWUFUVJJk+9fzS+n3qRJyj1OKB8Zpd9IwvUPJfWQ8zxgqNF6ptEB7Qtgn9t13s1fNl2TbM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by SJ2PR12MB7962.namprd12.prod.outlook.com (2603:10b6:a03:4c2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 20:44:31 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 20:44:26 +0000
Content-Type: multipart/alternative;
 boundary="------------Hx7v6wk14tOPobl74aLaSM0N"
Message-ID: <b539155c-50e0-4883-bb57-8362c2990bb1@amd.com>
Date: Fri, 4 Dec 2026 15:44:24 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/amdkfd: Check ownership of device pages for DMA
 mapping
To: Felix Kuehling <felix.kuehling@amd.com>, amd-gfx@lists.freedesktop.org
Cc: william.palacek@amd.com, matthewkrebs8@gmail.com, jm5905938@gmail.com
References: <20261201001418.26904-1-felix.kuehling@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261201001418.26904-1-felix.kuehling@amd.com>
X-ClientProxiedBy: YT4PR01CA0226.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::19) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|SJ2PR12MB7962:EE_
X-MS-Office365-Filtering-Correlation-Id: bac0d54e-4e87-45f1-3609-08df5247626e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261028144727099003|261021123027099003|261022075727099003|261022113327099003|261022105027099003|261026121527099003|261009223027099003|11063799006|13003099007|8096899003;
X-Microsoft-Antispam-Message-Info: gSCcELWS0N9jeJxSGCP8sh1iQk4Fx3/B5pifSspC6CKb1/Jco8cMt2mGAJAXWHOjEKya/juXGRGB+scucitD6hYsagJZHW5T3syUQzWOHbXwSinOVqTFJI4KLtiZ8u/bhLHW2EnhZDz7ouEsp9Zy4wLP3wOWJEB8id9FsXaK5TKlUysRqTvX84ltwT3XpNCgP1zJrvXfCkXFySzAlMf7l/5BizsKp63mFw336/q1yTdnbaydTti4w0VEUbG0BteAw1dWSXAylDc+g4hMGkZ0W3aZz423pLfa/FLSDUZmdDR8AWIwWDV+nzfyFA2CHseQen7RmxlidsCeLgszg9InsIsDkRx+UmT4n+tZb0r0KvlXjm8fKPfUemBeelaW9jbcizap1YwogHdD/4RkbCg51FkB0mTgO0OwZlbsxEAxCzAkv0/pyTjLk786A4QD4roF8Gb3gQ4/BqGpbwnvV/2AFlapJq+WOBftkEoHj8BfHQJGfdHb9ToSIaOUkVp0gdcyTbYd7a7hWwemjeToVkM8ZRGzCZXNGvAEsIWmfpe0yq5Uvw9eJiYCEkG6pdVKpByTwmhMCPHW8vfNMjO4at8eJASYiZtzY175/fEQOqZThBE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261009223027099003)(11063799006)(13003099007)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U29DWmJOQjZQRkV2SXVabmx6NzcvZlRTUWVnU3BXNnJXY0dxeGhJUUh4YWh0?=
 =?utf-8?B?ZHpNVmxGc05PRDJqY1NncFRWcDNDb3Y4allkd1dBQlN6M2RYYXdmeWZGbFJy?=
 =?utf-8?B?aUhjMG9tU1M3NE1ZMkNiYmhjVXQrcHRGMHdyc3h0WEJYRFlsVkdDMEt5bElh?=
 =?utf-8?B?K0VpZE03Mkh4SVpDdnpPNWtxZXkyTXYzVXdjZ3c3TnEvUGdXd1ZsWENRZUVL?=
 =?utf-8?B?TmZJeEY0UURSZ3RzMkV1V0NkcWJuaWJKYThmZUtObHRRajFpRVZYTjNwc3NT?=
 =?utf-8?B?Q2hobTFJRnpmaXNqbUMzeHI1dTZXQTJtYVI3MFZSYjZYVm9HdFNZWEJqU3V4?=
 =?utf-8?B?aTMyZ3BQSkdJdU9OV0VHK3hDZGFMYmJVQjREbElhRnNGcUx4Q3ZuRXhZdVRh?=
 =?utf-8?B?Tk9raWQ4Yk02UkxSVUV4N2VzTElRdjRBSmprcGJNV0ZnZnpoWkxON2J3dHQ0?=
 =?utf-8?B?WmVlSDk0TS8rZlNPdE9TU1RlRmRNQWpqeUJwV3IrbnlXS284Qkx2SXVud0tK?=
 =?utf-8?B?VHEzTDVZSWZFT2ZYN0R0S09aNlhUQzJjMHZEbk1ZYnIyM0U1aHlGZHVGaFJU?=
 =?utf-8?B?b0MrVWxxYVhNRnpqbU9aRlBvTkN5cldLRmdkQ29UeisyLzU1VHMvbTBEYkU2?=
 =?utf-8?B?SHFPMVp0VWFWd2FtRy9sNWVENU5oTldHUGM3R1g1QUUzQW1TaW85Z1o3ZEhJ?=
 =?utf-8?B?dkdtRTJ2c1N0R2ovbmEzYjVuRXdjRmljNjBuVkVQdW9GZ3A1OG5pdWZjSDhT?=
 =?utf-8?B?SUhMMUNSaEIyYnB2bTV1Z1NRc2txUWh5R25IZktzb2dmc1VDQUhEaFBBVjR5?=
 =?utf-8?B?NW95ZlB1em9PMXZSL2JiY3NIWjRma0F3dXRmbW1UMUtLUUpBZmlFVWE1cDlG?=
 =?utf-8?B?RVVlSU5XSTlSTmF5NHZDSm9LcUpla3oreE5lRW5RRFg0ZURaUTBDVmx4aEV5?=
 =?utf-8?B?TExrTU0rdU8vb0N5S0x3YWVVZFRxaWhwTjJBZ2RDOEk4dFd6YUM1MjljL2Mv?=
 =?utf-8?B?UUZyWXh4NVpNeTlJRVB2ck84Y1VzQTNlMHlUeUpUaXBQV01KOVhvaitQTlFG?=
 =?utf-8?B?RmUxV3ZPN0VuWlpkaWpjb1FuTEZBZEtMVzI1T0tPekZBcFFtd2VMbVlzRTdr?=
 =?utf-8?B?SFpBT2ViMXNCV0RKSk9TM3RYczJrZjVnajBIdUlqU2ZaWWJ3Z2R0cmNPZVFw?=
 =?utf-8?B?Ym5VNnFSUlVsMERVUkFGZUZQSWtyZ042NUZWakN1UTByZHArT3BEaGlaYnlY?=
 =?utf-8?B?QU9VaVFHZnFheG4zeTJscHg5eVBJMWRhTCtuQk16VGJTTjNrNWxncmt2aXBj?=
 =?utf-8?B?TlVrTlB2Y1NsbEFGWVBwKzRhTVYrQ29QSWVBc0xMMEtyZkFKK09TQTNiRlZ2?=
 =?utf-8?B?UHdueWhwMDdIbURtVnNmd05kcXlwMzlHUkl5RDU3T21xWW1VYTdyQ3ZrTWYy?=
 =?utf-8?B?dlYxUkNNTXNyTG1INHBBRjJSNTUzcjVON2hjUHk5V05QOVZ6VkZhMUxFZ3FI?=
 =?utf-8?B?UFMwbHVVMkFJT3lHM21wdnJTeTV6MjRiNDltY3FzVmM4eFdKMHpkZlZyRWFp?=
 =?utf-8?B?SEVlU0YyZDlWdFRyUi9FeG1KdHN2ZFdGM1lvb21QU2RSS3VIdCtCZnZnWTRC?=
 =?utf-8?B?VnFza1Z4bDRVdjJqbTV4ZWJIb0dweDZjUUxWczAxNmNKK05JTFFrcmJXbTk1?=
 =?utf-8?B?UXlOTWFYQjRTMGV3Yld0eGhHa0hIajQ4QVlydjU2UjZkSSt3Z2duNU42ZlFC?=
 =?utf-8?B?VTdBeG55d21RMERxemQ4WWxOM2I4WFNSM3lpRUhaZkZ2dkUzRHdQaDlxdjVy?=
 =?utf-8?B?VUtQLzBNb3lna2hHTDRZTy9BT2E4WG5MZnpXeUFqMVZ0SnJOWEtqZG9GcjV6?=
 =?utf-8?B?bjVvT2pPSGswOUtDSHppZXRBNVpqMXZXRDMzVjhhQVhlQy91ZHcrYzFYMGEy?=
 =?utf-8?B?eE4vaHZzN2Mvd2swZHhPOTRsWUxmdEtBRFNNd3ZpODlKbDZKU1VHa1RIV3ZD?=
 =?utf-8?B?dmc0Y0UvZ0FLTHBxR1kyMU5PRktuMmI5dHZBcCtuM3ZLZklDQ1YxK1hsZU1t?=
 =?utf-8?B?QWhWbVJJMWFZKzAvY1A1Yy83ajBPQWV3TzBkd3FIWmVIRVJyR0Z5NmZ2UW1h?=
 =?utf-8?B?WnZZY2JXdDNweStTRkFGa0txVWkzampRbDRaeThWUUIvSWh0QmJWUnlhRlJV?=
 =?utf-8?B?QzhlVkt1ZUZMaDJQRGcrNUJScnFsUHZSeisrbDhGNFN1bFZSOUpYcVgzckEv?=
 =?utf-8?B?YzdQa1ZibXFyMEdjdUhnT3QxaGZYa3MrQkk0MG9jSkJRVFR0T3hta0NOeVdF?=
 =?utf-8?Q?3z32Rw7YK6TShJ6S86?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bac0d54e-4e87-45f1-3609-08df5247626e
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:44:25.9099 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vOibbr9/8B5RQFskgK8NyUzimEI+LeP0gTMyTWfsjOmJbtuDZGBX3yjwQS6htolA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7962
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------Hx7v6wk14tOPobl74aLaSM0N
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026-11-30 19:14, Felix Kuehling wrote:
> This issue was raised independently in two contexts: pages from DAX
> devices and pages from other GPU hives or inherited from other
> processed. This patch addresses both concerns together along with
> Sashiko comments raised for one of the previous reviews:
> https://sashiko.dev/#/patchset/20261103-kfd-svm-foreign-vram-20261103-v1-1-d6282053cad3@gmail.com?part=1
>
> Before treating a page as a zone device page belonging to the SVM range,
> check that it actually belongs to that range based on the
> zone_device_data. Non-private pages belonging to other devices or ranges
> can be treated like system memory for the purpose of DMA mapping.
>
> Cc:matthewkrebs8@gmail.com
> Cc:jm5905938@gmail.com
> Signed-off-by: Felix Kuehling<felix.kuehling@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
>
> ---
>
> v2: Addressed code review comments from Sashiko
> v3: Optimized to avoid mutex lock/unlock in inner loop
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 22 +++++++++++++++++++++-
>   1 file changed, 21 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> index 32f2ca5b1fdf..0421cbdea519 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -164,6 +164,7 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
>   	enum dma_data_direction dir = DMA_BIDIRECTIONAL;
>   	dma_addr_t *addr = prange->dma_addr[gpuidx];
>   	struct device *dev = adev->dev;
> +	void *zone_device_data;
>   	struct page *page;
>   	int i, r;
>   
> @@ -174,13 +175,22 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
>   		prange->dma_addr[gpuidx] = addr;
>   	}
>   
> +	mutex_lock(&prange->lock);
> +	zone_device_data = prange->ttm_res ? prange->svm_bo : NULL;
> +	mutex_unlock(&prange->lock);
> +	/* prange->svm_bo may change after this. If that happens, it implies
> +	 * some kind of invalidation that would be detected by an HMM range
> +	 * sequence number change before the page tables are updated
> +	 */
> +
>   	addr += offset;
>   	for (i = 0; i < npages; i++) {
>   		if (svm_is_valid_dma_mapping_addr(dev, addr[i]))
>   			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
>   
>   		page = hmm_pfn_to_page(hmm_pfns[i]);
> -		if (is_zone_device_page(page)) {
> +		if (zone_device_data && is_zone_device_page(page) &&
> +		    page->zone_device_data == zone_device_data) {
>   			struct amdgpu_device *bo_adev = prange->svm_bo->node->adev;
>   
>   			addr[i] = (hmm_pfns[i] << PAGE_SHIFT) +
> @@ -189,6 +199,16 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
>   			addr[i] |= SVM_RANGE_VRAM_DOMAIN;
>   			pr_debug_ratelimited("vram address: 0x%llx\n", addr[i]);
>   			continue;
> +		} else if (is_device_private_page(page)) {
> +			/* Device private memory from another driver or range.
> +			 * This should never happen in practice but it's
> +			 * theoretically possible after a process forks,
> +			 * creates a new KFD context and, maps the same page
> +			 * after the parent got a new COW page.
> +			 */
> +			pr_debug("Trying to map device private page from another device or range\n");
> +			addr[i] = 0;
> +			return -EINVAL;
>   		}
>   		addr[i] = dma_map_page(dev, page, 0, PAGE_SIZE, dir);
>   		r = dma_mapping_error(dev, addr[i]);

--------------Hx7v6wk14tOPobl74aLaSM0N
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-11-30 19:14, Felix Kuehling
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261201001418.26904-1-felix.kuehling@amd.com">
      <pre wrap="" class="moz-quote-pre">This issue was raised independently in two contexts: pages from DAX
devices and pages from other GPU hives or inherited from other
processed. This patch addresses both concerns together along with
Sashiko comments raised for one of the previous reviews:
<a class="moz-txt-link-freetext" href="https://sashiko.dev/#/patchset/20261103-kfd-svm-foreign-vram-20261103-v1-1-d6282053cad3@gmail.com?part=1">https://sashiko.dev/#/patchset/20261103-kfd-svm-foreign-vram-20261103-v1-1-d6282053cad3@gmail.com?part=1</a>

Before treating a page as a zone device page belonging to the SVM range,
check that it actually belongs to that range based on the
zone_device_data. Non-private pages belonging to other devices or ranges
can be treated like system memory for the purpose of DMA mapping.

Cc: <a class="moz-txt-link-abbreviated" href="mailto:matthewkrebs8@gmail.com">matthewkrebs8@gmail.com</a>
Cc: <a class="moz-txt-link-abbreviated" href="mailto:jm5905938@gmail.com">jm5905938@gmail.com</a>
Signed-off-by: Felix Kuehling <a class="moz-txt-link-rfc2396E" href="mailto:felix.kuehling@amd.com">&lt;felix.kuehling@amd.com&gt;</a></pre>
    </blockquote>
    Reviewed-by: Philip Yang <a class="moz-txt-link-rfc2396E" href="mailto:philip.yang@amd.com">&lt;philip.yang@amd.com&gt;</a>
    <blockquote type="cite" cite="mid:20261201001418.26904-1-felix.kuehling@amd.com">
      <pre wrap="" class="moz-quote-pre">

---

v2: Addressed code review comments from Sashiko
v3: Optimized to avoid mutex lock/unlock in inner loop
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 32f2ca5b1fdf..0421cbdea519 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -164,6 +164,7 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 	enum dma_data_direction dir = DMA_BIDIRECTIONAL;
 	dma_addr_t *addr = prange-&gt;dma_addr[gpuidx];
 	struct device *dev = adev-&gt;dev;
+	void *zone_device_data;
 	struct page *page;
 	int i, r;
 
@@ -174,13 +175,22 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 		prange-&gt;dma_addr[gpuidx] = addr;
 	}
 
+	mutex_lock(&amp;prange-&gt;lock);
+	zone_device_data = prange-&gt;ttm_res ? prange-&gt;svm_bo : NULL;
+	mutex_unlock(&amp;prange-&gt;lock);
+	/* prange-&gt;svm_bo may change after this. If that happens, it implies
+	 * some kind of invalidation that would be detected by an HMM range
+	 * sequence number change before the page tables are updated
+	 */
+
 	addr += offset;
 	for (i = 0; i &lt; npages; i++) {
 		if (svm_is_valid_dma_mapping_addr(dev, addr[i]))
 			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
 
 		page = hmm_pfn_to_page(hmm_pfns[i]);
-		if (is_zone_device_page(page)) {
+		if (zone_device_data &amp;&amp; is_zone_device_page(page) &amp;&amp;
+		    page-&gt;zone_device_data == zone_device_data) {
 			struct amdgpu_device *bo_adev = prange-&gt;svm_bo-&gt;node-&gt;adev;
 
 			addr[i] = (hmm_pfns[i] &lt;&lt; PAGE_SHIFT) +
@@ -189,6 +199,16 @@ svm_range_dma_map_dev(struct amdgpu_device *adev, struct svm_range *prange,
 			addr[i] |= SVM_RANGE_VRAM_DOMAIN;
 			pr_debug_ratelimited(&quot;vram address: 0x%llx\n&quot;, addr[i]);
 			continue;
+		} else if (is_device_private_page(page)) {
+			/* Device private memory from another driver or range.
+			 * This should never happen in practice but it's
+			 * theoretically possible after a process forks,
+			 * creates a new KFD context and, maps the same page
+			 * after the parent got a new COW page.
+			 */
+			pr_debug(&quot;Trying to map device private page from another device or range\n&quot;);
+			addr[i] = 0;
+			return -EINVAL;
 		}
 		addr[i] = dma_map_page(dev, page, 0, PAGE_SIZE, dir);
 		r = dma_mapping_error(dev, addr[i]);
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------Hx7v6wk14tOPobl74aLaSM0N--
