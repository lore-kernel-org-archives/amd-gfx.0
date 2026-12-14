Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BAA606A682
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 18:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4lHNo8wr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB3D210E898;
	Mon, 14 Dec 2026 18:48:42 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013066.outbound.protection.outlook.com
 [40.93.196.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F88C10E898;
 Mon, 14 Dec 2026 18:48:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vMGjRs5odQlSm+XbtOZOJW/28DHrRxbbPvUf8y+1CuzU7wqehnGRKvKBL7DwnVeCYnor/6IhYEdoFOpP/6HN6kyU1H7XY29U1fwvjHYuzAss3r9JakDtLx3F5J5n6R1PSyIDE0kg9u/ZbwNsKmv2PSQE+8NMjY4QOoj5aT3RKmkCW4m4rZUC0XBpHE76kBxt9lwcflFfQOVcG2ifX1wRfiRUTxF5uZJh+wJOA55DDeXinUam9LbEgI0wpvxpwHVCgbgiY3bSokplBtnDg8N4H1VtxOnEOw4j19rw+RJrzjvQ8NnB8jZfzZsmWhUNIuWmXUBfifQW6egNx1rF3uGSMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jIbLszR0nNuFkLFiPxTm0kMQ/gx6hqHobr6zzsD14X8=;
 b=eCjC2m61VTY8NPor1DrqUHk4ZrqDZNMr0QhW0DoI9zaa+1Sz1nIb/eyEDzCFdZBeEPeTKHD2qBRWywEuVazaEPxnur6Z/j5q3aHhIpfJvBeMq1U0w3hL2qLPELgrR0B/AD6eDpi0LRedZIQWAg6uZa+zJ91Y5Qm+GeqXfJojlm3Dx5VrUL7E91n1J9XmjdMWfP+ftZ9pnOtbZdOO+/fW+QJhbIgPYeG0aMe0UKMQg0kOXddvVrNv2+oUDASEs9M/642lmN6HvF+fCyMOCA0JxBCKJjMgb+6tBGLa7NjqDC8Q2DoX7oHQB+0Z7WtNr9E2brkV10LMlN2yfaWkjlLDlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jIbLszR0nNuFkLFiPxTm0kMQ/gx6hqHobr6zzsD14X8=;
 b=4lHNo8wrQHKjABe9C7juryFN3SjK4np/1MYVU26+KMsAHQLchXBAYpToTBuNGS77NVjHQDrUnhXm6q1dA9u89p8h09GK4rxz76oVV3r5bbRohfN0S4k1LzjQ3sKdr3Wl9wceBOl7Is1vrIHWWdM7URGXpqZpMUdY68fJ0NdKHMM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ2PR12MB9137.namprd12.prod.outlook.com (2603:10b6:a03:562::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 18:48:30 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Mon, 14 Dec 2026
 18:48:30 +0000
Message-ID: <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
Date: Mon, 14 Dec 2026 19:48:24 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: Matt Turner <mattst88@gmail.com>, Alex Deucher
 <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>,
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0189.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a4::12) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ2PR12MB9137:EE_
X-MS-Office365-Filtering-Correlation-Id: e59605af-f14a-4d84-c983-08df5a12d8ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|6133799003|4143699003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: AX4frnbKTcE+lcvxInMnYaxiTLGhWYwB7n0rgApvf1keyEGAJt88K0sxRVVVVNQf9yMW3c8gfZbhQarCvCDJMjMOhMdCBQXYVC5AUv+YeiSSZJw/WAJtd81xKCb7uvmdSVdv4IPhKhcosMdGRx8aejRqel4U5RHqvvXqe1sRUbJ7pMBSclcI7O40UGHg2MPBAyRkUAPuk2hdlfvwq4cmbhPgZL0qhI1CBDbr+Zoz8pEPfqH1E1LYjDT+2lU+PFaMPW1I2/FEbMEyAg/H3o5mVAwBvYH+G/1lVEcWzuwHrHfXsEj/lr5JGfZQ34mLAHYt34sYoNa+8jS4tyMWiyfS9VIOoVzdxCJWaLlDdUNWKD2vRUQh3UKFYq7vl+REeiRz6fDFRnHn0oOn/D3AfHUycDz0jgL3uVYnT1t89/nwE1m5zYB3BDXryOIwu33b3IEIjTbKJnqCzPWb4maTw8dpaGmSoThybY22VIFLTJF2fMC4jzrVCMM1c6/WhdVpqIGbdXsjyq4EoC1EVjswGEEnfPctJcWKQNY0E07X6788D0MQqdMGOrcVIwj+HyBZlRXlX49wIqpP8W1xPEeWJVWvVNpSNLp0L7vmIHAJCRf29mtctxbbiLgOU1soiPMQerBfOjL7pFzFsitsOeIsvncqsP/pD3n3bID0ZEwtg3jVKP0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(6133799003)(4143699003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a0VvRzNzWS9xdDc3ZURvNXQ4ekRoRVVJanRGQ25LYW9EaG1QTUF1UXk2OU1X?=
 =?utf-8?B?OEk3Tmd3cnBQYllCa2lZVkJzU2V3TWpGTVcwcHdxZkh1eWZMdXRMYjY5Z0Fu?=
 =?utf-8?B?M0Q5cEVvT0FXZEpGTkFZLzBQNFpJejdzb2hhT0lZRWNqcHVQdmlTVFdROTVn?=
 =?utf-8?B?UTZlOGpncVVnejAzOWRPYjFsMU8zUFMzN0J1NFh2WnRWcGEvQjQzS0pqakIx?=
 =?utf-8?B?c3BiMkFuVlVGY1hGMXk1NW9ZNU1HTmdZbGU5S1kvclQyZ0RZQWdac21sU0Jq?=
 =?utf-8?B?QW9kNGhiZ2hYQndYQlJzMFREYkxFdkNVRzFHTUF3SCs4RU9HdG1WWVFqaE5E?=
 =?utf-8?B?SFIzT24ydEJlK25ZekhYU1NQZlRYcGlLcmcvQUdqeVM5Y1VLNUZSUXgvY0or?=
 =?utf-8?B?ZnZGdmp3cTVxaWVaeWw3dzV2WVV5Q1BxMStRL1VKZy9kSXVCZHdqd1gyT0ZS?=
 =?utf-8?B?dVlxWEU4Z2lDZFRkcCs3UGZuYUNickpGWWFPcFRJUTFJaG05MFAzY0pCNUZr?=
 =?utf-8?B?QWxIY295eVRBdngwUjdvbmtyV0NqR1kvZXF1SXJuUlhSTHMrZ3pXdDJLdTNQ?=
 =?utf-8?B?RXdFdlJ4anp2WllKbEF6ZDA0VUhGVndMZUdJUkFmVm14N2h4SGdHN3k1RHox?=
 =?utf-8?B?QmE3T1IyNGZJcDVpd1BLU0RGWTlvVks2VkZYaVkwQlFDOWc0SzFOdjAxOXYw?=
 =?utf-8?B?Sm5lRjNoN25uRnlBeTZsa0xueU1kajlrSFFLRmlqUjRwSDZzbDVUZDdPNGZT?=
 =?utf-8?B?ZEtPWHU4UXU1WHpHWnk4U3A3cW1JSU85RkxzT3FRcFJDWXhUaEpKM2RUN2Mx?=
 =?utf-8?B?QVVKY0NiVTRsc3V0SHd6Y201ZDhWaU1KUWEyMllQOUZkeEJLelZuT1RHSFI0?=
 =?utf-8?B?akNJOWhGUjRHbld4d2dsaUxMekI3eG00SVdqTFkrRTgvczZZZ2JDb2dvMUZV?=
 =?utf-8?B?bElPaUNVL1Rvb1NHUlEyU3ZtSDVSaUVGRnpxd0lPdTBqVERIYlBUR29TNTM3?=
 =?utf-8?B?QVZGcjN4eEV4VGc4UWIvMEtsMmlOZHVZMUVKZFBTV2xGTmd3Ly9sZHRZbVpU?=
 =?utf-8?B?Ym9iVUsxRWdWQTBsVnlheTRZOSt2ajVkeDFsZzlNUy9mK3kvZjlqZWgyakZU?=
 =?utf-8?B?SVl5YU9sa1JsZkJIUXRocGl0cDJQZ3EvbXlxeUNoaUtkZzNWVUhhVmxvSzBH?=
 =?utf-8?B?ck9UUFdZeFNMSTFreU5tRG5NUS94T29lZll0YVl4OVBQaWFuOHZhUm91ZHNw?=
 =?utf-8?B?YktSODFTUm1nNk1wUmpHVGFDTUlBS1BFZkpzdGdmbXZsMVdJc0VlQmJySmRB?=
 =?utf-8?B?U0ExWTcxamQ4VUxMY1ZXY1lQSmdkQWRUeWN0L1BMVGpIaTdmWEhVRjlIalNn?=
 =?utf-8?B?eWZuaVVtOEZscGl1bjJiNm9lWlZFMmJBNis5c1paajQxeENUMjhXQ0dWM0JP?=
 =?utf-8?B?V0thQS91KzVTOVhSUUFoZytHWVdLRmRKbjFOVXVpTDVQRHB6OE5CRk5wTW03?=
 =?utf-8?B?NmxkK3FvSjhJWkNLbEx6eEVteDVKNjkrd2JKMmlJcndYUWZoR3E0eFVlaHBy?=
 =?utf-8?B?Z3Nvc1g0anRLV0tPVE5tQ0RJZzNObGluUGFrbmEzMS9kRUhVc1N4ckZTY0Vl?=
 =?utf-8?B?b3NPa25senRMeURhdi9tMER0VzFteGRuelQwcFRUcS9FQVNjaWhXVHVGZVhu?=
 =?utf-8?B?OGJ4aE9lTUtrdklVcGlrQTZEVWQ1cGdtOVIxbllHUVFpeFdEUUxkOE9mUHJq?=
 =?utf-8?B?Q0h6cVFrc0dqRi9xWFFuMmUzRmxKcml5Ukw3UDl3a3JyWkpraHB0UE8xMll0?=
 =?utf-8?B?enhBT0NvZktwa0JGMVh3OERIQTF6NXpuR2pCSHN4WkRQOGN2UGVnNVJZWUV5?=
 =?utf-8?B?WjFGbFZNeEtoZ2QxUXBEVE1UMWJ2WDFQZElIcjduK2NrUzZhOVA1SFBubTM0?=
 =?utf-8?B?QTRuWjUxQzZTZmxoT3VSc0ZxS2ZUejNFYU5MS0Q5ZDZDY0ZSQlFkeElxZStM?=
 =?utf-8?B?eGtJYWxScnRBS0VSa0JJb0UraDlKa1NXeExXWS85L2hTNWIxcXNiMmlJVW56?=
 =?utf-8?B?UlFxZStzVlJ5NElpL1R5VjRKSXNwdG1RaGtTTFBBMXQ1UU9oV3dVYUV1S0Mx?=
 =?utf-8?B?Q2MvUi9ZMkFIWU9ESWMvSWcvV2xWZWtwRVdObWdyaGx2bVliMWRueU9OZ1JZ?=
 =?utf-8?B?UmRBQVllSXErMnh6UGp2S2c5b0pVZ0hsNTJuWEt1MUJHUnE3Qnc4VXlkOUhH?=
 =?utf-8?B?TXJaL2xraklEejVGTEhKMFNLV1laNmV4bWQ5c0xibWFaRXlMbTgvTlZ2Yitr?=
 =?utf-8?Q?mRmgViXRIjaNdl8xY+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e59605af-f14a-4d84-c983-08df5a12d8ba
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:48:30.3994 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7XUsqb+BaqjX3p/P/Sj9oErHEmB6/eyXJydhERlmE88X3rS7oAPD5DJ9YmnE43wW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9137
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 18:05, Matt Turner wrote:
> amdgpu_coredump() queues the coredump worker right before
> amdgpu_device_gpu_recover() takes the reset domain lock, so the worker
> reads the IBs from VRAM while the GPU is being reset. Through the CPU
> visible aperture that reads the BAR, and writes the HDP invalidate
> register, in the middle of the reset, and through MM_INDEX/MM_DATA it
> programs registers of a GPU that is being reset. Both trip the lockdep
> assertion in amdgpu_device_skip_hw_access(), and a reset that loses
> VRAM leaves nothing worth dumping anyway.
> 
> Wait for the reset to finish before reading. This has to happen before
> the reservations of the VM and the IB BOs are taken, since the reset
> can need those, so take and drop the reset domain lock first, and then
> only trylock it around the VRAM read, skipping the read if another
> reset has started since. Skip it as well if a reset lost VRAM since the
> hang, which the VRAM lost counter recorded in amdgpu_coredump() tells.
> 
> Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 35 ++++++++++++++++++++++--
>  drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
>  2 files changed, 34 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index ae8cc076b635..02e1b6e2ea6f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> @@ -254,6 +254,15 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  		return;
>  	}
>  
> +	/*
> +	 * amdgpu_coredump() queues this worker right before the recovery from
> +	 * the hang starts, so wait for the reset to finish before reading the
> +	 * GPU. Do it before locking anything, since the reset can need the
> +	 * reservation locks taken below.
> +	 */
> +	down_read(&adev->reset_domain->sem);
> +	up_read(&adev->reset_domain->sem);
> +

Clear NAK to such an approach.

First of all the worker must only be sheduled after the reset is completed, if that isn't done then that is clearly a bug.

Then it is correct that we should hold the read lock, but we shouldn't drop that until all VRAM reads are done.

Otherwise it is possible that a new reset starts while we are still trying to dump VRAM.

Regards,
Christian.

>  	/*
>  	 * Lock the VM root PD and every IB BO together in a single drm_exec
>  	 * ticket. Reserving the IB BOs one by one while the root PD is held
> @@ -323,10 +332,30 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  			struct amdgpu_res_cursor cursor;
>  			int idx;
>  
> -			/* The aperture path doesn't check for unplug itself. */
> -			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
> +			/*
> +			 * Don't wait for a reset that started since, as it can
> +			 * need the reservations held here.
> +			 */
> +			if (!down_read_trylock(&bo_adev->reset_domain->sem))
>  				break;
>  
> +			/*
> +			 * The IB is gone if a reset lost VRAM since the hang.
> +			 * The devices of an XGMI hive are reset together, so
> +			 * this covers the VRAM of a peer as well.
> +			 */
> +			if (atomic_read(&adev->vram_lost_counter) !=
> +			    coredump->vram_lost_counter) {
> +				up_read(&bo_adev->reset_domain->sem);
> +				break;
> +			}
> +
> +			/* The aperture path doesn't check for unplug itself. */
> +			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx)) {
> +				up_read(&bo_adev->reset_domain->sem);
> +				break;
> +			}
> +
>  			off = 0;
>  			amdgpu_res_first(abo->tbo.resource, offset, size,
>  					 &cursor);
> @@ -346,6 +375,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  				cond_resched();
>  			}
>  			drm_dev_exit(idx);
> +			up_read(&bo_adev->reset_domain->sem);
>  			emit_content = true;
>  			break;
>  		}
> @@ -632,6 +662,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
>  
>  	coredump->skip_vram_check = skip_vram_check;
>  	coredump->reset_vram_lost = vram_lost;
> +	coredump->vram_lost_counter = atomic_read(&adev->vram_lost_counter);
>  
>  	if (job && job->pasid) {
>  		struct amdgpu_task_info *ti;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
> index cb874d8c3394..93271434d301 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
> @@ -50,6 +50,7 @@ struct amdgpu_coredump_info {
>  
>  	bool                            skip_vram_check;
>  	bool                            reset_vram_lost;
> +	int				vram_lost_counter;
>  	struct amdgpu_ring              *ring;
>  
>  	struct amdgpu_coredump_ring	*rings;
> 

