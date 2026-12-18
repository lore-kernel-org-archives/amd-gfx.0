Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A58606A339
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=g5tNMPF8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 232C710F035;
	Fri, 18 Dec 2026 09:57:23 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011067.outbound.protection.outlook.com
 [40.93.194.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD31310F06E;
 Fri, 18 Dec 2026 09:57:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xDhQRzUkovOKzR5a7PpuThLGju+/hPZCkTBSvVOlh4tz2kjt6Sdj0BZ0f2Y+MdD9/DNQ11+lzmG3VuON0W4wJfqEeV8bztM5fl+2oTaM5Wmfbgaj2J1ky1rj4oplV46rm4foRkqX8ZSIbYWY6Id9D8z4mu+eHDZRKOGwu8Cl9NCV1aUin+Bw1eRzUuY3k8T1zZGvyqLCnrZuNIMUil+Uo4/2UIjq2qA2YwBBoShWso2Re5Z0lguWI19EA9FWFevHQzvJ5C7tcZX8v++fGMgcV2ylrrWuVe2wlxB+tTbqkWAJV5aCuPe84IgJ2yCSXwi1A3Pee8B9h1CzsDAVY2j5bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TINhssjfERZSvVHLNvz5zh5GFbLMQGtw1NVpy9+i79A=;
 b=dLqidJ8bWAtTcRr+EbmjBQLT6vq2NGWaCNkahhzb1alyll+S9pOq/I3Zl7LkpoOjdH2RBjnDIskOkexTrVIt2jU9bBMLzwnL9P6O45zscPjvJJU88wFpqMN/mCElxy1VzIBl0QK7C0tWoPATQVwxm/KTHw2eWcjDhda+RNO5aDzj/qO7YCQfOmz+8S8rwtoq6SGoZCalvjamQPaqs/YTgYBdcvHEDO0Cz8kRCd8QKiRZb/fzDiXQX7SUP0L4kTNh0WWu8no4b2+iyzTyQh+TotHWi8tyQHliQDf2mnUcLQHn5AI8bJiihWlb+96Aqt09f8rUrM+o7mW6pxm83zbuNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TINhssjfERZSvVHLNvz5zh5GFbLMQGtw1NVpy9+i79A=;
 b=g5tNMPF8AXLHNwTtLnHfD8+HCVWLidbIoQGDwXSF2Lzp7evdWgWD8xSH7Gj07ZvmOKkMWlKCCvMe46gEuPzeUXPfrRrtpNqTw7p2BOWTPV3TyP5Auc4/WBUriN4VIovkHKJhL6uHwK627dCg4tuo9ErUgeAOuz3r6wlHxYFPINE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA1PR12MB7412.namprd12.prod.outlook.com (2603:10b6:806:2b2::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 09:57:11 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 09:57:11 +0000
Message-ID: <7e2ee444-5450-4f31-808b-710f974e37bc@amd.com>
Date: Fri, 18 Dec 2026 10:57:07 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: release the isolation reference taken by
 begin_use
To: Sasha Levin <sashal@kernel.org>, Alex Deucher <alexander.deucher@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
References: <20261218011024.1678754-1-sashal@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261218011024.1678754-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0340.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::19) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA1PR12MB7412:EE_
X-MS-Office365-Filtering-Correlation-Id: 27348622-29b1-4cd3-f77b-08df5ced491c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: fKdsTz0iUnFXzBxFG+rXtu6Ng6XGCJxdKaxY3yJRS13PHEnc24rSYnGj4pNj6jypT0Lq0vKjN3SPai35fqLY3T7YUzb0U7AHbPeQXRBNHu9td1Rhk4y2BhzjkxK8PY9VRzGkwEjpaN7doZFrgV8IF+Rsl8I65+tv2n1NdT8GS626kqJcNxyVmKnI/L3zsoaaCyz49A7Ve/EepCUkTRE9xvCiXJ75DCydc/PCtkwiiB40TgJzsZx0YsP8L1GHle7KjRWwjMcScC6Ou54SqEk+6HbXLBSlw3XLaiB4JqywxqD99XxnyrDcK2wJ4s/QExK6GOghaG9XK+ojDmsWKuhpzkbckoKUQH0587ImP89q8EOBrrhLUBoN2ZVE5OqvLhOBYyNfgRSInbWFL6kQZ6zk7wN42YFIVBhfXm6/x0IQkcRU3B3kqcLioDcYkDXSWSq+ZfSLLy8RQ1e5DjGxtdABUuZMFgky9RFD1ck+x2qWogS3wn3iOJESuVPxgDBHSXVT77S2iJdVLAaGn8ZnqhUG7QLFJkMZZEY8N2BPgSBlK6DFbtRF0B3T1n3nI22qxEiR65fOVN7o6Us9+gEkZp4a+WU7J3nO6g3PKRIwDlRPYmkT1D8K7PLyDojnxFzvxyOizrFi20naeMoqU0UwDvxtlH7DeUHWfHpIvWRPAiTYL0M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?amhtVGFBNGNWR1k5NWFtSGU3YmtXWWdwL2JGdkdmY3JQQ1JMUW5vSm1kS2Fh?=
 =?utf-8?B?U2x2Tng3elFVVXI5OVFHMnNEeXNyS3ZQemFQbll3QWpOZWorYTV6M20rblZQ?=
 =?utf-8?B?anJGVk5OeU5qNUFsZVlnaDJ2U0FSZXhIdG96TXRpc2lEQkMvaWtRUjlrYysz?=
 =?utf-8?B?US9sQU5hdUJHYlVab3hPbkxSY3R6N2cybElGbTJHbnp0bTEvdkJzSllxaXlU?=
 =?utf-8?B?TW1wVllycFVPMFZQTXliQ0pEVVhJbTBZL0t1SWdCZlVsM0Z1eHMvNFhtKzMv?=
 =?utf-8?B?ZnNoTTdYVHZGdGpGTjlYdm9hVk55eGRwYlp0bGcyUHh2YkFoNk04Vy81NUNC?=
 =?utf-8?B?MEtCVjBETk5SaU1mMVgxbjRsTGVDVVVueEJEK3ducmJOWHFLS1IwNFlMb1BO?=
 =?utf-8?B?cE9tNmk4RERZZ0JrT0lra3RmUlBBVmZTdjhrT09xdVV0NjhyTWExVHQ3Q1lS?=
 =?utf-8?B?N3BzdWZRT3J4SWh6ZEI2ZWpTNHhyajJ5WTdvYXpBYXpHUnQ0QlpyRnB6amhX?=
 =?utf-8?B?KzZpZS9MMWJpWDdCN0lib2g4NHRQdjJ1NmQ3ejFQaVhGZzljUXpoQTkzMEE5?=
 =?utf-8?B?a1dYSUhkSEZ6Wk5PazRnUGhyaHlueG9Yb282c1dvM2R2UDJ1Q0JnY0l1NTVz?=
 =?utf-8?B?bTVXa1Q5dG5sN0VyQVlaVDZid0xZa2swZ2xYdVRKeWFkZzlONkhWTW05NnlN?=
 =?utf-8?B?N2ExQTh0WWxvNFNaWExkZ1R5MnpxTmxIR3B0bUFFSm1BenVEdTlxY2ltOHg4?=
 =?utf-8?B?dDNiQTUxOUpVai84L25HTHZYVUY0ekV6SmpWQ2ZmZi9HcXgrSWdkTUdqRDBO?=
 =?utf-8?B?YmRudm5pU29tZlFHaGg2Wmt0NjdPNy9TSHhpRVVnNTNMTktZV0lvMncwNXFu?=
 =?utf-8?B?dldzVy82Vjkydms3RFQ1L2JUU1hpTkFycG44UU9Mbm82T3p2UVlKeEhrRm5m?=
 =?utf-8?B?ak9tb1lWbFh2KzlrenBsUGNlRFpobGJaZldIU0ZUWVdxd0hxdnUxZVRKaGkr?=
 =?utf-8?B?SEF4K3Z0ekw5ZXBtOEVubVBJV2hZS04xaDRiK2M5dVpIRmc3UGE1cWtMeWhR?=
 =?utf-8?B?cmFaemNPZTdSRG5Pd25Bck5Za0ZrcGR1NU9CMjhWZEtEZDN2Wk5WRzBFK01R?=
 =?utf-8?B?R2ZTSUdEZ2Q1VzJIWVE3dDB1MFdESE15RUdDMld4SEliVTFDUmdFcExDcXFo?=
 =?utf-8?B?VGxiWHdPdG02dUtIWTdQZ0JnTDdmakNYSWRSNUlnZjBzaGtNMmJJWFBBWS93?=
 =?utf-8?B?QzFLbVl3M2twV1Jxdk5naUdoTWFGaEM3dStFTy9QZUFwTU5ldGVWQ3R6bkJo?=
 =?utf-8?B?c3U0aDRnT2hINTg3MWczaVR1VWJseVh5bEFYS0hGdzZ5UXB5ZXFjZi82TXNt?=
 =?utf-8?B?TUJjSS9jbTYxNm5RbmxMc1B4NDRVcHVtd1F0Yy9XWk02c1hocnVUQ1gySkF4?=
 =?utf-8?B?WVM3bGdzVXFzaXU4b2ZSeG5EUUpsUXQ3VDJrekdmMXJhTjlWTlB3M1NHdWE3?=
 =?utf-8?B?WkNaWXpPc045NzJ6NW9JQkdpSGQzNVAxUzFwVFp1QVlNQmM4QS9TTXA3Q1Fs?=
 =?utf-8?B?MExZWHpRT1Z2c3VEMC80ejNIbVlUUUFjS2RLV0k5NDkzV01mQU00WXRoUVcv?=
 =?utf-8?B?QTQycFJJYnJTeGlUNG5vWnk2R3NsdTRvT00wRWdUTlpiOGlobGtrb2NPZENz?=
 =?utf-8?B?cHMrSE5HL1daV0F5V2M5QTlWWFZuejRuaHhDdkI2NVlMK1N6cHM4d1BqcVls?=
 =?utf-8?B?R1pUUm14RFAwNnRGSUNTT2JGeEpzL1R6V1dYL09ham50UHRCTTdBd1ZEYnBz?=
 =?utf-8?B?NlZBNVo2aXJPVW9RdTh5VHcvSDlucFRRT3RQd0Y4K3AzTVRNT0l0QW5oVThZ?=
 =?utf-8?B?YkJTVTRrVG9KWEtGbkdNdnZmYWpHTVJHUC95aGRHa0dORll5ODkxMTFyanpy?=
 =?utf-8?B?dVd5aDNoOVlZNy9YdXZ1c0U2R0ROQUFlVXJ2Y1RXaUlsdVEyVVVtSXZqU2s2?=
 =?utf-8?B?OHl5STFsQUVldCt2MmZqdDh0WFZvRXZNWTd1bXlYY1RWOFdOYmhyOTYrQndU?=
 =?utf-8?B?T0gvZ2h5UnlFMU9uTitkYkRlbEtGR0ZHZ2xYd3czNkpPOFV3ekRZcGJqTHVL?=
 =?utf-8?B?eUNvVndjT29FNjN3RlZVbFhoVURPTmh3K1ErVnllYWowNzFKNU92L05TcHlj?=
 =?utf-8?B?Mm50b3FWQWtYdXBBZWZJWENPc2FEUlFWTjBBRjZvV0FQWDhaOCtFbWFNb2ZM?=
 =?utf-8?B?THlqQTFhakJ2U09pZlU5c1ZlemMvK3FHcXhKU3M2b09ZUFhBYVlxVS9GZmxG?=
 =?utf-8?Q?m2LcG71huX/wKIhiPZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27348622-29b1-4cd3-f77b-08df5ced491c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:57:11.5050 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: esZgiZ6VlayMKTLRTj8IEneoT1Z7EI5zXIy65bUhM33lMrUu4jLTzVJ0jWI3SsRL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7412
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 02:10, Sasha Levin wrote:
> Writing to the enforce_isolation sysfs file while a gfx or compute
> submission is between amdgpu_ring_alloc() and amdgpu_ring_commit()

At least the last time I looked the enforce_isolation sysfs file made sure that this couldn't happen by stopping the gfx and compute schedulers for changing anything.

So all of that here shouldn't be necessary.

Regards,
Christian.

> can
> leave the KFD and user queue schedulers of that partition halted. On a
> GPU with the cleaner shader enabled, with the setting at 1 for the
> partition and KFD initialised, the ring begin_use hook takes a reference
> in userq_sch_req_count and halts the schedulers if they are running, and
> the end_use hook drops the reference; dropping the last one queues the
> work that restarts them. Each hook decides on its own, from the value of
> adev->enforce_isolation[] it reads at that moment, and the sysfs store
> can change that value in between.
> 
> If the setting changes from 1 (enabled) to another value during the
> submission, end_use does not drop the reference that begin_use took.
> userq_sch_req_count stays above zero, so the restart work is not queued
> again and the isolation code does not restart the KFD compute queues and
> the gfx and compute user queues of that partition. If it changes to 1
> during the submission, end_use releases a reference that begin_use never
> took. If no other submission holds one, the count is already zero and
> this hits the WARN_ON_ONCE() in amdgpu_gfx_kfd_sch_ctrl(). Otherwise the
> count reaches zero too early, the restart work can be queued while that
> other submission still holds its reference, and a later end_use can find
> the count at zero and hit the WARN_ON_ONCE().
> 
> Record in the ring which partition begin_use took a reference on, if
> any, and have end_use release exactly that reference, whatever the
> current setting and the current partition index of the ring are. The
> field is written only from amdgpu_ring_alloc() and from
> amdgpu_ring_commit() or amdgpu_ring_undo(), and relies on the same
> serialization of the ring's writer as ring->wptr_old.
> 
> Found while reviewing a fix for a report from slockdep.
> 
> Fixes: afefd6f24502 ("drm/amdgpu: Implement Enforce Isolation Handler for KGD/KFD serialization")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c  | 26 +++++-------------------
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h |  2 ++
>  2 files changed, 7 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
> index 0ae6e990c3102..bcf6a3262a05b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
> @@ -2848,6 +2848,7 @@ void amdgpu_gfx_enforce_isolation_ring_begin_use(struct amdgpu_ring *ring)
>  	}
>  	mutex_unlock(&adev->enforce_isolation_mutex);
>  
> +	ring->enforce_isolation_ref = sched_work ? idx + 1 : 0;
>  	if (sched_work)
>  		amdgpu_gfx_kfd_sch_ctrl(adev, idx, false);
>  }
> @@ -2863,30 +2864,13 @@ void amdgpu_gfx_enforce_isolation_ring_begin_use(struct amdgpu_ring *ring)
>   */
>  void amdgpu_gfx_enforce_isolation_ring_end_use(struct amdgpu_ring *ring)
>  {
> -	struct amdgpu_device *adev = ring->adev;
> -	u32 idx;
> -	bool sched_work = false;
> -
> -	if (!adev->gfx.enable_cleaner_shader)
> -		return;
> -
> -	if (ring->xcp_id == AMDGPU_XCP_NO_PARTITION)
> -		idx = 0;
> -	else
> -		idx = ring->xcp_id;
> +	u8 ref = ring->enforce_isolation_ref;
>  
> -	if (idx >= MAX_XCP)
> +	if (!ref)
>  		return;
>  
> -	mutex_lock(&adev->enforce_isolation_mutex);
> -	if (adev->enforce_isolation[idx] == AMDGPU_ENFORCE_ISOLATION_ENABLE) {
> -		if (adev->kfd.init_complete)
> -			sched_work = true;
> -	}
> -	mutex_unlock(&adev->enforce_isolation_mutex);
> -
> -	if (sched_work)
> -		amdgpu_gfx_kfd_sch_ctrl(adev, idx, true);
> +	ring->enforce_isolation_ref = 0;
> +	amdgpu_gfx_kfd_sch_ctrl(ring->adev, ref - 1, true);
>  }
>  
>  void amdgpu_gfx_profile_idle_work_handler(struct work_struct *work)
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> index 6224a9f94826a..52a4c8f85b8fa 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> @@ -417,6 +417,8 @@ struct amdgpu_ring {
>  	bool			has_compute_vm_bug;
>  	bool			no_scheduler;
>  	bool			no_user_submission;
> +	/* xcp index + 1 of the reference begin_use took, 0 for none */
> +	u8			enforce_isolation_ref;
>  	int			hw_prio;
>  	unsigned 		num_hw_submission;
>  	atomic_t		*sched_score;

