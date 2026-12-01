Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BAF606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3T4NYr8j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2321A10EB8F;
	Tue,  1 Dec 2026 05:47:00 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011033.outbound.protection.outlook.com
 [40.93.194.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C67D510EB8F;
 Tue,  1 Dec 2026 05:46:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PL1n4wgxN+Ez3XHLcRcpgz2G5Z/m018TjbmdF9Eq4GyqKJBDZAWnzhcdETKl31Xz1FRUgpsy3wykMIXt4uRdAVO6C4wr7bGC9oklIkD+XkRB8thtfjtbItK+0spJiESb8G334y4msTK/feXjOaEj33fOFAsh0WPDjA9XUB/RHAPUlkrcOLGqrC2wh238c9AecN670/9ndY+qxBvFo8eOBCkbNRzwB/Hz9g/U3z8GW/fxFhedpp8U6IT1SRfIhkYBhEfMm2xauuGb55pZu0ODkJx/hLAPrQPfPNN3eIC1NXZzY4mTq/QPxZEod/2r2e+eSwX999gcAdLNbOeGfXQoBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uvGNwbvvAaoYCFekjqTSJWb3R/2c6ck7aQubkOUXiMQ=;
 b=Toe/bD5tVToZizPr4qJkql2dMtJPshKqPItaXwbK7iyiFRdmq5QNAzk6nKWumwaX6b8ISkTrryiMN7yufT+KEvcvJ8E0Ef0CZVFFjSTtiblrN7qogNeUDQOn6t62me1aFfAoxNLRMi18lkwa0iEgcEUsL80qNY4lD8blmPHNgH3rJFB5ESMLgAO7I1k8SBIFfHivvUloM1jRpW323QHhPqTHreCFLsjx+efS9JZSxTG4h/rvF8A+3xuwVAl0w9kda+TL2uC2PuqiB8P7xcGiP1toX/MDOor2moc1sCdp9NLp6PnEpR/Ijby4/G6isFt656cLolA8QI0Yb/p0rMiQmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uvGNwbvvAaoYCFekjqTSJWb3R/2c6ck7aQubkOUXiMQ=;
 b=3T4NYr8jCTnzQKsLdR3tq8RV7vp+m6kceygb3asH0SsPx2k/pTa8ykzFA26JAMppc7k1hGQjcJrb8E2YrEs0+MK46DIWRHBIsW2K90DVh7g/5oPiQTnlhBMgunhTs5q2xgjEH4juxKA0Rn0Ul/MNYLL0tISSE85J0FtrTJurYfw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by DS7PR12MB5934.namprd12.prod.outlook.com (2603:10b6:8:7d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 05:46:50 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 05:46:49 +0000
Message-ID: <14ba01fc-7455-49cc-84c9-c65e9edfec62@amd.com>
Date: Tue, 1 Dec 2026 11:16:43 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
From: "Lazar, Lijo" <lijo.lazar@amd.com>
To: Lin Huiyi <xinghui79@qq.com>, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <tencent_7705C8E3D7789A20388DCC730DA5F4616B07@qq.com>
 <tencent_446CA55358A7423ABD16D050C24164FA6B0A@qq.com>
 <da24ee68-2fc5-42c4-9bef-a8ab4d2b5480@amd.com>
Content-Language: en-US
In-Reply-To: <da24ee68-2fc5-42c4-9bef-a8ab4d2b5480@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0068.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::16) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|DS7PR12MB5934:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fc92d48-23cb-414d-383e-08df4f6e7e69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|261026135527099003|56012099006|10067099003|261028144727099003|261026121527099003|261022113327099003|261026130827099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261021133027099003|261022115727099003|261021130227099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: xOq5Lxmvi0/TKroTnGceUtNF542ydGLmB7RZuiw0+ffx3HcmZMZz/dj3gLwO4O1PyEcPzRX9ZQxhcmDKMpZTQoeQ3KWjzSlzNvAdB+RBGIY7HuWvcqiKp36B6GX15n/RoIxje2L0q/pQsS0PyL5WDBQ8WCleYbJSeWkhiXZneg9oiTvjRXxKlSI+7kneKPdYkW44zY21uBNCrxj2sYOFNlbU3rZURRsW6JbJlgNXaa3ANsrrrH4eDEy/w9HIoelnfhJyOQbQMo66OIi2VrORcMcIo4mJOj0HD5Yz24boRszaqyJsaM4tTrcQwuHKgdw/YAI+qFka6xd8kWgV0uuJf07DmKaX9Na87hekeF9DBpfZWL1iQcwGDBEUqpWoH9AHX53xXdlnQ+Ezcnt3c6gZcAYbYLf3mCw3uw8Ml7mb/yj1Y8t/pCbdbGBfml8kzjZL+0d7gVvnBaDIJhJB52cijyQFF3OHh0yiSBqZBeZ01TbdLWoxF/7wGqDzo1yUE9+O6oCsJgi5dI57J4c+Ll6+nJP3QNxyfwRy+wqXPFIwMVn0mB/PWiMtXZS5OyNfbJGXF8rovzR7ox3pGGACCtnsFxTKMhOF1TeOcwJIOgyUtF4p0beJqvTTWqbXdhQ+On+UVrbCy+hom89zOf+toVKkDSo0Mu11tobKWL3k6MMlhhU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026135527099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022113327099003)(261026130827099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021133027099003)(261022115727099003)(261021130227099003)(261021135927099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bGZ0V05rQ3E5bWpaajdsaDBwZlhIMVBFRFl5YWlCK2dib2VZM2RrWloyb2Yy?=
 =?utf-8?B?NVArNGtVRXUvNTFQdGlCbnlFK2ZWckl5SjR5c0Z4Zk1jc0s2NFpQUW5KRS8w?=
 =?utf-8?B?UnpVUlVPdGdUdHNOeTZyeUpGOURKNUkvcThDczdrbGhNVVVYWDUvMFcybjhB?=
 =?utf-8?B?NlU2cFlpbFN2NEV5TkdQdTdqNDMyTkgrUFZRR3o3MnBDTW1vNWhobkhvTE9N?=
 =?utf-8?B?ZlNEeFJibFZzVkF5ajhjM2VWZnNWdTVUSTYwaUluNFQzZkwzVmZLSE9FOXIy?=
 =?utf-8?B?ODZjUzVjeENuZy8rLzFIVW9xUnI4bklHNDVOWUxvOXdYbUk4ZU1VdFAvNG9B?=
 =?utf-8?B?NHRTQXlWWVpaMG1hOUdMMmhUd0J0Z3pTcDFQNTFTeXpFdzIxcW4yV3ptNFI5?=
 =?utf-8?B?RXZiTkZUc2dxUzk1NjhEUVdTTVlOL3dFN29Wa1pDaW41V2VHdmMwNTZncmoz?=
 =?utf-8?B?cnozSzFjK21rcGtxRGI4Q2FRcGkxNHZ3Szh1MUl0d3Vpc3FOZ2RDZlF0c2ww?=
 =?utf-8?B?THBSYlFRcnB2WkVJV3pRbm5veWdqQkExQm1GOUg5S3NHc3EzOGNnWVdPQTVw?=
 =?utf-8?B?YlFHNUdWVkEwNmJYOFJEcXAvVHRxTThhTXZrakhDNTdyTU02QmNpQ0dSM0JB?=
 =?utf-8?B?UGR1NW1Pb0pQbkFlUWc5dUs3R2x6NHFWbHp4d2s0YnZUNTlGWjUwU2hDUldX?=
 =?utf-8?B?TEVWM3V0YVR6K1R6ZW5MMGYxYkVoMDVPSWV3RnRwQ0tOYzhrYTFrVWRzREwz?=
 =?utf-8?B?OEQyb0picHB2L0hqblk5YlFhMXFQZEVod215MHp6VjlzZkdOb2FOb0w4QXZB?=
 =?utf-8?B?NGlEcnZhUHZKRnBnNkxXYVdGOXNkemQ0RmlCRWxLMDM5Zlc0enVKUnZ5aldZ?=
 =?utf-8?B?clFGR2xqeWxpMnFCRTFzRkVRWm1HUWgyRGRqT0FvbmIycktFVm5ua3Z6Z2R6?=
 =?utf-8?B?Vis0SG5mSVJ1RXhzSDl5TVhZMmFhMmNxSGVrblk0ZjBJanZ0ekFwemtNeWRY?=
 =?utf-8?B?WjZYOTVvYy9tQThpWGtWZ2lNcmxoY0s0MFNRZmZ5QW0wRHFUdkZscUJoQVZh?=
 =?utf-8?B?bGRGK2xPajhROWxubktwc1RBTUs4ZjR3UnAvQ0d5eFB2QkhYeXU5eU9WcklD?=
 =?utf-8?B?dEV3Tk11QzJMaXN3dTZmZlV3RG9XaURDTTIrSExzeUJZKzJvaXBOU25LK1dF?=
 =?utf-8?B?N3VMcDhiYU93RmQ3Ky9JaHN5RDV1ODFtdVpqV1VRejkzS3BRUytQdzBLaFBN?=
 =?utf-8?B?QlFmTGtQbjRqaEE5ZERTTE5maG52UmdaRzJOUUNxb3lacVladVJEUE1hRVBy?=
 =?utf-8?B?dG90OWxPOHVSZnBNSThxOGM0ZWd3YkNjcnExWUk1TUhiRUM2cTB0R3k1UjVv?=
 =?utf-8?B?RXlXaEZCbHNRUGcwTDJXa2RUQVhsYjFlRXNkODI4TzBBNGJOSkdmTXZUTms1?=
 =?utf-8?B?SzYvcElwRmI5ZlYzajNwM3FaK0VIRmw2UjcrSnY3cVIwUUl3eVpsVEpBNHZB?=
 =?utf-8?B?WGQxNE5ROVVhNGZzYUFNMXRLUXUyNjB4ZEZqRU9ENC9VcXF6L2V2TkdnQzJQ?=
 =?utf-8?B?YkpUSkJvV3Y1U05ZZDZsNlZnSlF2RXpvSTFMWnRGZmcxNFF0QmxLZDVQY1hn?=
 =?utf-8?B?TWlYQnp4MEw1QWRrR1hMZExOcCs5L3hSeXkxTHZ3Tm9HYU9mQk1jS0hEZE9C?=
 =?utf-8?B?V1liK21ZV0RnRFUwTzg0NW04ajdQZ2g1UjhvZGticzFNRzhrUmtxUHlSd1hD?=
 =?utf-8?B?U3NncFg5bFd1Z3c0RnFFaXRpcklUTlRtN3JDeWZZRnNFS2dkcmFXWC9zdlJ6?=
 =?utf-8?B?Rk5TMDVRS2pDSHZJV3RGQnB3V0FscjBlQ044Y2twa2NPNXRQeVYwTmNRVkx5?=
 =?utf-8?B?SjEvYWcrSk5aVzJjVDNENmpLalVMZTNERlZqQ0JwdC81TjU4RTdxQTJNUk9R?=
 =?utf-8?B?dkl0blVIUW5iVWZWRGYwODZWdmRGQkIyZ1ZxSWZ1WmNlejh1d0I5Y3hzRkk5?=
 =?utf-8?B?RVJpSXByenkxYTFtaFppek9BOXZKb0YvZ2hVd3I5WkkvUGVmT0x6aVZraWY4?=
 =?utf-8?B?clZUSnVUTlJjZ2ZGMXI2Zk9LNG5odDlmN3N6dDVlb2lBaGFxYjMzS0FLSjJL?=
 =?utf-8?B?cHVmRmtKR2RHdjZtTjkrTk5MSmJYRldpVEMrUy9zWVJFUm41UU5oSzcrTzNV?=
 =?utf-8?B?eWZWcVovK2xraVAweDBtbmMxdXJHbGlKUU54S0J2UXJNOEl0Z0t0SEs2cXJo?=
 =?utf-8?B?S1hUaytIY2RXRjZMTExsVG9rSWlnQjVUL3g1TDVhVk9uSWliSlI4OVp1elJW?=
 =?utf-8?Q?mk6JYn8PzoCRuZKWGZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fc92d48-23cb-414d-383e-08df4f6e7e69
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:46:49.7348 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ls/QsvHxbx4BqixIO6SyGBiEqisfZmMp6E7cwfaifCp1HAznmTieaJF+3tFZO+vv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5934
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 01-Dec-26 11:14 AM, Lazar, Lijo wrote:
> 
> 
> On 01-Dec-26 10:32 AM, Lin Huiyi wrote:
>> __check_local_vpod_integrity() collects the accelerator IDs of all local
>> GPUs that belong to the vPod into a fixed-size local_accels[] array.  The
>> loop is bounded by mgpu_info.num_gpu (up to MAX_GPU_INSTANCE, i.e. 64)
>> and only filters peers by vPod membership, so every matching peer is
>> appended unconditionally:
>>
>>         local_accels[n_local_accels++] = accel_id;
>>
>> There is no check that n_local_accels stays below
>> AMDGPU_UALINK_LOCAL_ACCELS_MAX, so a pod with more local GPUs than the
>> array can hold writes past the end of a stack array.  The oversized
>> count is then propagated to peer_info->n_local_accels, and the
>> downstream loops in amdgpu_ualink_is_local_accel() and
>> activate_local_vpod() walk past the end of the peer's local_accels[]
>> array as well.
>>
>> Reject a pod that reports more local peers than the array can hold, and
>> only copy the entries that were filled in.
>>
>> Changes since v1:
>> - Keep AMDGPU_UALINK_LOCAL_ACCELS_MAX at 8 as the current limit is
>>    sufficient (Lijo Lazar).
>>
>> Fixes: 0e8eb0dcea51 ("drm/amdgpu: Assign accel state based on ASP 
>> config")
>> Signed-off-by: Lin Huiyi <xinghui79@qq.com>
>> ---
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 8 +++++++-
>>   1 file changed, 7 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_ualink.c
>> index d025b4183b..b4fac5ecab 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>> @@ -1243,6 +1243,12 @@ static int __check_local_vpod_integrity(struct 
>> amdgpu_device *adev)
>>                    accel_id);
>>               return -EINVAL;
>>           }
>> +        if (n_local_accels >= AMDGPU_UALINK_LOCAL_ACCELS_MAX) {
>> +            dev_warn(adev->dev,
>> +                 "UALINK: integrity fail: too many local vpod peers: 
>> %u (max %u)\n",
>> +                 n_local_accels + 1, AMDGPU_UALINK_LOCAL_ACCELS_MAX);
>> +            return -EINVAL;
>> +        }
> 
> Missed this earlier. This check could be a generic one done outside the 
> loop
> 
> unlikely (mgpu_info.num_gpu >= AMDGPU_UALINK_LOCAL_ACCELS_MAX)
> 

Correction, error check on  mgpu_info.num_gpu > 
AMDGPU_UALINK_LOCAL_ACCELS_MAX

For this config, we don't expect the number of GPUs detected in the 
system to be > maximum number of local accelerators.

Thanks,
Lijo

> 
> Thanks,
> Lijo
> 
>>           local_accels[n_local_accels++] = accel_id;
>>       }
>> @@ -1257,7 +1263,7 @@ static int __check_local_vpod_integrity(struct 
>> amdgpu_device *adev)
>>           peer_info->n_local_accels = n_local_accels;
>>           memcpy(peer_info->local_accels, local_accels,
>> -               sizeof(local_accels));
>> +               n_local_accels * sizeof(*local_accels));
>>       }
>>       return 0;
> 

