Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5596F606A323
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 10:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rvPJpfuM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBBC711223E;
	Thu, 10 Dec 2026 10:27:55 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010025.outbound.protection.outlook.com [52.101.61.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EAA611223E
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 10:27:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=odoFr0ev6Ss43RhFWO6qf6Oc2THtM/xX3QXgeCIofGM67S3hxOEQq8Rhcqtv3o4seLvwkSfHG5Cyd4YxJslOLE1Reu516NjGSDIfdekY9P6LLcGoWDtubUUVucGzlfnmPKTzKQejAdhBAKxYI8DQt+uX2mtF/hOPpQfeFtYwmZnd16KT0JCPQd1mHvA43vqRxiMFJLnNvbLS9DfE8a6inqaK+GRW5cepIzPmQAjfH8EETkTY8rfmZS/NrJO6rcpEw+xu7036ZdNwsi88oYMNEXoxqHFvMZv/9hST2KKTmt5UBEUpdjGgUpCKTBFiq8WpX6d5zMpbNYTdD5/806igjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u4Pj1vEP6SUV8j0HZjEQ7bToeSGxBj/xsrdtzMS1dNU=;
 b=EmFWz63b9jKXu4DseHdTMK9uf7576tubURElcWQ2QdPl+KmV1a63b8OXwr4r5wT4ET+DRmOkm2ROW+PKhw6YSFsPvHpuuhl6xhhOl47KRHaZJadYjkuEjepKDyhOSvP063d1/wp/e0hV/7GRqjbdO34nOVlutqjjszUMfQBJrM5rNwdTOvC84E0iGmwQOw4c+QYxc0sNsN/oKBXxfOo7Z829rwpwIwPWrsT/Th2aHClJpnIWQky4agGshQQjuhyxGj+hArBUTQe8+2AyIULMAF/UwyPiiCLvESC58uNwAP3vr61xPuhdn9UwY31YZa+bUTAacmt1XgfXHxHQiUM27A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u4Pj1vEP6SUV8j0HZjEQ7bToeSGxBj/xsrdtzMS1dNU=;
 b=rvPJpfuMlZ/EXvTwCnbXy/7xA8Qr3yjMH19isV0ZMi8gj8wcQMFRan+cwLf0esefss/QMm65CdWPrXlVeOZWYqqVD2AKlMAc2AavDOxahRwxv7YU13LR7COJN5Nt3KWOXCG3azgEIG2d2BboE9T/OE7V4cIczRHq9sj04/8KtM0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by MW4PR12MB6950.namprd12.prod.outlook.com (2603:10b6:303:207::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 10:27:45 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:27:45 +0000
Message-ID: <5234dbeb-00b3-4001-8ee9-b0e19f744143@amd.com>
Date: Thu, 10 Dec 2026 11:27:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
To: Ruijing Dong <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, leo.liu@amd.com, Boyuan.Zhang@amd.com,
 David.Wu3@amd.com, benjamin.cheng@amd.com, yinjie.yao@amd.com
References: <20261209210007.564033-1-ruijing.dong@amd.com>
 <20261209210007.564033-6-ruijing.dong@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261209210007.564033-6-ruijing.dong@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MN2PR15CA0078.namprd15.prod.outlook.com
 (2603:10b6:208:1b4::21) To SJ0PR12MB5673.namprd12.prod.outlook.com
 (2603:10b6:a03:42b::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|MW4PR12MB6950:EE_
X-MS-Office365-Filtering-Correlation-Id: 109c2e5a-d872-4b12-6136-08df56a83ae0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|4143699003|11063799006|5023799004|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: kMepckTpBHgNG2lRm7ZufQp7WG9JTStzfPTxTRVlNueN689moUcRUrUtY7rCWbG3nt+oBIAG9rGAgEXieM0vqwP51jBCbiaDGGsQrC6Mm2zKxaOBEruZvnrVpf7+yug1BtPVaje8kOVeZ4RHQLmhTB3JJrNRHCzeVtAQ00NJoFJix7cnHC3jf46hR7Kyb5YhfVGvMT9PE0VEyKM3kCJuD2bS9spgt/JGY5WEW0HAkty2lW3ho/ioPs83uLD2BpxDItaY75hf6uCeyhvoo9QamTai8KBcl7PyvXkKBZx78Zf5T2vBKk36f3B/TT0j2JfG2sLgkUQlVSV3jjxV5wkRGslasq0lLY3tfHbmVNCQUrJPHyf1s+5AjjETn1XtRrzQEentxhl2ijo9/LWLbaUE5eFcC8B3zlmHa2ai9Qpw3fu5Gemd9z6/6Pp2HUyXYRyEdfm41AgyX9TNWrwan1/urvgjG6Jx5Z94dE+qhD+5OsjggValb58777BqRvwkMslhQ3+GgziF1+NTYNqDNd9Y9W2V0Euo4/n/Z3RXo2Q11sbIUdiQCMFEL6DI3ExDb8+UjpLMnnFUDtd3tS81qicir2Q/qk6jMDGaTFg4WNQeOoFUM12aEJ3/tPw92B4OW9kgJU0BGtNRmwspVCmBk9N/eLSF7hWmi9JkMOVAjj7CMXU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(4143699003)(11063799006)(5023799004)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bHRCZVhEUHdqRUM5K2tiYmliZXhYVXE1K0ZidmwzNGwrSzliUUU5cWo1TVJM?=
 =?utf-8?B?K0VmelUrNWJDR3VIZHY4YmlrMGc1Y0F3OFY0a1k3SE1MMHJmd3NES0lKSVh4?=
 =?utf-8?B?cEE1WU1vNm05eGtYeW5ZZktoOTNEbkRWcVd6SWlZSmZTSENqVHBkdk05OWdi?=
 =?utf-8?B?RW5qU01uZngrdXNsY0NwNnRwODI2WFhaVnNZeTd5ZUswVE1DRmhaTG5BS0dt?=
 =?utf-8?B?dEp0ZnhDUGdCUnVqdGdVYzJpZGJZR2pQUnlwVkNtcTlWS1FDLzdGd0p4K2RW?=
 =?utf-8?B?NEswNWZsZVpJZ0FzTUF5UEVRMUpzQXlIZGJTcERXWHYzbUJBSVoxLzB0eFBl?=
 =?utf-8?B?c1RwL1FhSzlXa0k1UFlTYy9GaFpDcUJzTlc3RXJ4MVVFTTdmZmZuQVpaNjNV?=
 =?utf-8?B?VUp0TXE2RUtzYzhOR05tdlJXM0FRbHgxRk5VcXpZck1aaktvOWtSU0NQM21x?=
 =?utf-8?B?NlJINXdESUo0RSs5a3V0T0x6bmc1Z3VrZk5jQytpMDFQUEx4cU5tdkh4UlJ0?=
 =?utf-8?B?bllrelVodWpXTmcrT1YzRVNUZEQrdHRhOGFWTG0wT1NubENCUG5jTFR0ck43?=
 =?utf-8?B?KzhGVUlJeVFIRDB1VW0zK2Eza21pTXpsOVhhdW1vc1ZGQzVpUU5rMmFpUUtk?=
 =?utf-8?B?bGthOTNZbnU4NUIzdWFFYVUwWDRURE91cVhjeGFQNG12NUJUaHo4eHk3Z3Nq?=
 =?utf-8?B?QTNtSE1uVC9tNS9ES1dlM08vVGVwZWNMMHpHa3RGVUh6UlpKWHloZEZIU0Zx?=
 =?utf-8?B?VDNKZDBhdHVVMHRsTElOSkE0NUtGa2hmazNUZm05RTZlYTAvYXc0UU51Tk9q?=
 =?utf-8?B?ckVxN0h2OFNwS3VIdHhvdnNTeWVzbmRiQUgvcWdBK3E3MUg3amJPQnY4UGY5?=
 =?utf-8?B?SFFTdy9WbWVGZWNTTkQ4Tlh4dGN5c2t6QldTRE94dk9EUmZISDFVUTJKNTl3?=
 =?utf-8?B?OGl0d2lnM0RlZEd0YTg0a0liM0QxRVZweUlFRkg1b0g3a3V2dXlUL1RtM09x?=
 =?utf-8?B?U3RKM1dnVUxBZEhSemdaQVEvNk5pdUFkWklEcmh6aXNBY1lnQUdzMzZYRW5Q?=
 =?utf-8?B?N2s5VExaRHBlNTFXRlc0SHQzVWhkRjNCYmhpWktQbjRuQXErWUF6M0VxNVR4?=
 =?utf-8?B?ZlI1WVNjcDlocHdWNlZjWW9uSDhaZjVzQVVNcjZQbDlQNWt6dUs0dGM3bkFU?=
 =?utf-8?B?NFFzWjFva284OWNSeXpsdjVvRUNiaFFvdkRnM0llb04xcjdvTkgrR3VHSHZz?=
 =?utf-8?B?YStzSWFPRmh0VnIzL2srUmFTL3p0cWYrZzhJdG9RTWJNMzZvT2pEeUxyalhU?=
 =?utf-8?B?Y01WUHV2M0tBUjFQNTNCYWw1RXVmSzZKMEhxcUZSb0hFQkpwN1N6K3ZtNWpp?=
 =?utf-8?B?bTdaZjhWbEdMdVdBWERSdzljL1Y3VXB0NW5QTEttRjVKMFdwNG1MWEdURGIz?=
 =?utf-8?B?SjVibjRMRmRLSG1zdit1ZnZtN0Irc1M4Wk5MVmVSZ0NYUWxVUHNqU3ZZUWlG?=
 =?utf-8?B?SElIZFR1LzZHb09TQ2lnRmI3WE10dkZtTStkTzJnN1N6cUFpZVNScEJjZlBi?=
 =?utf-8?B?OVprWURYZG5RMVdYMTlCRW93MmdpRXhWTDk2TjUycUEwNlppdTJvWUViMXd0?=
 =?utf-8?B?QkNlcTYxdmxGQjVRcGJYVkdiaFZOMHZVV3M4RkxtV0VZdURWbDBwOG9hM1JD?=
 =?utf-8?B?Y3VDdXg4eVNtQ2NMaFljSlhMZURjV21VSUNDRGh1QUU5bGtlblkzbVQ3L3Uv?=
 =?utf-8?B?eFo0aEJYR0xDMEtWeU41Tlg4dmkzTlpkREoxelBmQ3J5aXJ2ZnN6MXdMYnZz?=
 =?utf-8?B?Mi84SVdnQWJROUtJcG9adjZScWYzclphOVJrdDY0MUpzYkdOdXdHa0grWDRO?=
 =?utf-8?B?Q3BGRFpWdlEvVU1nK3RRTXhkSDJhWEhPTld0a2NCWWNhSmdhUzlwdHlpS2JV?=
 =?utf-8?B?UUhBa0ZDZTVpcHM5ZXpzMVdxSk80dTVhNFprRXdlTUo2VHBEYXZJMmdoYjZz?=
 =?utf-8?B?Mmh6cUI4Wk44N3ZrS001dWs2S2x4ekYza3lLUVhpeHdyd1Q4aW92bzNSRmwy?=
 =?utf-8?B?OTBhNFA5aUR6cnR1dkV3Q2UwK3g0QUlaM0tKcXNmeGJVU09POGU2STBCUWFL?=
 =?utf-8?B?anVlM0ZxUFN2TElhLzRRN1FzelJ2TFFiUjJiOXk5YzlBbkRYMEltQzB1a3Zn?=
 =?utf-8?B?UWg4blJSQjlKaCttdmJpdUVDaVlnR1d2S2JvV3hiaGlYRmZWQmRNUnd6bjhr?=
 =?utf-8?B?dC9zd0s4OUJIYVV5WGFUMkRId0RLVWtSNmowdGVMb1RESnU4N240dkVmdWQ0?=
 =?utf-8?Q?UKzo0Am2YX8ehFpGhf?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 109c2e5a-d872-4b12-6136-08df56a83ae0
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB5673.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:27:45.3967 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hjwf25Fbm+uapZU5rn9Z0BK/wqbENh3GmLo/PDYk/Hzc2RUOOYvAT6DLVxc31Vms
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6950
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

On 12/9/26 22:00, Ruijing Dong wrote:
> Add optional ib_begin()/ib_end() ring callbacks, invoked from
> amdgpu_ring_ib_begin()/amdgpu_ring_ib_end(), so a ring can emit
> engine-specific packets around a submission's IB sequence. ib_begin()
> also takes the job's vmid for per-job state.
> 
> No ring implements these yet; NVE wires them up in a later change.
> 
> Acked-by: Christian König <christian.koenig@amd.com>
> Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>

When you have some time please double check if that can't be cleaned up a bit and for example the amdgpu_sw_ring_ib_begin() and/or insert_start()/insert_end() callbacks consolidated into this new callback.

Regards,
Christian.

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c   | 2 +-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 8 +++++++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h | 5 ++++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c   | 2 +-
>  4 files changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
> index ae028eeacaed..5df89cbe7e21 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
> @@ -204,7 +204,7 @@ int amdgpu_ib_schedule(struct amdgpu_ring *ring, struct amdgpu_job *job,
>  
>  	/* IB sequence */
>  	af->ib_wptr = ring->wptr;
> -	amdgpu_ring_ib_begin(ring);
> +	amdgpu_ring_ib_begin(ring, vmid);
>  
>  	if (ring->funcs->insert_start)
>  		ring->funcs->insert_start(ring);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> index 411c74802d20..ba09c8760bf8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -861,14 +861,20 @@ int amdgpu_ring_init_mqd(struct amdgpu_ring *ring)
>  	return mqd_mgr->init_mqd(adev, ring->mqd_ptr, &prop);
>  }
>  
> -void amdgpu_ring_ib_begin(struct amdgpu_ring *ring)
> +void amdgpu_ring_ib_begin(struct amdgpu_ring *ring, unsigned int vmid)
>  {
> +	if (ring->funcs->ib_begin)
> +		ring->funcs->ib_begin(ring, vmid);
> +
>  	if (ring->is_sw_ring)
>  		amdgpu_sw_ring_ib_begin(ring);
>  }
>  
>  void amdgpu_ring_ib_end(struct amdgpu_ring *ring)
>  {
> +	if (ring->funcs->ib_end)
> +		ring->funcs->ib_end(ring);
> +
>  	if (ring->is_sw_ring)
>  		amdgpu_sw_ring_ib_end(ring);
>  }
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> index 78fddae54f1d..60779b9cc12d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> @@ -269,6 +269,9 @@ struct amdgpu_ring_funcs {
>  	int (*test_ib)(struct amdgpu_ring *ring, long timeout);
>  	/* insert NOP packets */
>  	void (*insert_nop)(struct amdgpu_ring *ring, uint32_t count);
> +	void (*ib_begin)(struct amdgpu_ring *ring,
> +			 unsigned int vmid);
> +	void (*ib_end)(struct amdgpu_ring *ring);
>  	void (*insert_start)(struct amdgpu_ring *ring);
>  	void (*insert_end)(struct amdgpu_ring *ring);
>  	/* pad the indirect buffer to the necessary number of dw */
> @@ -463,7 +466,7 @@ struct amdgpu_ring {
>  
>  unsigned int amdgpu_ring_max_ibs(enum amdgpu_ring_type type);
>  int amdgpu_ring_alloc(struct amdgpu_ring *ring, unsigned ndw);
> -void amdgpu_ring_ib_begin(struct amdgpu_ring *ring);
> +void amdgpu_ring_ib_begin(struct amdgpu_ring *ring, unsigned int vmid);
>  void amdgpu_ring_ib_end(struct amdgpu_ring *ring);
>  void amdgpu_ring_ib_on_emit_cntl(struct amdgpu_ring *ring);
>  void amdgpu_ring_ib_on_emit_ce(struct amdgpu_ring *ring);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 592a018598ba..04b39cdf8d9c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -868,7 +868,7 @@ void amdgpu_vm_flush(struct amdgpu_ring *ring, struct amdgpu_job *job,
>  	if (!emit_fence)
>  		return;
>  
> -	amdgpu_ring_ib_begin(ring);
> +	amdgpu_ring_ib_begin(ring, job->vmid);
>  
>  	/* There is no matching insert_end for this on purpose for the vm flush.
>  	 * The IB portion of the submission has both.  Having multiple

