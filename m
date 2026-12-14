Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3E3606A334
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GEmbprjL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E06C210E6F6;
	Mon, 14 Dec 2026 10:57:07 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010006.outbound.protection.outlook.com [52.101.85.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 023B010F4FE
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 10:57:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=voW4vV8a1e9CsGXXJKIXFcvs5+HSU+CovAbRBqZpaRslVbm+dYBgbihDvPfri2yEEi8QK15Wn2N/c1MYrFw+rtHBUEtighjQ2MNUU+IbcOOnYG47MAvlTu2IHrY6MuQ7XCNe57Pg8yic8GCRoROEAmWs+ahhIRZX0tAVXTdgYEZdHkZI2oHALsXhnqTE0fDP82Il9b3FzBhF4JVWZEoJFS7+edBIzlJPcERsd/c5iFSDw2HtIRFSzCCBCV5mdJnu454pzEuP4O7HLJdQzrZgQFMUUXzv1TMNrHo79s4Jg432/6ZlTSGsioRcllbhaaU1CwgLzL7I5VxzScbPsoOE4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y3zlxBXzhJzGaTwnopK8eab8xpRsB4/hseQY+UR32mo=;
 b=XNYSN3FmwzOx3scWKFL0poY9dzyj4edylfdZdn40hJ0lDJQxwk+Fr1PbkgUgwJuX7MHCpaEEV5H+jkPQLQheWJG3Nu1+PCVZaiLYLVXBTonkOEPz/580JY2wqb/uN5kO+JPkgjnbEp01QgDQj91XLUHQaW/Sx6X9eQodVmqTFC4B7bCXkXtfrhK4+JvGWMEvWGDbwyp8FkAGcudtxT7UPdGp3Kbi415quz8pQpEdNcGTiribhAbY290mmkq/QDpZRRmnkYWj666W0aNzbivIHws+KKMTEgMclOAbozX9nAwKTvsHmnwvrnFpBdHpNwksg67pItXcYjgy7sIQxba6wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y3zlxBXzhJzGaTwnopK8eab8xpRsB4/hseQY+UR32mo=;
 b=GEmbprjLcov2HIBtDaQl5jRj2fSrQY6RylRo4FVI0wegJ/7b5ird4qtu7+Q5eWuGqodulU9bX0pYKqkvSA/U7MOqKHXIOQ2Pg6xSRdhMAdSMAnQ28HEoEwCcGmwO4qaSMMzVqa3itnVYNRNyNRlTYswx6FKd5pg74HZvAmqZ3w0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ2PR12MB8807.namprd12.prod.outlook.com (2603:10b6:a03:4d0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 10:56:58 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Mon, 14 Dec 2026
 10:56:58 +0000
Message-ID: <e8a46d5b-a9c9-44d6-bd38-8217bb905bec@amd.com>
Date: Mon, 14 Dec 2026 11:56:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] drm/amdkfd: DMA map an MMIO_REMAP BO on its own GPU
 too
To: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: "Kuehling, Felix" <Felix.Kuehling@amd.com>,
 "Deucher, Alexander" <Alexander.Deucher@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>,
 "Averineni, Sai Ankith" <SaiAnkith.Averineni@amd.com>,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
References: <cover.1797102002.git.praneeth.vallem@amd.com>
 <c153d4578f822d0d84fc62d30745d515281b4b65.1797102002.git.praneeth.vallem@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <c153d4578f822d0d84fc62d30745d515281b4b65.1797102002.git.praneeth.vallem@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0126.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b9::7) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ2PR12MB8807:EE_
X-MS-Office365-Filtering-Correlation-Id: cb97ee48-dce5-482f-62e5-08df59d0f8ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: E3dS/MBybbHGOZMMht81tktSzzswXqfMuFcG23K/bPj4o55I9+RrIjLhZ1s8zBMreTkX14oDzSRs6psAiNad6HGYkSEYG6rhGz5WBm2e6HWMdihxxJbbXm1sIuRUz7gKpouLh34yc/OHfXL/TA2oTMEHuL5dbxgr4Rv+2UjLEWczFNmH1nEtMgeydOZtVxXYumDJTMjqFr002520/OmVs30tYxo7ZID7fXO9zxn7XI+dBCumMAZ/akgrcnEsq5UeXr1QQ3ZhWjslsWhf1Cw5COoMn8T8DqdZyYeAwmKKvLrr2jZrOySZLi0uwfYAz9BGV1KIXpXC3xjlAZnxvlErJoD6PpHgA0DhF0pz9nrQh0ykeHwRORVUkOrcGm7gQ1g9bUh/HXP7diuWniz2oN8ZKpZzVDP0eFickvt+YDG4broejzByqWRBvlzfEPNeNr6k0qgoxSKb5A55RTEdr91xu6UggnrkZJ9lp5hLqFYg9MLb/8Ekr4zZ1W6+yhy4gjzHC4NUcYwUrENqXnR53WrRtMTNz2rrIDzOD8ZMfjmwntFqgnQfxZRPt0C7hFjVs7ogSR9e9xRZuYLsQhlzl/m7Wjj/odd86w3kIyWPTi1i1Zs7UA2y1J8OjP2xiPNe8HMTobFEnHdjLWF1EgJuHgCxSGx9Vt9TEabjIS45ktSHL5U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QldRdS9Ub0UzS3VEeGlrQllVWUFBeDF2c05ERUhpaTlaTE9LWTc1TUpyWUNp?=
 =?utf-8?B?M1ZMZ0o3aTRsdmpIODFvWVFaMTg0SUkwbm5xRis3WXhNNXAvT29lcWRVRW9K?=
 =?utf-8?B?Y2k3UTJwdml5UXdhZjhybXArcTczeUVWcVU0NHBZaEJGWUdZZjBmWmxjdXlz?=
 =?utf-8?B?Z1VMZmUyWjJUWGJsSktEd1Rxb09JRmZyTTlLOC8zZVJXa0JzaDl6Qm05dHQ2?=
 =?utf-8?B?WUlmK2xGUC9MNHRrakRwSDU3YjVaUStZY3ZpNWxOcldlbnI2eVJCYVpiamsz?=
 =?utf-8?B?UzVzVngvY1hhNktlSU5pd2xLM2xoT0JBWkYzTWVBcE9MclVLYTRhZzZPLzNZ?=
 =?utf-8?B?K2JndUh4ZWlUeFFYb2pjSmUxRFdFRzdoSkgxbU9JMFRreWxBQm9rU0dTT1k3?=
 =?utf-8?B?OEcyWmh2eit5ZVJZZ1RDR1ZZZVJObmF3NzNGVFNnTzBadFFnOWt2b1QzenBx?=
 =?utf-8?B?S05McWZEQkJjZjNWVXVMa2F5S1Y1djBTTG5oUWF6TENiVmlQdm1nN1ptc2Nn?=
 =?utf-8?B?cjJYR0tZVHJCVkkzV0hHanFjNjlKQXFWUE0rZ3hhb1RzN1EzdUlqd1lrL0pC?=
 =?utf-8?B?MFZQbkF4MG90aTFtb0UzWEJCdk8xcmd3SGdjMDlxSlpGNFRZTTBiMDczeWF0?=
 =?utf-8?B?YVNkZFk2ZWZrTTVKa25IdXdSV1FxTkF1eFFtRGsydDhpRmNWQUY0KzUrTlox?=
 =?utf-8?B?b2N2NmNSSi80MzdNVWdzR3Y4Zk5QSEZaeUdGUWZmNGt6cXd2Qm5iS0t6TjlG?=
 =?utf-8?B?anlHckx0QUJ0Q1BreFh2d0JFL1lJbTgwdVVUMGZselVOTElxY3BUeHNLNUdD?=
 =?utf-8?B?aXQyUklUS3FERFVlM0ZhMU1jcWtOR0tyUE1QYkNYUEtvc1FCYldsaVkxNHRH?=
 =?utf-8?B?aVFIREU3Znp1RStnenp2Z0RRNTQ2R2w1SHluOU9KNEFiekNNRzg5eE5RRlF6?=
 =?utf-8?B?L2s4MDVwZ0JKdndRZStVQjlacmpzQ0R1TGhCMXNKVVc2WFVaY1FyNFlvQjF4?=
 =?utf-8?B?TlJsWGxWRmp4dVRMM3o1RzRtZGJuU2ZPemJPT3BjUHZFQmVheWFxaGhzWFVG?=
 =?utf-8?B?MkNhMlF4dEh0UnM2aWIxZkRwZmZ6YzBkbXBxS2pNZVBudEI4WVArWUZSVGVx?=
 =?utf-8?B?cG5vaWx0U3lhYzdtUWJkZUdaRldTS1AzTndtTUdMMVRkSVFnQ3NUb0l0Y2Q4?=
 =?utf-8?B?TEszNWJVQmw4cEdpOE9OOUhySzVvQmI4QzEwWi80Q3lRVFQyTGdLY0Z3TitR?=
 =?utf-8?B?WjlPVVYya2xuY1N3di9obk1tdmdBNThRUzZtd2F2N1BkeHJjYUppc3RiUzVT?=
 =?utf-8?B?SkNzWitpa3oyNnFXT1VtMDBMZEFObG1SL2J2akh2WXVnS25uODkvaGlRdkoy?=
 =?utf-8?B?YVU0VnJCaERsVVhNZWVjajdSc1dNVzBhT3VpWFRsb1pXYjVuNjZTZll1UzhV?=
 =?utf-8?B?dzhRcWpMU1JlWlRnUDZvb2wxb3JwMjNhREViSDdzeFNQcGRMZlZVc0RNNWdY?=
 =?utf-8?B?UmEwY05EeTlhVG5JWUExdzQxR1dKYXVidENFcVpUSkdVM1FkdkZvNWxoR3U2?=
 =?utf-8?B?ek5DR1dRR2RiVEw0N0ZLV2VSZmcwbHBJdzBzdDNCV2laQ1pYd3gxMnFVUW9Y?=
 =?utf-8?B?MGVhVXMrYW44eDFyOFhqOTdGRFQ3WS9vODRSZUw0OG1aMDRPT3hNQjBzUEJn?=
 =?utf-8?B?UE9EbnhmQ0RtSU9EMXVxM0VNY0YwaWpGUTVQVUMzNEp4V050N0NRaTVjNlRI?=
 =?utf-8?B?ZW5MOFNONWl5Sm5jRkQ2MzkxSkQyMlc5Y0RobW8wTjZNQk1XK1MwMEZZY1FJ?=
 =?utf-8?B?aHBPejQyQ2JJeW03WUFmb0d2K0NPSFFTbkRjWG05UU8zL2xjRXpRUERWYkcz?=
 =?utf-8?B?UWt0d3NCbUhMWWUyMzRJVzhiVXF0Wm1tbDZHYWlmUWVVdkJyTDl5b1V2Y1ZX?=
 =?utf-8?B?K21Mdk5USUpLdEdSbUlwZE94WGg0dUxIVUhkRkNvUHVtRWg3R0ZMZ3FaNS94?=
 =?utf-8?B?ektVS0JTRmtrSW9nZUJ0L2JaaEVZYVRFZzQ0djhIN2dqQjVYOGFKVzZvMlp0?=
 =?utf-8?B?WmtxNXZnMU8rY1ZkaEdTU245dXN0dmdRS1hWQVhIVzNETS9LT2x0d2Z6alFx?=
 =?utf-8?B?SHFpbzB1R3doT1o5SWduSzRPbXY0ZDNNSHlNc3RUNmV6OXJGT1lWRlRlcmcw?=
 =?utf-8?B?T0tVTEQwbXNwOXRmVm4xMGZBNzNSc3BwOFpQbU1BYStMWGtvVEJNZE1BUmN6?=
 =?utf-8?B?RitpR1lEYTJiQ0tYb01ldUZoZmJFZ01VNm1aQzJIZkJDMGZVVzd3TjU2bkxh?=
 =?utf-8?Q?NauLVAyb3LjZg4kYPn?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb97ee48-dce5-482f-62e5-08df59d0f8ec
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:56:57.8039 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P1YVFM7Su2wxnT5FLAqs61cFV/cwyBv91clR5P2iA0e+qSzx7jrWH2u2XlYdo8Vu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8807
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

On 12/12/26 20:01, Vallem, Praneeth wrote:
> kfd_mem_attach() keeps an MMIO_REMAP BO on its own GPU out of the
> "local GPU" condition so that it takes the KFD_MEM_ATT_SG path, which
> DMA maps the remap page with dma_map_resource(). kfd_mem_dmamap_sg_bo()
> documents why: GPU access to MMIO goes through the PCIe root complex,
> so it needs a DMA mapping whether or not the GPU owns the page. The GTT
> reuse condition added later matches first, though: KFD allocates
> MMIO_REMAP BOs in the GTT domain and reuse_dmamap(adev, adev) is always
> true, so the BO is attached as KFD_MEM_ATT_SHARED and the GPU page table
> gets the unmapped physical address of the remap page from
> create_sg_table(). The same happens on a peer GPU in the same IOMMU
> group or with RAM directly mapped. The ROCm runtime maps the HDP flush
> page of each GPU on that GPU (and on its peers) in every process, on
> GPUs that have a remap page.
> 
> With the IOMMU in translated mode the GPU then accesses an address that
> the IOMMU does not map to the remap page, so HDP flushes through it can
> fault or have no effect. This follows from the code and the comment; it
> has not been run with a translating IOMMU.
> 
> Keep MMIO_REMAP BOs out of the GTT reuse condition, as the first
> condition already does, so they always take the KFD_MEM_ATT_SG path.
> The DMA mapping BO of that path is created without the caching flags
> of the original BO, which would make the own-GPU remap page MTYPE_NC
> instead of MTYPE_UC on GC 9.0 to 9.4.2, 10 and 11 (the runtime
> allocates it COHERENT), so let create_dmamap_sg_bo() copy COHERENT,
> EXT_COHERENT and UNCACHED from an MMIO_REMAP BO. This also maps the
> remap page of a peer that does not share the DMA mapping as MTYPE_UC
> instead of MTYPE_NC on those GPUs. Without IOMMU translation
> dma_map_resource() returns the same address, so the page table entry
> of the own-GPU mapping stays the same; the attachment now has its own
> SG BO and DMA mapping.

That sounds fishy to me, please keep Srini on CC to double check that this is correct.

Regards,
Christian.

> 
> Fixes: 5d44a766f70d ("drm/amdkfd: Share the original BO for GTT mapping")
> Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>
> Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>
> Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>
> ---
>  .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c   | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index 9ae2ac880671..f4533e2eba55 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -353,6 +353,13 @@ create_dmamap_sg_bo(struct amdgpu_device *adev,
>  	if (mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_USERPTR)
>  		flags |= mem->bo->flags & (AMDGPU_GEM_CREATE_COHERENT |
>  					AMDGPU_GEM_CREATE_UNCACHED);
> +	/* The MMIO remap page holds registers: keep the caching flags the
> +	 * runtime asked for, they select the MTYPE of the mapping.
> +	 */
> +	if (mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP)
> +		flags |= mem->bo->flags & (AMDGPU_GEM_CREATE_COHERENT |
> +					   AMDGPU_GEM_CREATE_EXT_COHERENT |
> +					   AMDGPU_GEM_CREATE_UNCACHED);
>  
>  	ret = amdgpu_gem_object_create(adev, mem->bo->tbo.base.size, 1,
>  			AMDGPU_GEM_DOMAIN_CPU, AMDGPU_GEM_CREATE_PREEMPTIBLE | flags,
> @@ -927,11 +934,16 @@ static int kfd_mem_attach(struct amdgpu_device *adev, struct kgd_mem *mem,
>  
>  		if ((adev == bo_adev && !(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP)) ||
>  		    (amdgpu_ttm_tt_get_usermm(mem->bo->tbo.ttm) && reuse_dmamap(adev, bo_adev)) ||
> -		    (mem->domain == AMDGPU_GEM_DOMAIN_GTT && reuse_dmamap(adev, bo_adev)) ||
> +		    (mem->domain == AMDGPU_GEM_DOMAIN_GTT &&
> +		     !(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP) &&
> +		     reuse_dmamap(adev, bo_adev)) ||
>  		    same_hive) {
>  			/* Mappings on the local GPU, or VRAM mappings in the
> -			 * local hive, or userptr, or GTT mapping can reuse dma map
> -			 * address space share the original BO
> +			 * local hive, or userptr or GTT mappings that can reuse the
> +			 * DMA mapping share the original BO. MMIO_REMAP BOs
> +			 * never share it: their SG table holds the bus address
> +			 * of the remap page, which must be DMA mapped for every
> +			 * GPU including the owner, see kfd_mem_dmamap_sg_bo().
>  			 */
>  			attachment[i]->type = KFD_MEM_ATT_SHARED;
>  			bo[i] = mem->bo;

