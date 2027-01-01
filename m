Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3904606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 10:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RbYkLOVj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB7FA10E389;
	Fri,  1 Jan 2027 10:26:32 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012025.outbound.protection.outlook.com
 [40.107.200.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98FA110E325;
 Fri,  1 Jan 2027 10:26:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fte4CsEZKthg4e0CmQTtfbDMGD8cxihquw7SuTd3vTKmLJ6pToiuTr1hfDYAFvmrrMT+9V+H/Z7XzJShwJXbFq8lkZHQ61eVBTvmLDXnGEPD59zEYpgXSgsgcGsaq6eFJpGTYlRHd+mh05IztHD+8dFnlTopJjv/DX8NQNBfXzJUK6hsgrCwVees0h3RYe+Z70rTzPjkrTLiasEGjBdMddvNeduHsEfYzfgifk1TAXl3WNWYvwhx2hZiiJLEvvOU/wu69siFVlEqeOnjMcIV5DVgT9mLi2sFsksI/PYFIXKY+32duKA/WWWKRMjs+0S2yjh4lhWSTbkTFcYisTPESQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zU6J1xH/KZojvjQ6WzNHgb6Gwb6FDFEunPG6hN0cnlA=;
 b=DY3DEfs7Lw24JirSLkWzWb4mEoIHBYS5bN24tKl3+8rnNGWj52Fc1tkdR2Ca6xocIAXvjO7Di8AC8xvSrNRoLhM0jsNEjPueS6rQy0+ntl6lGzBcL3UPlhEJOHoiKIRHaZp+1yepgtinDCQOkbET+fs4g5jE/tgJ3Huti7HPQtJNBcI79pyN6LJryfARKBKqa4PE/SfYBbDba/mU+ra/nXNMCPgtaTEFBlDUACrt5xtpSi5sm3W8dgKQRNqTHiLBuCj2DkOWlrSQ69X6uWcl1gwEwKEtlp/eMbzIYhrFkOgMoGVTIBJcQPiiSv7Qwhdw9E72qQYNoG56N342U2OuXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zU6J1xH/KZojvjQ6WzNHgb6Gwb6FDFEunPG6hN0cnlA=;
 b=RbYkLOVjHmCryLddHmqSBp9HGxSeg6ZojYLYt2UYLf6Ik5g+GyF4kTFtL4nh3ZL/tAt4r+MgbTdn4cpFwxRMbuMCkHwNSk6Ru6lBFMPnFo8J40AfeZtMtq/Oey7bSikkB3RRrAZpj8Eo//QehZfuFXVPrNVbMqGPL4SqtEFj9EE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB461082.namprd12.prod.outlook.com
 (2603:10b6:207:10f::5) by CH8PR12MB9790.namprd12.prod.outlook.com
 (2603:10b6:610:274::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Fri, 1 Jan
 2027 10:26:21 +0000
Received: from IA4PR12MB461082.namprd12.prod.outlook.com
 ([fe80::e271:aade:e10e:5184]) by IA4PR12MB461082.namprd12.prod.outlook.com
 ([fe80::e271:aade:e10e:5184%6]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 10:26:20 +0000
Message-ID: <48073a49-71ae-4ea9-b0d8-06cac955b767@amd.com>
Date: Fri, 1 Jan 2027 15:56:14 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/2] gpu/buddy: track the dirty ranges of partially
 clear blocks
To: matthew.auld@intel.com, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org
Cc: christian.koenig@amd.com, alexander.deucher@amd.com,
 joelagnelf@nvidia.com, Pierre-eric.Pelloux-prayer@amd.com
References: <20261227173716.2897676-1-Arunpravin.PaneerSelvam@amd.com>
Content-Language: en-US
From: Arunpravin Paneer Selvam <arunpravin.paneerselvam@amd.com>
In-Reply-To: <20261227173716.2897676-1-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0110.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::10) To IA4PR12MB461082.namprd12.prod.outlook.com
 (2603:10b6:207:10f::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR12MB461082:EE_|CH8PR12MB9790:EE_
X-MS-Office365-Filtering-Correlation-Id: f44a6771-d93c-4034-2515-08df67f1ad6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|261022105027099003|261022113327099003|261021121427099003|261022075727099003|261021123027099003|261102130727099003|261026140227099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|6133799003|11063799006|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: szwg9Y+elIZYxCEWGC8nObx3mS4eiHa5JQFweU1CtBEmQ5ve+SUnCYo5RczKPCx8IXLveG5ykxZg2ZfZWe+Ffe/5D6yx18xL2qM7PXTWFAZPYP6f1FLa0Hhw5HfN2qX3GfccsQLDZ0bM0Mwc74V0ucV1wNBDTJu991HVSNCu804qyWDbty3Vvqf7twMRaNAOSQyDFk3+WBBybygfH0m9nGaGSIrLns1kWQSoq8rHDduq49DtTn9XlQCs6GMyCKI2TpYQAW5p76U+NKiihfolnSfCbyRq8f9D1q5OZdFlcRhX9gKd6rz325JVa2DPam6i18zUd2Fe4jNAk6uANET/NM3fMgKdtHlftingmngViT7F/+mw4zi0rwQE5ZxXmAKI58HpwB8bTVq+w8yoRonJXiF48H7tz+MCLI72E8PsPi8WCbrsjlQianQ64cm/MkuZ+WSAxlHClD64RXNeYuA6KmNe3SUct5VF0+UnfFW9fM/G68lUsoEDfaCyRBpgzcZ+p9vy0Op4VGbESSWEl65zE+pEcBNwHEcMq8M8kBW6M5bIU7gMosUx4TF3VXSKnLf+0DlR2Kzvm/WD9frGUr91Qyc+1jMf2t8gn7gLSn8aquT1ysUwDoWxl20aMGwp1LztWBRZXTl7+Ibcu5X/sU/Cpqmfhy5hLWF+3eZ9LC4v5B0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA4PR12MB461082.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261021123027099003)(261102130727099003)(261026140227099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(6133799003)(11063799006)(5023799004)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MVdBaUxzSzh5WUlaQURudEZiWGVWWlhnSTE5eDZlc1N6SVh6M0pST0IwN1FO?=
 =?utf-8?B?OHE2UUNVRmxXVzJ4K0dTN2hqcUk4WDdub1JsNHpCVWpqNVR5SjJPUEI2REJC?=
 =?utf-8?B?Mkk3cy9jcUI0bzFhRjk5SDhXSU5hb2RicE5mMUdpWDFCQ0FaeWk1WkhKbC9Q?=
 =?utf-8?B?Q3JNK1g0bk91d1Z3cHVpUVNLQ2YzM2lIN1lUQ2d2eUt4VUZkeHcxYllyVFZO?=
 =?utf-8?B?ZHpOQnBHd2tqZzlSQm5uNXJRVTZkUmh0TStOK0NyM0M0WGtXbURjWEtlcUd6?=
 =?utf-8?B?WGtnYm04TFBlbWJoWEV2MERUa2xHNnFYVXZhNm1kVjlxQVlqM3hzaHlqU25t?=
 =?utf-8?B?blZNTEhiaVNZUzA2UVA3YjByVVlnT2JoWkZxQ0hFc3NVYjRqOXZTT083d2Zu?=
 =?utf-8?B?QUduUnFPR1RmMFQyc2tBVUo2U0g0d1VySUJXdFZGUi83K2R1THpXbW15L25L?=
 =?utf-8?B?YWZlcEtxVlhkd2d2MzFiWUNTbU5CdnlaMm9wVUIvOVFUUTA2eFJya1pYTjdo?=
 =?utf-8?B?Q2RFOTJsK3FnQUNDVmxlZGdFdmJtaTNTSFB1Yjc1elRwd2Y4MURiVGhOZm1p?=
 =?utf-8?B?L25jL2NndG1kd0hnelZ2REk4bnA4enoyWlpSM1NuQUZ2NWFVdlo4ZWhRRXVj?=
 =?utf-8?B?Ty9UdUtadmZvWmYwRnY5VkRTWkdYQ0Z6NE51NzRZZG1lZzY1a0kxRlRIRDYy?=
 =?utf-8?B?WTFJSGZkcjJ0V0xPS0VpZ09aOWY1SHVuR2ZtQUdFeHdPRXFiQVlGUVhFSC9o?=
 =?utf-8?B?Q3poc2hFTGNGdkJwV3N0c0dnYk9IeHlnOEp0elpuNTBRaDBhSE5Xd015K3NX?=
 =?utf-8?B?b3I3Tyt0NGw3REhkK3NzVFp6am5STU00SlNScDFaN1Z1OTFISm9RcmZneUVm?=
 =?utf-8?B?VEZIb3NSMjlQWFpvdFJOZmVacStScXIyR0RCRElnSGR6RjF0SWIzM3REbEhX?=
 =?utf-8?B?Y2xQM3dYMUN3RHZaQ1g0T2kxMjJWZFhJTytQbWRHNzJuQXZkTy90Sy9SbTUz?=
 =?utf-8?B?WGZCc3ErNmZpS2lTSUVtQWNPV3pCY21Db2ZFbElpcnhPeVRNTXNmZEQrUVR6?=
 =?utf-8?B?dXBlRkpaSzNtejEyK2k4cW9rQjg1eU9DbmNlem5kN0E2VFdhZXdNRUMwL1Y5?=
 =?utf-8?B?cldvTjNSTlkzUTFQc2NnNUdCeDBjU0xzSmFaNW1sTVNyZUVDU1htbEFOVldS?=
 =?utf-8?B?SklkQnM0bndybmR0UFN1NkpBY3Q2ei9Dc2VudWI1dUtrZ3p3VndUN3YwKzlL?=
 =?utf-8?B?Qlp3QjN4NVFwelNxdE04T1M0Q0lZd2ZSVlB3UnlrODBKYS81MDJYdjd2dHZu?=
 =?utf-8?B?MDVlWHJiVmZhLyt1MmtlbkF3REg1OWNQdEFEdEZ5c1NiM2FxZzI5eEgyQnBY?=
 =?utf-8?B?L0ZFeS9xeFdDNXFiTFEvTmxVTWdXbkFwcFlabVg2RUpud1NHbkM3V0JDUU5j?=
 =?utf-8?B?MVdvbnRFcllRUGM1SUhBM0JBWEVkY3ZMYzlsZWdwLzNsQ2Q4ZnFHNXZmdzhI?=
 =?utf-8?B?TVRmWFFSTnBaZ2l4dGdOTDkrb1l5SHpodFdvNnRWUEYxT3FISEE3OXNkMml0?=
 =?utf-8?B?ZVUyR25mTUg0MUhZWEpRT3RjSFg1dm54S3g1N0xIdVlyaXVwY3JyeHZTeUtV?=
 =?utf-8?B?dkxCSGYvazRQY2ZjMktLWTAxT01Ed2k2dmtvYjhZamRRNENjRXFCOEliMk9o?=
 =?utf-8?B?dXVVOEswZ1krT2xQUUNqc1dBK29XY2FEdU1pVUIxNkVUOUhuN3dsRkRSNjgr?=
 =?utf-8?B?RUlQa1pBaTdZdEwzWDk5alYvblo3TkZ3eUxoMy9SRENSNmZvV1VMU3AxVng4?=
 =?utf-8?B?dzJSOVRyMmpiK3k2d050VEV0aWxBQlFqTVFCSDQ4YWx0RlF6Ym50VVJvSFc3?=
 =?utf-8?B?QXh5MERRNVhDUXZmS2hMRVJKNnZ0RW9mRFdaU3Bid1pmSGVRUW5lbnVXRGlv?=
 =?utf-8?B?TlZPMFVjSEZzblVMdkJ0c0pRUmxIZjB3SjBXVENKS0NXYXAyVWFhdjVNaGJF?=
 =?utf-8?B?aTNSMnlCaWJMVlFzVlN2QlR4c1Zib1Q1SFAwZWJTYW5DN3ZzQ0dFWkNWMVdi?=
 =?utf-8?B?TzRsV0xvWHU1OGFDdTVmZmlXdjBlT1Vzdi80a2xvbEdQU0J1WnFHUnhET0xm?=
 =?utf-8?B?cEhaSmpZVnNubklSWGxlSGZiUVl6UlpORmw3MnZNeE10TTNHbjFLbFNPWUxa?=
 =?utf-8?B?STNhU2pPdWJLZHVncXJ2d2pMckJNT0RiWnRBNzlnZzJWdFBXWGtmdzZyaDA3?=
 =?utf-8?B?WlVOZjFGd3dCUk5CdUNuZ1dVNjJoYUhUNkxDbmpMbUE4SU1oMlBVeUJ5eTho?=
 =?utf-8?B?UlhUSmhDN28rMmx3UWt3RTB6VWJyNWY3a2tzdnFJM0ZzZTAvZWFyQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f44a6771-d93c-4034-2515-08df67f1ad6d
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB461082.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 10:26:20.7626 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a15ZCYPiZjf1/ggAB5tGqVmTp2Osew45l/rhRIMO0kmzggLFjNnGuVQXnDuAHOv0BMsf/kjr4aFAuD8C+aIqhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9790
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matthew,

Could you please review this patch as well.

On the Sashiko findings:

- extent_alloc() OOM: As discussed earlier, if extent_alloc() fails we
   just print a warning (pr_warn_once), same as the existing upstream
   behaviour. It is a small GFP_KERNEL allocation that only fails under
   extreme memory pressure, so I think the warning is sufficient for now.

- Unbounded dirty_extents list: The extents are moved from mm->dirty,
   not duplicated. A block can hold at most block_size / (2 * chunk_size)
   extents, and that worst case needs heavily fragmented VRAM, so this is
   rare in practice.

- __alloc_contig_try_harder() churn: This function is only used when a
   normal contiguous allocation has already failed, so it rarely runs.
   When one of its attempts fails, we put the dirty ranges back into
   mm->dirty, which costs a little extra work. Avoiding that would need
   a lot more code for a rarely used path, so I'd prefer to keep it as
   it is.

Thanks,
Arun.

On 12/27/2026 11:07 PM, Arunpravin Paneer Selvam wrote:
> When a partially clear (mixed) block is allocated, the driver cannot
> tell which parts of it are dirty, so it has to clear the whole block.
> A large block that is mostly clear with only a few dirty parts is then
> cleared in full, which wastes time.
>
> For a clear allocation, move the dirty extents inside a mixed block
> from the dirty tracker onto the block, so drivers can clear only those.
> Drivers walk them with gpu_buddy_for_each_dirty_range() and free them
> with gpu_buddy_block_free_dirty_ranges(). If saving them fails, the
> whole block is cleared as before.
>
> v6:
>    - Skip detaching the dirty ranges of a block that is trimmed right
>      after allocation (sashiko).
> v5:
>    - Drop cond_resched() from gpu_dirty_extents_free(), the list is short.
> v4:
>    - Force a whole-block clear if gpu_buddy_block_trim() fails (sashiko).
>    - Insert interior extents directly when restoring dirty ranges
>      (sashiko).
>    - Call cond_resched() while freeing dirty extents (sashiko).
> v3:
>    - Use rb_first()/rb_next() and skip empty dirty lists to cut latency.
>    - Move the union after rb/link so the Rust bindings still build;
>      pahole shows the struct size and cache lines are unchanged (sashiko).
> v2:
>    - Keep the block's dirty extents in a list, not an array (Matthew).
>    - Add gpu_buddy_for_each_dirty_range() (Matthew).
>
> Co-developed-by: Matthew Auld <matthew.auld@intel.com>
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
> ---
>   drivers/gpu/buddy.c                | 332 ++++++++++++++++++++++-------
>   drivers/gpu/tests/gpu_buddy_test.c | 191 +++++++++++++++++
>   include/linux/gpu_buddy.h          | 118 +++++++++-
>   3 files changed, 562 insertions(+), 79 deletions(-)
>
> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af9a..e2c784ddccf08d0 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c
> @@ -173,6 +173,26 @@ next_extent(struct gpu_dirty_tracker *dirty_tracker, u64 offset)
>   	return dirty_extent;
>   }
>   
> +static struct gpu_dirty_extent *
> +first_overlap_extent(struct gpu_dirty_tracker *dirty_tracker, u64 start)
> +{
> +	struct gpu_dirty_extent *dirty_extent;
> +
> +	dirty_extent = prev_extent(dirty_tracker, start + 1);
> +	if (!dirty_extent) {
> +		struct rb_node *first = rb_first(&dirty_tracker->root);
> +
> +		return first ? rb_entry(first, struct gpu_dirty_extent, rb) : NULL;
> +	}
> +	if (dirty_extent->end <= start) {
> +		struct rb_node *next = rb_next(&dirty_extent->rb);
> +
> +		return next ? rb_entry(next, struct gpu_dirty_extent, rb) : NULL;
> +	}
> +
> +	return dirty_extent;
> +}
> +
>   static void insert_extent(struct gpu_dirty_tracker *dirty_tracker,
>   			  struct gpu_dirty_extent *dirty_extent)
>   {
> @@ -236,9 +256,12 @@ static void gpu_dirty_tracker_fini(struct gpu_dirty_tracker *dirty_tracker)
>   /*
>    * Mark the range [start, start + size] as dirty. Merge with the neighbour on
>    * each side if they are contiguous, so the tree never holds two adjacent ranges.
> + * When @reuse is non-NULL, it is consumed as the tree node if no neighbour
> + * merge occurs (avoiding allocation) and freed otherwise.
>    */
> -static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker,
> -					 u64 start, u64 size)
> +static void __gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker,
> +					   u64 start, u64 size,
> +					   struct gpu_dirty_extent *reuse)
>   {
>   	struct gpu_dirty_extent *left, *right, *dirty_extent;
>   	u64 end = start + size;
> @@ -260,20 +283,26 @@ static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker
>   		remove_extent(dirty_tracker, right);
>   		left->end = right->end;
>   		extent_free(dirty_tracker, right);
> +		if (reuse)
> +			extent_free(dirty_tracker, reuse);
>   		insert_extent(dirty_tracker, left);
>   	} else if (left) {
>   		/* Extend left neighbour rightwards. */
>   		remove_extent(dirty_tracker, left);
>   		left->end = end;
> +		if (reuse)
> +			extent_free(dirty_tracker, reuse);
>   		insert_extent(dirty_tracker, left);
>   	} else if (right) {
>   		/* Extend right neighbour leftwards. */
>   		remove_extent(dirty_tracker, right);
>   		right->start = start;
> +		if (reuse)
> +			extent_free(dirty_tracker, reuse);
>   		insert_extent(dirty_tracker, right);
>   	} else {
>   		/* Standalone extent. */
> -		dirty_extent = extent_alloc(dirty_tracker);
> +		dirty_extent = reuse ?: extent_alloc(dirty_tracker);
>   		if (!dirty_extent) {
>   			pr_warn_once("dirty extent allocation failed, skipping tracker update\n");
>   			return;
> @@ -286,22 +315,43 @@ static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker
>   	dirty_tracker->total_dirty += size;
>   }
>   
> +static void gpu_dirty_tracker_mark_dirty(struct gpu_dirty_tracker *dirty_tracker,
> +					 u64 start, u64 size)
> +{
> +	__gpu_dirty_tracker_mark_dirty(dirty_tracker, start, size, NULL);
> +}
> +
> +static void gpu_dirty_extents_free(struct list_head *extents)
> +{
> +	struct gpu_dirty_extent *ext, *tmp;
> +
> +	list_for_each_entry_safe(ext, tmp, extents, link) {
> +		list_del(&ext->link);
> +		kmem_cache_free(slab_extents, ext);
> +	}
> +}
> +
>   /*
>    * Remove the range [start, start + size] from the dirty tracker. Punch the
>    * range out of every overlapping dirty extent, splitting one extent in two if
>    * the removed range falls strictly inside it.
> + *
> + * If @out is non-NULL, the dirty sub-ranges inside [start, start + size] are
> + * appended to @out in ascending address order. Interior extents are moved
> + * directly off the tree with zero allocation; boundary-straddling extents
> + * allocate a clipped node (at most two). On allocation failure @out is
> + * emptied so the caller falls back to clearing the whole block.
>    */
>   static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_tracker,
> -					   u64 start, u64 size)
> +					   u64 start, u64 size,
> +					   struct list_head *out)
>   {
>   	struct gpu_dirty_extent *dirty_extent, *next;
>   	u64 end = start + size;
>   
>   	gpu_buddy_assert(size);
>   
> -	dirty_extent = prev_extent(dirty_tracker, start + 1);
> -	if (!dirty_extent)
> -		dirty_extent = next_extent(dirty_tracker, start);
> +	dirty_extent = first_overlap_extent(dirty_tracker, start);
>   
>   	while (dirty_extent && dirty_extent->start < end) {
>   		struct rb_node *next_node = rb_next(&dirty_extent->rb);
> @@ -313,19 +363,20 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
>   		else
>   			next = NULL;
>   
> -		/* Skip a non-overlapping neighbour returned by prev_extent(). */
> -		if (extent_end <= start) {
> -			dirty_extent = next;
> -			continue;
> -		}
> -
>   		if (extent_start < start && extent_end > end) {
>   			/*
>   			 * Removed range lies strictly inside this dirty extent:
>   			 * split it into the dirty left and right halves.
> +			 * The whole range is dirty, so drop @out to fall back
> +			 * to clearing the entire block without allocating.
>   			 */
>   			struct gpu_dirty_extent *right = extent_alloc(dirty_tracker);
>   
> +			if (out) {
> +				gpu_dirty_extents_free(out);
> +				out = NULL;
> +			}
> +
>   			if (!right) {
>   				pr_warn_once("dirty extent allocation failed, skipping tracker update\n");
>   				dirty_extent = next;
> @@ -343,11 +394,14 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
>   
>   			dirty_tracker->total_dirty -= size;
>   		} else if (extent_start >= start && extent_end <= end) {
> -			/* Extent fully covered: drop it. */
> +			/* Extent fully covered: detach onto @out or drop it. */
>   			remove_extent(dirty_tracker, dirty_extent);
> -			extent_free(dirty_tracker, dirty_extent);
> -
>   			dirty_tracker->total_dirty -= (extent_end - extent_start);
> +
> +			if (out)
> +				list_add_tail(&dirty_extent->link, out);
> +			else
> +				extent_free(dirty_tracker, dirty_extent);
>   		} else if (extent_start < start) {
>   			/* Extent overlaps from the left: trim its right end. */
>   			remove_extent(dirty_tracker, dirty_extent);
> @@ -355,6 +409,19 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
>   			insert_extent(dirty_tracker, dirty_extent);
>   
>   			dirty_tracker->total_dirty -= (extent_end - start);
> +
> +			if (out) {
> +				struct gpu_dirty_extent *clip = extent_alloc(dirty_tracker);
> +
> +				if (clip) {
> +					clip->start = start;
> +					clip->end = extent_end;
> +					list_add_tail(&clip->link, out);
> +				} else {
> +					gpu_dirty_extents_free(out);
> +					out = NULL;
> +				}
> +			}
>   		} else {
>   			/* Extent overlaps from the right: trim its left end. */
>   			remove_extent(dirty_tracker, dirty_extent);
> @@ -362,6 +429,19 @@ static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
>   			insert_extent(dirty_tracker, dirty_extent);
>   
>   			dirty_tracker->total_dirty -= (end - extent_start);
> +
> +			if (out) {
> +				struct gpu_dirty_extent *clip = extent_alloc(dirty_tracker);
> +
> +				if (clip) {
> +					clip->start = extent_start;
> +					clip->end = end;
> +					list_add_tail(&clip->link, out);
> +				} else {
> +					gpu_dirty_extents_free(out);
> +					out = NULL;
> +				}
> +			}
>   		}
>   
>   		dirty_extent = next;
> @@ -610,12 +690,76 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
>   	return block;
>   }
>   
> +/**
> + * gpu_buddy_block_free_dirty_ranges - release dirty sub-ranges of an allocated block
> + * @block: allocated block
> + *
> + * Frees any detached dirty extents stored on @block once the driver has
> + * finished clearing them. Safe to call without holding the buddy allocator
> + * lock while the caller owns @block. Any unreleased extents are also freed
> + * automatically when @block is returned to the allocator.
> + */
> +void gpu_buddy_block_free_dirty_ranges(struct gpu_buddy_block *block)
> +{
> +	gpu_buddy_assert(gpu_buddy_block_is_allocated(block));
> +
> +	gpu_dirty_extents_free(&block->dirty_extents);
> +}
> +EXPORT_SYMBOL(gpu_buddy_block_free_dirty_ranges);
> +
>   static void gpu_block_free(struct gpu_buddy *mm,
>   			   struct gpu_buddy_block *block)
>   {
> +	if (gpu_buddy_block_is_allocated(block) &&
> +	    unlikely(!list_empty(&block->dirty_extents)))
> +		gpu_dirty_extents_free(&block->dirty_extents);
>   	kmem_cache_free(slab_blocks, block);
>   }
>   
> +static void gpu_buddy_remove_dirty(struct gpu_buddy *mm,
> +				   struct gpu_buddy_block *block,
> +				   unsigned long flags)
> +{
> +	u64 start = gpu_buddy_block_offset(block);
> +	u64 size = gpu_buddy_block_size(mm, block);
> +	struct list_head *out = NULL;
> +
> +	INIT_LIST_HEAD(&block->dirty_extents);
> +
> +	if (gpu_buddy_block_is_clear(block))
> +		return;
> +
> +	if (block->has_clear && (flags & GPU_BUDDY_CLEAR_ALLOCATION))
> +		out = &block->dirty_extents;
> +
> +	gpu_dirty_tracker_remove_range(&mm->dirty, start, size, out);
> +}
> +
> +static void gpu_buddy_restore_dirty(struct gpu_buddy *mm,
> +				    struct gpu_buddy_block *block)
> +{
> +	u64 block_start = gpu_buddy_block_offset(block);
> +	u64 block_end = block_start + gpu_buddy_block_size(mm, block);
> +	struct gpu_dirty_extent *ext, *tmp;
> +
> +	/*
> +	 * The block's range is absent from mm->dirty and detached extents are
> +	 * non-adjacent, so only extents touching the block boundary can merge
> +	 * with existing neighbours.
> +	 */
> +	list_for_each_entry_safe(ext, tmp, &block->dirty_extents, link) {
> +		list_del(&ext->link);
> +		if (ext->start == block_start || ext->end == block_end) {
> +			__gpu_dirty_tracker_mark_dirty(&mm->dirty, ext->start,
> +						       ext->end - ext->start,
> +						       ext);
> +		} else {
> +			insert_extent(&mm->dirty, ext);
> +			mm->dirty.total_dirty += ext->end - ext->start;
> +		}
> +	}
> +}
> +
>   static struct gpu_buddy_block *
>   rbtree_get_free_block(const struct rb_node *node)
>   {
> @@ -758,8 +902,14 @@ static void __mark_free(struct gpu_buddy *mm,
>   			struct gpu_buddy_block *block,
>   			enum gpu_block_state block_state)
>   {
> -	if (gpu_buddy_block_is_allocated(block))
> +	if (gpu_buddy_block_is_allocated(block)) {
> +		if (unlikely(!list_empty(&block->dirty_extents)))
> +			gpu_dirty_extents_free(&block->dirty_extents);
>   		mm->used_scoreboard[gpu_buddy_block_order(block)]--;
> +	}
> +
> +	block->left = NULL;
> +	block->right = NULL;
>   
>   	block->header &= ~GPU_BUDDY_HEADER_STATE;
>   	block->header |= GPU_BUDDY_FREE;
> @@ -1028,6 +1178,7 @@ static int split_block(struct gpu_buddy *mm,
>   				       offset + (mm->chunk_size << block_order));
>   	if (!block->right) {
>   		gpu_block_free(mm, block->left);
> +		block->left = NULL;
>   		return -ENOMEM;
>   	}
>   
> @@ -1192,11 +1343,25 @@ static void __gpu_buddy_free_list(struct gpu_buddy *mm,
>   		 * Coalesce contiguous dirty blocks into one extent update so
>   		 * a multi-block contiguous free costs a single mark_dirty().
>   		 * Flush the pending extent and start over on a gap.
> +		 *
> +		 * On internal rollback (!mark_clear && !mark_dirty), restore
> +		 * detached dirty extents of mixed blocks directly so their
> +		 * clear sub-ranges are preserved.
>   		 */
>   		if (!gpu_buddy_block_is_clear(block)) {
> -			if (dirty_size &&
> -			    (dirty_start + dirty_size == offset ||
> -			     offset + size == dirty_start)) {
> +			if (!mark_clear && !mark_dirty &&
> +			    !list_empty(&block->dirty_extents)) {
> +				if (dirty_size) {
> +					gpu_dirty_tracker_mark_dirty(&mm->dirty,
> +								     dirty_start,
> +								     dirty_size);
> +					dirty_size = 0;
> +				}
> +				gpu_buddy_restore_dirty(mm, block);
> +				block->has_clear = true;
> +			} else if (dirty_size &&
> +				   (dirty_start + dirty_size == offset ||
> +				    offset + size == dirty_start)) {
>   				dirty_start = min(dirty_start, offset);
>   				dirty_size += size;
>   			} else {
> @@ -1634,18 +1799,12 @@ static int __alloc_range(struct gpu_buddy *mm,
>   
>   		if (contains(start, end, block_start, block_end)) {
>   			if (gpu_buddy_block_is_free(block)) {
> -				u64 block_offset;
>   				u64 block_size;
>   
>   				block_size = gpu_buddy_block_size(mm, block);
> -				block_offset = gpu_buddy_block_offset(block);
> -
> -				if (!gpu_buddy_block_is_clear(block))
> -					gpu_dirty_tracker_remove_range(&mm->dirty,
> -								       block_offset,
> -								       block_size);
> -
> +				gpu_buddy_remove_dirty(mm, block, flags);
>   				mark_allocated(mm, block);
> +
>   				total_allocated += block_size;
>   				mm->avail -= block_size;
>   
> @@ -1801,35 +1960,18 @@ static int __alloc_contig_try_harder(struct gpu_buddy *mm,
>   	return -ENOSPC;
>   }
>   
> -/**
> - * gpu_buddy_block_trim - free unused pages
> - *
> - * @mm: GPU buddy manager
> - * @start: start address to begin the trimming.
> - * @new_size: original size requested
> - * @blocks: Input and output list of allocated blocks.
> - * MUST contain single block as input to be trimmed.
> - * On success will contain the newly allocated blocks
> - * making up the @new_size. Blocks always appear in
> - * ascending order
> - *
> - * For contiguous allocation, we round up the size to the nearest
> - * power of two value, drivers consume *actual* size, so remaining
> - * portions are unused and can be optionally freed with this function
> - *
> - * Returns:
> - * 0 on success, error code on failure.
> - */
> -int gpu_buddy_block_trim(struct gpu_buddy *mm,
> -			 u64 *start,
> -			 u64 new_size,
> -			 struct list_head *blocks)
> +static int __gpu_buddy_block_trim(struct gpu_buddy *mm,
> +				  u64 *start,
> +				  u64 new_size,
> +				  struct list_head *blocks,
> +				  unsigned long flags,
> +				  bool tracked)
>   {
>   	struct gpu_buddy_block *parent;
>   	struct gpu_buddy_block *block;
> +	enum gpu_block_state orig_state;
>   	u64 block_start, block_end;
>   	LIST_HEAD(dfs);
> -	bool was_clear;
>   	u64 new_start;
>   	int err;
>   
> @@ -1873,12 +2015,21 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
>   
>   	list_del(&block->link);
>   
> -	was_clear = gpu_buddy_block_is_clear(block);
> -
> -	if (!was_clear)
> +	if (gpu_buddy_block_is_clear(block)) {
> +		orig_state = GPU_BLOCK_CLEAR;
> +	} else if (tracked) {
> +		/* The block's dirty ranges are still in mm->dirty */
> +		orig_state = gpu_dirty_range_state(&mm->dirty, block_start,
> +						   block_end - block_start);
> +	} else if (!list_empty(&block->dirty_extents)) {
> +		orig_state = GPU_BLOCK_MIXED;
> +		gpu_buddy_restore_dirty(mm, block);
> +	} else {
> +		orig_state = GPU_BLOCK_DIRTY;
>   		gpu_dirty_tracker_mark_dirty(&mm->dirty,
>   					     gpu_buddy_block_offset(block),
>   					     gpu_buddy_block_size(mm, block));
> +	}
>   
>   	/*
>   	 * Detach the block to prevent recursively freeing this node, and to
> @@ -1888,22 +2039,24 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
>   	parent = block->parent;
>   	block->parent = NULL;
>   
> -	__mark_free(mm, block, was_clear ? GPU_BLOCK_CLEAR : GPU_BLOCK_DIRTY);
> +	__mark_free(mm, block, orig_state);
>   	mm->avail += gpu_buddy_block_size(mm, block);
>   
>   	list_add(&block->tmp_link, &dfs);
>   	err =  __alloc_range(mm, &dfs, new_start, new_size,
> -			     was_clear ? GPU_BUDDY_CLEAR_ALLOCATION : 0,
> +			     orig_state != GPU_BLOCK_DIRTY ?
> +			     flags & GPU_BUDDY_CLEAR_ALLOCATION : 0,
>   			     blocks, NULL);
>   	if (err) {
> +		/*
> +		 * OOM during __alloc_range() rollback may have dropped a dirty
> +		 * extent from mm->dirty; drop detached ranges so the caller
> +		 * falls back to clearing the whole block.
> +		 */
> +		gpu_buddy_remove_dirty(mm, block, 0);
>   		mark_allocated(mm, block);
>   		mm->avail -= gpu_buddy_block_size(mm, block);
> -		if (!was_clear) {
> -			gpu_dirty_tracker_remove_range(&mm->dirty,
> -						       gpu_buddy_block_offset(block),
> -						       gpu_buddy_block_size(mm, block));
> -		}
> -		if (was_clear)
> +		if (orig_state == GPU_BLOCK_CLEAR)
>   			block->header |= GPU_BUDDY_HEADER_CLEAR;
>   		list_add(&block->link, blocks);
>   	}
> @@ -1912,6 +2065,34 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
>   	update_subtree_max_free_order(parent);
>   	return err;
>   }
> +
> +/**
> + * gpu_buddy_block_trim - free unused pages
> + *
> + * @mm: GPU buddy manager
> + * @start: start address to begin the trimming.
> + * @new_size: original size requested
> + * @blocks: Input and output list of allocated blocks.
> + * MUST contain single block as input to be trimmed.
> + * On success will contain the newly allocated blocks
> + * making up the @new_size. Blocks always appear in
> + * ascending order
> + *
> + * For contiguous allocation, we round up the size to the nearest
> + * power of two value, drivers consume *actual* size, so remaining
> + * portions are unused and can be optionally freed with this function
> + *
> + * Returns:
> + * 0 on success, error code on failure.
> + */
> +int gpu_buddy_block_trim(struct gpu_buddy *mm,
> +			 u64 *start,
> +			 u64 new_size,
> +			 struct list_head *blocks)
> +{
> +	return __gpu_buddy_block_trim(mm, start, new_size, blocks,
> +				      GPU_BUDDY_CLEAR_ALLOCATION, false);
> +}
>   EXPORT_SYMBOL(gpu_buddy_block_trim);
>   
>   static bool dirty_steer_window(struct gpu_buddy *mm, u64 req_size,
> @@ -2000,6 +2181,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
>   	unsigned int min_order, order;
>   	LIST_HEAD(allocated);
>   	unsigned long pages;
> +	bool trim;
>   	int err;
>   
>   	gpu_buddy_driver_lock_held(mm);
> @@ -2048,6 +2230,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
>   	pages = size >> ilog2(mm->chunk_size);
>   	order = fls(pages) - 1;
>   	min_order = ilog2(min_block_size) - ilog2(mm->chunk_size);
> +	trim = !(flags & GPU_BUDDY_TRIM_DISABLE) && original_size != size;
>   
>   	if (order > mm->max_order || size > mm->size) {
>   		if ((flags & GPU_BUDDY_CONTIGUOUS_ALLOCATION) &&
> @@ -2112,10 +2295,14 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
>   			goto err_free;
>   		} while (1);
>   
> -		if (!gpu_buddy_block_is_clear(block))
> -			gpu_dirty_tracker_remove_range(&mm->dirty,
> -						       gpu_buddy_block_offset(block),
> -						       gpu_buddy_block_size(mm, block));
> +		/*
> +		 * The last block is trimmed below, which removes the dirty
> +		 * ranges of the part it keeps, so leave them in mm->dirty.
> +		 */
> +		if (trim && pages == BIT(order))
> +			INIT_LIST_HEAD(&block->dirty_extents);
> +		else
> +			gpu_buddy_remove_dirty(mm, block, flags);
>   
>   		mark_allocated(mm, block);
>   		mm->avail -= gpu_buddy_block_size(mm, block);
> @@ -2130,8 +2317,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
>   	} while (1);
>   
>   	/* Trim the allocated block to the required size */
> -	if (!(flags & GPU_BUDDY_TRIM_DISABLE) &&
> -	    original_size != size) {
> +	if (trim) {
>   		struct list_head *trim_list;
>   		LIST_HEAD(temp);
>   		u64 trim_size;
> @@ -2147,10 +2333,10 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
>   				(size - original_size);
>   		}
>   
> -		gpu_buddy_block_trim(mm,
> -				     NULL,
> -				     trim_size,
> -				     trim_list);
> +		/* On failure, remove the dirty ranges left in mm->dirty */
> +		if (__gpu_buddy_block_trim(mm, NULL, trim_size, trim_list,
> +					   flags, true))
> +			gpu_buddy_remove_dirty(mm, block, 0);
>   
>   		if (!list_empty(&temp))
>   			list_splice_tail(trim_list, &allocated);
> diff --git a/drivers/gpu/tests/gpu_buddy_test.c b/drivers/gpu/tests/gpu_buddy_test.c
> index 9aaca2fc6a02fb2..ec2e2fe90bfddd7 100644
> --- a/drivers/gpu/tests/gpu_buddy_test.c
> +++ b/drivers/gpu/tests/gpu_buddy_test.c
> @@ -1689,6 +1689,196 @@ static void gpu_test_buddy_alloc_range_clear_guard(struct kunit *test)
>   	gpu_buddy_fini(&mm);
>   }
>   
> +static void gpu_test_buddy_mixed_dirty_ranges(struct kunit *test)
> +{
> +	const u64 chunk = SZ_1M, mm_size = 32 * SZ_1M;
> +	struct gpu_buddy_block *block;
> +	struct gpu_dirty_range range;
> +	struct gpu_buddy mm;
> +	u64 expected[][2] = {
> +		{  8 * chunk,  9 * chunk },
> +		{ 10 * chunk, 12 * chunk },
> +		{ 13 * chunk, 14 * chunk },
> +		{ 15 * chunk, 16 * chunk },
> +	};
> +	LIST_HEAD(blocks);
> +	LIST_HEAD(clear_tmp);
> +	LIST_HEAD(dirty_tmp);
> +	unsigned int i, n;
> +	u64 clear_before;
> +
> +	KUNIT_ASSERT_FALSE_MSG(test, gpu_buddy_init(&mm, mm_size, chunk),
> +			       "buddy_init failed\n");
> +
> +	/*
> +	 * Start fully clear, then dirty specific runs around and inside the
> +	 * naturally aligned 8 MiB block [8M, 16M):
> +	 *   [ 7M,  9M) dirty  (straddles left boundary)
> +	 *   [ 9M, 10M) clear
> +	 *   [10M, 12M) dirty  (interior)
> +	 *   [12M, 13M) clear
> +	 *   [13M, 14M) dirty  (interior)
> +	 *   [14M, 15M) clear
> +	 *   [15M, 17M) dirty  (straddles right boundary)
> +	 */
> +	gpu_buddy_reset_clear(&mm, true);
> +	KUNIT_ASSERT_EQ(test, gpu_buddy_clear_avail(&mm), mm_size);
> +
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 7 * chunk, 9 * chunk,
> +							2 * chunk, chunk, &dirty_tmp,
> +							GPU_BUDDY_RANGE_ALLOCATION));
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 10 * chunk, 12 * chunk,
> +							2 * chunk, chunk, &dirty_tmp,
> +							GPU_BUDDY_RANGE_ALLOCATION));
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 13 * chunk, 14 * chunk,
> +							chunk, chunk, &dirty_tmp,
> +							GPU_BUDDY_RANGE_ALLOCATION));
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 15 * chunk, 17 * chunk,
> +							2 * chunk, chunk, &dirty_tmp,
> +							GPU_BUDDY_RANGE_ALLOCATION));
> +	gpu_buddy_free_list(&mm, &dirty_tmp, 0);
> +
> +	/* 7 MiB dirty across 32 MiB -> 25 MiB clear */
> +	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), mm_size - 7 * chunk);
> +
> +	/* Allocate mixed block [8M, 16M) with CLEAR_ALLOCATION */
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 8 * chunk, 16 * chunk,
> +							8 * chunk, 8 * chunk, &blocks,
> +							GPU_BUDDY_RANGE_ALLOCATION |
> +							GPU_BUDDY_CLEAR_ALLOCATION));
> +	KUNIT_ASSERT_TRUE(test, list_is_singular(&blocks));
> +	block = list_first_entry(&blocks, struct gpu_buddy_block, link);
> +	KUNIT_EXPECT_FALSE(test, gpu_buddy_block_is_clear(block));
> +
> +	/* Verify detached dirty ranges match exactly (left, 2 interior, right) */
> +	n = 0;
> +	gpu_buddy_for_each_dirty_range(&mm, block, &range) {
> +		KUNIT_ASSERT_LT(test, n, ARRAY_SIZE(expected));
> +		KUNIT_EXPECT_EQ(test, range.start, expected[n][0]);
> +		KUNIT_EXPECT_EQ(test, range.end, expected[n][1]);
> +		n++;
> +	}
> +	KUNIT_EXPECT_EQ(test, n, ARRAY_SIZE(expected));
> +
> +	/* [8M, 16M) consumed 3M clear and 5M dirty; 2M dirty remains outside */
> +	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), mm_size - 8 * chunk - 2 * chunk);
> +
> +	/* Releasing dirty ranges early falls back to whole-block iteration */
> +	gpu_buddy_block_free_dirty_ranges(block);
> +	n = 0;
> +	gpu_buddy_for_each_dirty_range(&mm, block, &range) {
> +		KUNIT_EXPECT_EQ(test, range.start, 8 * chunk);
> +		KUNIT_EXPECT_EQ(test, range.end, 16 * chunk);
> +		n++;
> +	}
> +	KUNIT_EXPECT_EQ(test, n, 1U);
> +
> +	gpu_buddy_free_list(&mm, &blocks, GPU_BUDDY_CLEARED);
> +
> +	/* Fully clear block yields 0 dirty ranges */
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, 4 * chunk,
> +							4 * chunk, 4 * chunk, &clear_tmp,
> +							GPU_BUDDY_RANGE_ALLOCATION |
> +							GPU_BUDDY_CLEAR_ALLOCATION));
> +	block = list_first_entry(&clear_tmp, struct gpu_buddy_block, link);
> +	KUNIT_EXPECT_TRUE(test, gpu_buddy_block_is_clear(block));
> +	n = 0;
> +	gpu_buddy_for_each_dirty_range(&mm, block, &range)
> +		n++;
> +	KUNIT_EXPECT_EQ(test, n, 0U);
> +	gpu_buddy_free_list(&mm, &clear_tmp, GPU_BUDDY_CLEARED);
> +
> +	/*
> +	 * Trimming a mixed block preserves partial-clear ranges on both the
> +	 * kept blocks and the trimmed-off remainder.
> +	 * Setup [0, 4M): [0, 1M) dirty, [1M, 3M) clear, [3M, 4M) clear.
> +	 */
> +	gpu_buddy_reset_clear(&mm, true);
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, chunk,
> +							chunk, chunk, &dirty_tmp,
> +							GPU_BUDDY_RANGE_ALLOCATION));
> +	gpu_buddy_free_list(&mm, &dirty_tmp, 0);
> +
> +	/* Allocate mixed [0, 4M) and trim to [0, 3M) */
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, 4 * chunk,
> +							4 * chunk, 4 * chunk, &blocks,
> +							GPU_BUDDY_RANGE_ALLOCATION |
> +							GPU_BUDDY_CLEAR_ALLOCATION));
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_block_trim(&mm, NULL, 3 * chunk, &blocks));
> +
> +	/* Expect [0, 2M) mixed (dirty [0, 1M)) and [2M, 3M) fully clear */
> +	i = 0;
> +	list_for_each_entry(block, &blocks, link) {
> +		if (i == 0) {
> +			KUNIT_EXPECT_EQ(test, gpu_buddy_block_offset(block), 0ULL);
> +			KUNIT_EXPECT_EQ(test, gpu_buddy_block_size(&mm, block), 2 * chunk);
> +			KUNIT_EXPECT_FALSE(test, gpu_buddy_block_is_clear(block));
> +			n = 0;
> +			gpu_buddy_for_each_dirty_range(&mm, block, &range) {
> +				KUNIT_EXPECT_EQ(test, range.start, 0ULL);
> +				KUNIT_EXPECT_EQ(test, range.end, chunk);
> +				n++;
> +			}
> +			KUNIT_EXPECT_EQ(test, n, 1U);
> +		} else {
> +			KUNIT_EXPECT_EQ(test, gpu_buddy_block_offset(block), 2 * chunk);
> +			KUNIT_EXPECT_EQ(test, gpu_buddy_block_size(&mm, block), chunk);
> +			KUNIT_EXPECT_TRUE(test, gpu_buddy_block_is_clear(block));
> +		}
> +		i++;
> +	}
> +	KUNIT_EXPECT_EQ(test, i, 2U);
> +	/* Trimmed-off [3M, 4M) plus [4M, 32M) are all still clear (29 MiB) */
> +	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), mm_size - 3 * chunk);
> +	gpu_buddy_free_list(&mm, &blocks, GPU_BUDDY_CLEARED);
> +
> +	/*
> +	 * Non-clear allocation of a mixed block skips attaching dirty extents
> +	 * and yields the whole block.
> +	 */
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, chunk,
> +							chunk, chunk, &dirty_tmp,
> +							GPU_BUDDY_RANGE_ALLOCATION));
> +	gpu_buddy_free_list(&mm, &dirty_tmp, 0);
> +
> +	/* Verify rollback on partial failure preserves clear_avail */
> +	clear_before = gpu_buddy_clear_avail(&mm);
> +	KUNIT_EXPECT_EQ(test,
> +			gpu_buddy_alloc_blocks(&mm, 0, mm_size, mm_size + chunk,
> +					       chunk, &blocks,
> +					       GPU_BUDDY_CLEAR_ALLOCATION),
> +			-EINVAL);
> +	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), clear_before);
> +
> +	/* Partial failure after allocating a mixed block (reserve 16M, ask 20M) */
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 16 * chunk, mm_size,
> +							16 * chunk, 16 * chunk, &clear_tmp,
> +							GPU_BUDDY_RANGE_ALLOCATION));
> +	clear_before = gpu_buddy_clear_avail(&mm);
> +	KUNIT_EXPECT_EQ(test,
> +			gpu_buddy_alloc_blocks(&mm, 0, mm_size, 20 * chunk,
> +					       4 * chunk, &blocks,
> +					       GPU_BUDDY_CLEAR_ALLOCATION),
> +			-ENOSPC);
> +	KUNIT_EXPECT_EQ(test, gpu_buddy_clear_avail(&mm), clear_before);
> +	gpu_buddy_free_list(&mm, &clear_tmp, GPU_BUDDY_CLEARED);
> +
> +	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, 4 * chunk,
> +							4 * chunk, 4 * chunk, &blocks,
> +							GPU_BUDDY_RANGE_ALLOCATION));
> +	block = list_first_entry(&blocks, struct gpu_buddy_block, link);
> +	n = 0;
> +	gpu_buddy_for_each_dirty_range(&mm, block, &range) {
> +		KUNIT_EXPECT_EQ(test, range.start, 0ULL);
> +		KUNIT_EXPECT_EQ(test, range.end, 4 * chunk);
> +		n++;
> +	}
> +	KUNIT_EXPECT_EQ(test, n, 1U);
> +	gpu_buddy_free_list(&mm, &blocks, 0);
> +
> +	gpu_buddy_fini(&mm);
> +}
> +
>   static struct kunit_case gpu_buddy_tests[] = {
>   	KUNIT_CASE(gpu_test_buddy_alloc_limit),
>   	KUNIT_CASE(gpu_test_buddy_alloc_optimistic),
> @@ -1699,6 +1889,7 @@ static struct kunit_case gpu_buddy_tests[] = {
>   	KUNIT_CASE(gpu_test_buddy_alloc_range),
>   	KUNIT_CASE(gpu_test_buddy_alloc_range_bias),
>   	KUNIT_CASE(gpu_test_buddy_alloc_range_clear_guard),
> +	KUNIT_CASE(gpu_test_buddy_mixed_dirty_ranges),
>   	KUNIT_CASE_SLOW(gpu_test_buddy_fragmentation_performance),
>   	KUNIT_CASE_SLOW(gpu_test_buddy_dirty_tracker_performance),
>   	KUNIT_CASE(gpu_test_buddy_alloc_exceeds_max_order),
> diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
> index 8037f5a0feb1372..1e5367bacfc8415 100644
> --- a/include/linux/gpu_buddy.h
> +++ b/include/linux/gpu_buddy.h
> @@ -78,6 +78,23 @@ enum gpu_block_state {
>   	GPU_BLOCK_CLEAR = 2,
>   };
>   
> +/**
> + * struct gpu_dirty_range - a dirty address range inside an allocated block
> + *
> + * A dirty range of an allocated block that the driver must clear, populated
> + * by gpu_buddy_for_each_dirty_range().
> + *
> + * @start: absolute start address of the range
> + * @end: absolute end address of the range
> + */
> +struct gpu_dirty_range {
> +	u64 start;
> +	u64 end;
> +/* private: */
> +	const struct list_head *__head;
> +	const struct list_head *__pos;
> +};
> +
>   /**
>    * struct gpu_buddy_block - Block within a buddy allocator
>    *
> @@ -118,8 +135,6 @@ struct gpu_buddy_block {
>   #define GPU_BUDDY_HEADER_ORDER  GENMASK_ULL(5, 0)
>   	u64 header;
>   
> -	struct gpu_buddy_block *left;
> -	struct gpu_buddy_block *right;
>   	struct gpu_buddy_block *parent;
>   /* public: */
>   	void *private; /* owned by creator */
> @@ -137,6 +152,19 @@ struct gpu_buddy_block {
>   		struct list_head link;
>   	};
>   /* private: */
> +	/*
> +	 * While SPLIT, left/right hold the child blocks.
> +	 * While ALLOCATED, dirty_extents holds detached gpu_dirty_extent nodes
> +	 * describing the dirty sub-ranges of a partially clear (mixed) block
> +	 * (empty for fully clear or fully dirty blocks).
> +	 */
> +	union {
> +		struct {
> +			struct gpu_buddy_block *left;
> +			struct gpu_buddy_block *right;
> +		};
> +		struct list_head dirty_extents;
> +	};
>   	enum gpu_block_state subtree_block_state;
>   	unsigned int subtree_max_alignment;
>   	struct list_head tmp_link;
> @@ -157,13 +185,18 @@ struct gpu_buddy_block {
>    * struct gpu_dirty_extent - a contiguous dirty address range
>    *
>    * Tracks a single contiguous address range whose memory content is known
> - * to be dirty.  Extents are non-overlapping and stored in an augmented
> - * red-black tree sorted by @start.  The augmented value @subtree_max_size
> - * allows O(log N) search for an extent of at least a given size.
> + * to be dirty.  When tracking free memory, extents are non-overlapping and
> + * stored in an augmented red-black tree sorted by @start; @subtree_max_size
> + * allows O(log N) search for an extent of at least a given size.  When a
> + * partially clear (mixed) block is allocated, its dirty extents are detached
> + * onto &gpu_buddy_block.dirty_extents via @link.
>    */
>   struct gpu_dirty_extent {
>   /* private: */
> -	struct rb_node	rb;
> +	union {
> +		struct rb_node	rb;
> +		struct list_head link;
> +	};
>   	u64		start;
>   	u64		end;
>   	u64		subtree_max_size;
> @@ -330,6 +363,79 @@ gpu_buddy_block_size(struct gpu_buddy *mm,
>   	return mm->chunk_size << gpu_buddy_block_order(block);
>   }
>   
> +static inline void
> +gpu_buddy_dirty_range_first(struct gpu_buddy *mm,
> +			    struct gpu_buddy_block *block,
> +			    struct gpu_dirty_range *range)
> +{
> +	const struct gpu_dirty_extent *ext;
> +
> +	if (gpu_buddy_block_is_clear(block)) {
> +		range->start = 0;
> +		range->end = 0;
> +		range->__head = NULL;
> +		range->__pos = NULL;
> +		return;
> +	}
> +
> +	if (list_empty(&block->dirty_extents)) {
> +		range->start = gpu_buddy_block_offset(block);
> +		range->end = range->start + gpu_buddy_block_size(mm, block);
> +		range->__head = NULL;
> +		range->__pos = NULL;
> +		return;
> +	}
> +
> +	ext = list_first_entry(&block->dirty_extents,
> +			       struct gpu_dirty_extent, link);
> +	range->start = ext->start;
> +	range->end = ext->end;
> +	range->__head = &block->dirty_extents;
> +	range->__pos = &ext->link;
> +}
> +
> +static inline void
> +gpu_buddy_dirty_range_next(struct gpu_dirty_range *range)
> +{
> +	const struct gpu_dirty_extent *ext;
> +
> +	if (!range->__pos || range->__pos->next == range->__head) {
> +		range->start = 0;
> +		range->end = 0;
> +		range->__head = NULL;
> +		range->__pos = NULL;
> +		return;
> +	}
> +
> +	ext = list_entry(range->__pos->next, struct gpu_dirty_extent, link);
> +	range->start = ext->start;
> +	range->end = ext->end;
> +	range->__pos = &ext->link;
> +}
> +
> +/**
> + * gpu_buddy_for_each_dirty_range - iterate dirty ranges of an allocated block
> + * @mm: GPU buddy manager
> + * @block: allocated block
> + * @range: pointer to a &struct gpu_dirty_range cursor
> + *
> + * Iterates over the dirty address ranges [range->start, range->end) of @block
> + * in ascending address order:
> + *  - Fully clear block: 0 iterations.
> + *  - Partially clear (mixed) block: 1 iteration per dirty sub-range.
> + *  - Fully dirty block (or non-clear / OOM fallback): 1 iteration covering
> + *    the entire block.
> + *
> + * Safe to call without holding the buddy allocator lock while the caller
> + * owns @block.
> + */
> +#define gpu_buddy_for_each_dirty_range(mm, block, range)		\
> +	for (gpu_buddy_dirty_range_first((mm), (block), (range));	\
> +	     (range)->start < (range)->end;				\
> +	     gpu_buddy_dirty_range_next((range)))
> +
> +void gpu_buddy_block_free_dirty_ranges(struct gpu_buddy_block *block);
> +
>   int gpu_buddy_init(struct gpu_buddy *mm, u64 size, u64 chunk_size);
>   
>   void gpu_buddy_fini(struct gpu_buddy *mm);
>
> base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b

