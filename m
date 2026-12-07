Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D342606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 09:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IeBUDi2S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CED6010F0A2;
	Mon,  7 Dec 2026 09:00:43 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010014.outbound.protection.outlook.com [52.101.61.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A43510F0A2;
 Mon,  7 Dec 2026 09:00:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eYcIYtXP+wRFy0YQiBsCrZ68NqubL/c+9rC3VhAL6vSAsxGUHGJKJ4i81WM0PY4tSJDFigloD3k54zepnRItvfmZbbdREj+RdNNC6zcQR1eFYUFmBIriwPPBM8UKszCySF5Bgp1lS/w6o+oGT2BXPoeLZFp2K0NWA0PPHMyDgjhCdJ6Folzs8eNZHgvq8ygvpXPiqW8E65xh8106G2YX6CGoea/MilgZNm74zs7BNxCJ+PXLzkxapiagbhXZCbypM8pXY4asDh3h0iewH1LEwa9r5qTr2eV9rty/d1Kx6ALpOAIKfayD+aWu7slyaOWbrpKK7gpL9hjRNHl1XRi1ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rn/hjvepd/Vk6N8wgYfdZFcqUMnwD/z/qitiDnA8JUg=;
 b=M6+CzU9UlABHI8i7qvSz/lbL03n+iZf6nPjn1jlSuweCADA1rTzHKvQh5GCsLXi1iC6bIBMbR2o4LenvFI4iFm+fVP+l/FHOjcQsjoyo8F5N6WNXKxKISra4hK9YLBRj9Vax8oYkhzPkRwQrS+EuzNhncatORBx3IWLHpav/l9T/NOQAYZl3CrMzyZXaERCsvPheEwVMDDVnYXpot8vgDTmv0Vu1dxbozC21uhrUBtQwpsEToMJ3kc5ZVxeAmpoMBxWvvRDhTyuxuAHMdYeP3dZ2DP1nLtxdYhSbXdmHWbGSWsGLtesLrbkNxWTSna3ti+U+MgoJ2Qu0tN+GKAW0eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rn/hjvepd/Vk6N8wgYfdZFcqUMnwD/z/qitiDnA8JUg=;
 b=IeBUDi2S76KDbauF5QcN3jo8KpN4L0y/VKkcqjbDLDn3Aq2IrXr9kzMzETWAThbOdddV7x8PYDWQDiORkmyh0digJ5e0FoWA2oX6JDvJqWC7tEcqRU4O95OLj1aZvff255aw08G9oP6UdHnrLW2GRsNOk/dIjsJH0GKFAguF7Aw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CY5PR12MB6599.namprd12.prod.outlook.com (2603:10b6:930:41::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:00:33 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:00:31 +0000
Message-ID: <998604cf-598d-4eca-9437-4207aaa284f8@amd.com>
Date: Mon, 7 Dec 2026 10:00:27 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/ttm: Narrow the eviction lock scope when adding
 move fences
To: Perry Yuan <perry.yuan@amd.com>, natalie.vock@gmx.de,
 dri-devel@lists.freedesktop.org, Alexander.Deucher@amd.com,
 "Paneer Selvam, Arunpravin" <Arunpravin.PaneerSelvam@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Yifan1.Zhang@amd.com
References: <20261207054754.3372883-1-perry.yuan@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261207054754.3372883-1-perry.yuan@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0001.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1d::10) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CY5PR12MB6599:EE_
X-MS-Office365-Filtering-Correlation-Id: bbf71114-c969-48de-292d-08df54408c16
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|261009221227099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: /NwYwz6UQF3UDpLnNCVj1lO9w2eeeZxKikjabosNH6hhn0RuXCDONy7F/Qv30lORNu01b4BQKqmqvd2LSTO5r/Urnlv9SYZtGCv5PBcwZSqdwtuTLx2R3YRm1/83fz2dWhbLga3PBGQwwS+STbCl+ngBKW6bBUtiWmkI66tb/JPgpRlSpEwdHpG836BlpPClo1d9qwLGz+WKE5y3IeCDJPCCTMcomilIRo1+W6wRpvAu1YS7hQeZyUoDFlFNTOG8cd1u+Pi71yoNAf8V3eOLUJvES6wLWvFX5pAjNKo/X7On6LM7e4nqQ9W13aYod+PdS5KTJ5vROGWEArH9G39XyGsIFZ9Ps+V9qkI0Ln7+SH/UbyqPL0Hsc0OTENBronhMXXYDncTxMhHVBw4xUK9TmKoXODUddNzyLWZPhpjo2dpU2A9yuGbu5uHPCQPpDtNydJ31m9kgS+ABvtmLrjknfnkfEievzD7GO2z1UaFAUIvkBcIPHPBszXLv/gZTD52CVxNF+lBjSUwJ99tloZWcFCrMQLPtB4/1Itq/7kLfrOODErkFXP5+M8ABhceC0RNO1SdrhSRi5XCrc6lOyGVYgVkxx3tPUDFyjpYkAljfNnlrLIF2EjE0avithEI1x0POD/wG6onSBfcGb/yGa2SnSSOhF0LJIUajy9B2cd4uHQ8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(261009221227099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cnJuVWRaYlJUbm92Q2FJbXNwazZ2OHVQbFdydGF2TXhnd1FpUnJhdUxtRXN5?=
 =?utf-8?B?Ym1XVFZnbUNwdVhySlB6Z0RoYzBBZ1pWU0YrM3R4SUw1TUR4NFU1bUQ4WHI2?=
 =?utf-8?B?Z04xL1BwRkhyRXIwdzF0YVpHMzkyM1kwZFFURSs4NGVzd2lxWGpITHRXdmZC?=
 =?utf-8?B?UldyVFcyQ3N0dGxxckpBWEpWaTN1V3l6a0JDZjFZNXVkMTIvaVVuejZLTjVo?=
 =?utf-8?B?RFEzRjQxQWpQdmxUbjJZN2lobi9PeHB2ekZYcUpHSlkxRWxWTlQ5TFQ2dThw?=
 =?utf-8?B?ZXRhWWttK0lrRGhDV2RLK1VrVndPQnJsbnh1QUxodHlrTmNSUjhYN29pMFAw?=
 =?utf-8?B?Q3NUYkQwVUlZd05sSXZ2eEVubDB5N3M4Q1kzV0NsUHB4WEs1T3YrdUNmb1dM?=
 =?utf-8?B?c0FpcTNkYUp0QkpPSGNhVjJKWTBSUVVoWDlzajZLUXhGUnRRbWYzS0FUdHdm?=
 =?utf-8?B?R1VNU2Y2Yks1elJmYWw2SktqaTEwSGI4YWM1V2NVbGxVb25jYmk4RjBwTFo2?=
 =?utf-8?B?TGdHa05kSXYweDAyTjh4R2VDU2NOdHp4ejNvTXE3cWRwLytwdDhMd2o2b3dP?=
 =?utf-8?B?ZXFYd0YzaTZsOWMrU2xKaFFncDJ0b1V0YkZKZGJ6Wi9jeDEwR0M1ZnlZL0w2?=
 =?utf-8?B?TU1INlJSTkRNK0Vjc1V5MVNMa2NubEtEWUp5RWQrRVFwQ2M1UVhRSWZaTXRI?=
 =?utf-8?B?QTd2VG4wUUsrR21nc2YzU0NHcGdlMDhHZHFXRWlteXNBM1gwTmRzVVhaZGp5?=
 =?utf-8?B?bnBvZFAwRzhqOFNPRWM0YmU1eWxSc3lYb3g4NGZkWWd4VmkxOUxpWkMzb0Nr?=
 =?utf-8?B?TXpVZVord1JqWkVreU1NMklWRkFZV3ZuRnh6TXpWT2dlcUM4eGpGSk5NR0Np?=
 =?utf-8?B?TTNBWVF2NGZMYWJlRXIvd2ErL2FGN0RpejZ3UnoxUmk1cll3WFJpa1pjZFNQ?=
 =?utf-8?B?cUlMcUVPSFJQcmZRd3Z6cUNFMGFNbnBFcmpSekxzWE96V29MNU1qemZOUUFT?=
 =?utf-8?B?ejUySHhFc2JkTDAxZXcvK09XQ2hvWmlpTE9WYnJOU0hnYnIyUjNKWDVTemx0?=
 =?utf-8?B?V05zQWQrYUp1NXMxQ3p2L0ZpdE1SWkdMUUplY2pPYktmQTdKRnIyMVNFaWpK?=
 =?utf-8?B?Z3JpUUZEOVhzNkd6cWpLMkxsRS9DeXpYVW91RG4yN0FKb0hVbHAvQUtCRGpP?=
 =?utf-8?B?UlNoN2hhRjYvNXZoci8rK1Y0aXhWRGlaWmdEdW95bjhOcUpzMFZ3RVNkTlM0?=
 =?utf-8?B?VXc4VVJsMzg3MVJrSlNYN3BZSEtZamtSNkc3dU96WkV0Q0ZLK056VHFHZzg5?=
 =?utf-8?B?V2NaajhCZXVjRnM0VnlIQjZ5OEkxZ1BySktpaGFuRWZRQkovVFRuMDdtL0hS?=
 =?utf-8?B?Mk14NUl3OGg4dlg4ZysyTGpTRGw1SW5IZUVOVHcwVEEwSnBWMWJsWW02T2cy?=
 =?utf-8?B?cjJkdis3cnh5bDBycGVJaWxDbStUUjV1K1ZZano4S3RweFo1cTVDWEp6UFlR?=
 =?utf-8?B?VmwzbWF6bC9oZTdBZnpWS2JEOFBUaWdVSUVFemc5WVdlcXJWQzF6U1NJSE41?=
 =?utf-8?B?MVdVWHVOWGlrS1YxSThrdmtuN1g4eHROK1NLbWl2OUFadytWR2VsNjRtN2to?=
 =?utf-8?B?UzJVbUZHV25jdDBzV0tKbjRSK2phbFpFUHpCUFhOUTBPaFkxT21KUEFpV0lq?=
 =?utf-8?B?TlRCVjUyZGt3ZEkyRzJOMFVydmMxRXNLbWcyMXhEUzE1a0tQRzlidmRQKzR5?=
 =?utf-8?B?ZHYzMERjY3czc2dnd1ZGdklrNkc0bVI0L1Q1V3oyOWNSSktFaWF5OVQrY2J2?=
 =?utf-8?B?Q0FNMkhxb3pyN0U3a1pqUTZBZFVzTFUzbmc3RVJ4eG9yTmtscXc1dFB5RXpY?=
 =?utf-8?B?bVlBQWhGWk9ZeFhrUTA1ZExPWkxUYWZ2YWhXSmFmUXpyUm50bktEUmpGaVBl?=
 =?utf-8?B?cmdVd1RTNnplUCsyUGxsK1lObmIzSnBKdzEzVGhEZGp5WUF4VlNRY3VzZ2VX?=
 =?utf-8?B?WTd2ZVA1RmxhWFpjemFnbUNORXROdDFyZ3VrNXZtWU5PQ285YWVmMFp4aXJp?=
 =?utf-8?B?UjJ1b0UycDgwdDJGT01rNVM0K3EwcjNZT3Vxem9GUjVDL1FjQXB3Y1hPNjcy?=
 =?utf-8?B?ZDhZbnoxT056WStSQkFtVkFDdHNoRjNPNUU4NXoreWxqUzVMeE5UVzg3bHlR?=
 =?utf-8?B?QlFJZlRMdXlKTnhKeU9tQzVtTjlzZG53YlBJbGRWanBEayt3S3J4ejRaSjRh?=
 =?utf-8?B?K3NudG0zV2t0ZjBJOFVPMzJUWVBldGVmSkd0QWg4ZVAyOHBSV3p0dXpnTlcr?=
 =?utf-8?Q?hw24S6GpFMc+CRH2jx?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbf71114-c969-48de-292d-08df54408c16
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:00:31.6277 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q0G6Gu1914KiLOpc1blrH6/mX5/zuAIUq0BwdV01Z0usvEbLUzIBkC5NneCoV2i3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6599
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

On 12/7/26 06:47, Perry Yuan wrote:
> The resource manager's eviction_lock protects its eviction_fences array.
> Since commit ddf055b80a54 ("drm/ttm: rework pipelined eviction fence
> handling"), ttm_bo_add_pipelined_eviction_fences() also holds
> eviction_lock while dma_resv_add_fence() scans the BO's reservation list
> for an entry to replace. That list is protected by the reservation lock,
> not by the manager lock.
> 
> v2:
> - drop the dma_fence_is_signaled() skip to avoid hiding bugs (Christian)
> 
> Signed-off-by: Perry Yuan <perry.yuan@amd.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  drivers/gpu/drm/ttm/ttm_bo.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
> index ef56c18ded1b..a4607bd7ee8c 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo.c
> @@ -909,15 +909,16 @@ void ttm_bo_unpin(struct ttm_buffer_object *bo)
>  EXPORT_SYMBOL(ttm_bo_unpin);
>  
>  /*
> - * Add the pipelined eviction fencesto the BO as kernel dependency and reserve new
> - * fence slots.
> + * Add the pipelined eviction fences to the BO as kernel dependencies and
> + * reserve new fence slots.
>   */
>  static int ttm_bo_add_pipelined_eviction_fences(struct ttm_buffer_object *bo,
>  						struct ttm_resource_manager *man,
>  						bool no_wait_gpu)
>  {
> +	struct dma_fence *fences[TTM_NUM_MOVE_FENCES];
>  	struct dma_fence *fence;
> -	int i;
> +	int i, count = 0;
>  
>  	spin_lock(&man->eviction_lock);
>  	for (i = 0; i < TTM_NUM_MOVE_FENCES; i++) {
> @@ -931,11 +932,17 @@ static int ttm_bo_add_pipelined_eviction_fences(struct ttm_buffer_object *bo,
>  				return -EBUSY;
>  			}
>  		} else {
> -			dma_resv_add_fence(bo->base.resv, fence, DMA_RESV_USAGE_KERNEL);
> +			/* The manager may replace this fence once we drop the lock. */
> +			fences[count++] = dma_fence_get(fence);
>  		}
>  	}
>  	spin_unlock(&man->eviction_lock);
>  
> +	for (i = 0; i < count; i++) {
> +		dma_resv_add_fence(bo->base.resv, fences[i], DMA_RESV_USAGE_KERNEL);
> +		dma_fence_put(fences[i]);
> +	}
> +
>  	/* TODO: this call should be removed. */
>  	return dma_resv_reserve_fences(bo->base.resv, 1);
>  }

