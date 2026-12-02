Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1439606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 22:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aG4icQRN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49D9C1125A9;
	Wed,  2 Dec 2026 22:37:04 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011007.outbound.protection.outlook.com [52.101.52.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA7501125A9
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G5jvzNKM+2/jwZ+TaN/M7St1On2ZE6rae4DPXApeEVJ3d9PhDRmQOpJ4NaX/8Bi286cRZtENJPz43IQJuAUMzcctZqi43j7JOg5YQvVjRlgppUnmabCm5IO+a5nLG/exLAxzLKEwZubP31uDNGNJoNwFw8dWMvYTFr3CQaUzIISuN+9JVJznwlynurOa9YR6kqTj3gw3Ktv8om1a3Gxc3mP0iTpdoPQYJ6coOhbt5oQgXMymwVuUxRMoy0TpZ+avh6iFeT7FEYi5Y+B11l9dvIv8fmOokjLPc2gx5L8j36NfgwLBQ2a6GZcxa7wEjbp5UMZE9UIPu89OBjMIM2adXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kkap0BaxVBDj2q6GnybFtqfgUE3Vo3CqqHcdniu4zng=;
 b=tIUnZeTTfmEiQ+fH8Odm8JFiZrimyx9BsyBm0N7NlRdrcizrZC61JmfT4eJWuQmhs4n08fTewSik13047CS8v4H0pAnqRYF5nvjkKR0Rk5d/301JAdj4AFkLQitcnCuuwoc5VtBn8hC0tBoxyiKaoh/cWMdm6ZCrx/yX/3UKwFg3c1GZOChWt1E7Fc7cXSa21uLX5rgk8XJQ2ilAcPY6EBhJYpkwdw489tca5Qbi+OsUOQBQ5CWQekixtTPLipheiRGzCsnc041hXmdFZVvL3v4YtjiG6bEw67JTbdXU4WGctZbpNF4vA3XjwjmXbGqKP1ZePiaWlRoEccnDYtC5pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kkap0BaxVBDj2q6GnybFtqfgUE3Vo3CqqHcdniu4zng=;
 b=aG4icQRNVTTe1d+mRm7Dohi4V4eHQAxF4kMQa76erF3EKL2rnLXVJMZF8FABRx5h94cl5PgVlQ9lnjxY6g6XnK12JvJQNxnZjVcUSzsqb5fjksqufScafOBfU3MbL1o5l4tsOHX9m3cRUY0z8GnQDy5gtCqNIioFP2B53ivhVKM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by DS2PR12MB9639.namprd12.prod.outlook.com (2603:10b6:8:27a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:36:51 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 22:36:50 +0000
Message-ID: <6a3b987b-9482-4211-9acb-99f6b11de1d4@amd.com>
Date: Wed, 2 Dec 2026 17:36:49 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] amdkfd: don't give a GPU access to SVM ranges when no VM
To: Philip Yang <yangp@amd.com>, Zhu Lingshan <lingshan.zhu@amd.com>,
 Alexander.Deucher@amd.com
Cc: amd-gfx@lists.freedesktop.org
References: <20261123094229.12597-1-lingshan.zhu@amd.com>
 <55d76e0a-f2c0-402d-98ba-de9a54d569d6@amd.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <55d76e0a-f2c0-402d-98ba-de9a54d569d6@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQZPR01CA0133.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:87::25) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|DS2PR12MB9639:EE_
X-MS-Office365-Filtering-Correlation-Id: f0032c9f-d82c-4879-3df1-08df50c4c1dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: xpHUSHmB4euE9WtxqZ4/ym4kgtvEdEHMHRPXJgXCYmZ6046Lw1USxsCW2NkLZc7XR96ueACLozu7PLaRM11KQw5sQraAf4UiZNY4Dx/HYKObf6jUzBurac4s8eFVHVjYLX1eCXPzMDx33aeNF1hT+TqSDjmz7t6NapZtbZ9aSHXwu3IiuXshRCkr243W5AxaHb0SlF9EEBE6Y5oV223tQJroF0XiTG/B9BO8qwwp/kfxwFPNpWE+izEapUokcpGTEDbRp9ZVCOjg687Cc/zh/48l0SvgLZO1A0uvlXxJ7pjncTkB5Ih2hdpvyLadNqlM9MFJOw7wPTYWZZaXKrPcZv4VRNYVNNqUr7TzTo+7J547ATbt3ugAbsTuv/4rTOfxSuz9sTdpKHzQDP1r5wMu6nM8PIS3GtCQVx6qtWWbn6TqLA4i8I5L4ApNQpmxK8VPrbVHUNitflHHSrSccSd75qHAarquICmg7ts8J4byge2vD4K2yNethPI83t/30oX3sZt+QIrmyafKCLWO87uqC6Lm3eoNLTNd5YaaFqUP83F7PMLpUhHtNNprLUrzu1j/91ONt+LigrfYFhYs4LQ5o+1pQ00YjUbsk9Tb34gER13QzjCJS/zu0ATb7k636uTXovU9lq55o13ZAVDc5qFa3TgbUKfw9gBHmPp6Cii4APU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZkdwdG9DNHBKak9rYWlidUZ6VWZuSWhTSUtSV25CcXhGYkdGUXluMUhCRGRF?=
 =?utf-8?B?SnA0aUtJR1FzNEduVVNPZk1qNzdXNkR0dytRRVlySTBhVERFclQzdDk2dHVW?=
 =?utf-8?B?Znp1MVJ5U2szL01mRm9MWXh0OHplOGRmZC80YzdQZ3QweWFHVHU0OVBTN0g2?=
 =?utf-8?B?OEhTTFNJWkRhem8zSENrcFBlamhyN1MyVzBUSE1oTi8wVEJYNHM0aTBIMUxl?=
 =?utf-8?B?R1g1eTFHdmFvYXdwZGZ1UmxDS1pEbW94ZUh4Q1BITCtaNSsya2k3b2wzWFJh?=
 =?utf-8?B?Mm93bzhKRWR2UmQ5ZTJleEcwVVVGbWRTMGo0bzkxRlBHYzdhUFlieDVPTFNZ?=
 =?utf-8?B?S0ZoaE01dHZhQStSbVFZc1E1dldmQzh3c3M2R1ZrdEx1TzhYVWVrTlU4c0NJ?=
 =?utf-8?B?SG0xS2RsOWdYRkd2Nms0SEptd2grZW1lbzRqOXFKcW03TG9VRW9qWjhXT3lW?=
 =?utf-8?B?ZmpGSTA2a1ZsUE92Tis4OVhPL3FibFpiaGx3WElFNnB3VWRTRmhlYmZENVhN?=
 =?utf-8?B?YjNLaytMbVpCV2lINFRzdmJ3RC93YVRaZ2dOZjJTVVB2N1Rpc3JnVjI1TjhZ?=
 =?utf-8?B?Qjd4NGpjVHkxcFNORlE2cUppNDAwSzk1a2dBMXFIS0kwcytZZEE0cWNieFIz?=
 =?utf-8?B?T0JFczg1Wll6KzJ0VHZUSVArYnZjazJKTUpuc0wrZzBCR0NiQ0FlWGZsS0FF?=
 =?utf-8?B?TmZkTVFjbVpvcWIvTW9BU1Vvak00a1JQRkszOXMvRkFxcVk1ajNsNUxXNGVv?=
 =?utf-8?B?K041b1BnR1R4Z2l5K0ZzRnl5YTgzRjh2eG4yWUtHbm9FaUdaSDdzekxhWW03?=
 =?utf-8?B?eTlCK2pYdFdjMGNpWW1hVEJpd1g1cGJtcnZUdzhNalhrM2dQaWRjakZicUFo?=
 =?utf-8?B?VXdTK0h6TWZ1UWxKWUdxajBlemlUU3oxZ1VwckpYaTl0N3ROM1UyZE9ra3Vt?=
 =?utf-8?B?SExBRlZkQzZpZ3g1Q3FVUHhLZGIvSGZBL0ozR3VkMXZJSm8rNjFFVHBXQkRN?=
 =?utf-8?B?WWY1WWFvU0RiVzJpY0dTellGZDhjSWp1WHZybjNXRUFQUVVvUHhoM2Zrdmtp?=
 =?utf-8?B?U0l2MUVLNkRZV1hHdWhBOE9QSmVJQWpieVNkS0Z3V3RlTXU2aG45MmZmZm5r?=
 =?utf-8?B?Qll3Sk5uNVR0RUp4azN5UGJOcXhMVSsrdTRDcjNldmJRUTVuNEo1c09aTmtV?=
 =?utf-8?B?SVBnUkY1dGhqUGk3RUtHdWFYWU5CdlN5UGRGbGIrL2RubUx0SzdjWm05b2xs?=
 =?utf-8?B?OW1TZmR1REJORVpxZkFUYlJjUGN5aEtrTDFVeEw1ZGZZTmJjLzBTYm9lbEtu?=
 =?utf-8?B?ckJnbkJxc0lHSWJyNERvR3dRN1doSFFTbmEyc0dvbEEwbHR5N3FIV3J5K0ho?=
 =?utf-8?B?WHI3QXFUVm5yamdYRnBrNStLRWpuN3ROL0NXR0NMeUpVejAzcnZ2RjR6dnZW?=
 =?utf-8?B?ZzNyMU1LbFNQL29hNjRPaUJ5QU1FZ2REM2ttU21RcmxJYVRaRnJrRUpPb01z?=
 =?utf-8?B?UjlqUm5Cemw1OUVvMXRQZlNoaFpOVHRLZ2RrTDYxM2NyYy9OZThwV0dlZVZ1?=
 =?utf-8?B?U0tUZmJMRnAvdklMaGhLcDRySGhGZ3pkTXAwUWlTOC9WOEdtN0NqSTkrUEta?=
 =?utf-8?B?LzB5cUZTSVZRSzk5Qjd6U0FVVnlicFNzUW9RV0JJNXhrQ0IxYWNxOU0ra3hW?=
 =?utf-8?B?WjhCTGdnNlplQjZ3ZHNqWmFDU21JVDVkWDBtTDBiMXVJUE1zR3VkTzFHNjdp?=
 =?utf-8?B?aDVvZ3BwdE9oYTRDajlkWU5uNzlXanM1UDN5NU5GMXErdnp0bk9WZlBXa2dI?=
 =?utf-8?B?SE52dEdMS2Q0TjRTVUl6WFhLOFdFdkdiQk5oNmovRzNzTHh4Mkl4V0JDQ2NT?=
 =?utf-8?B?RVVCYm8zeEhHNitHeHlaRitVVWZLeFlqMlh0blZ0QmtEZVNWSFhPeTQ0emow?=
 =?utf-8?B?YmgyV1YwRjlQNm5zSjVOSC9yVWZxN01aVFZjWDFDeHRtOWZMcnpDb2pxTVI4?=
 =?utf-8?B?RnhDWjluL2NyVnNYd1VFKzhkKzJPZHRrcXp3Vjg5NmxyaTRBSE9weGM1SExw?=
 =?utf-8?B?ZDkvblJhekgvUHgvK3JUckZNVU8xS3Q3UVFOaE1RY2hwUHFXTkRsZTRKMnhx?=
 =?utf-8?B?a2VVMzIxUUVRU0lJYlNuZzRkL2l3ZCtJOFkyYzVYOGRUaHNTZkluekQ4eDQ5?=
 =?utf-8?B?cjRaRU1uRitPd3ErdlR0ZncrNHNreEZqdmFFcGJYd3ByekpVYVl4NlJxTllr?=
 =?utf-8?B?UTBNWEk5STUyZm92TXNVWWNGMkpTMXJBelpjd2JqS3VmTTF1VHNYVEdRa25K?=
 =?utf-8?B?MWFaVm9VQVZFbGJKY0JSMjN3V2RwK0thc1VkanBmcFZNd0YxcG1DZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0032c9f-d82c-4879-3df1-08df50c4c1dd
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:36:50.7350 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IoCYIT2jtaXymf1Xn/FurF2mjllsjZ9K9agseynSG3vNDgBsR2MAoznKfpJhyy63S7IJEEN8d0WmwHAHuu4KlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9639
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-23 11:25, Philip Yang wrote:
>
>
> On 2026-11-23 04:42, Zhu Lingshan wrote:
>> If a kfd process does not perform ACQUIRE VM for its
>> kfd_process_device, the VM of the pdd is NULL.
>>
>> This commit fails svm_range_check_attr() with -EINVAL,
>> before it changes anything when VM is null of a pdd.
>>
>> When XNACK is enabled, this commit does not give GPUs that
>> have not acquired a VM default access to new svm ranges.
>>
>> Signed-off-by: Zhu Lingshan<lingshan.zhu@amd.com>
>> ---
>>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 18 +++++++++++++++++-
>>   1 file changed, 17 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>> index 7401b7fdcb57..6e42b358ad59 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>> @@ -339,6 +339,7 @@ svm_range *svm_range_new(struct svm_range_list *svms, uint64_t start,
>>   	uint64_t size = last - start + 1;
>>   	struct svm_range *prange;
>>   	struct kfd_process *p;
>> +	int i;
>>   
>>   	prange = kzalloc_obj(*prange);
>>   	if (!prange)
>> @@ -367,9 +368,17 @@ svm_range *svm_range_new(struct svm_range_list *svms, uint64_t start,
>>   	mutex_init(&prange->migrate_mutex);
>>   	mutex_init(&prange->lock);
>>   
>> -	if (p->xnack_enabled)
>> +	if (p->xnack_enabled) {
>>   		bitmap_copy(prange->bitmap_access, svms->bitmap_supported,
>>   			    MAX_GPU_INSTANCE);
>> +		for_each_set_bit(i, svms->bitmap_supported, p->n_pdds) {
>> +			if (!p->pdds[i]->drm_priv) {
>> +				pr_debug("GPU %d has no VM acquired, skip mapping SVM range [0x%llx 0x%llx] to it\n",
>> +					 p->pdds[i]->user_gpu_id, start, last);
>> +				clear_bit(i, prange->bitmap_access);
>> +			}
>> +		}
>> +	}
> I suspect this issue is caused by a low-level test application that 
> doesn’t initialize KFD through the Thunk.
>
> Could we update svm_range_list_init() to check for drm_priv before 
> marking SVM as supported? With that check in place, this change and 
> the other related change below may no longer be necessary.

I don't think that will work. svm_range_list_init is called from 
create_process, which runs before the process can call any ioctls to 
acquire a VM.

This patch looks like it follows my review suggestion on "amdkfd: don't 
map SVM ranges to a GPU without a VM". The change looks good to me. The 
commit headline prefix should be drm/amdkfd: ... With that fixed, the 
patch is

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>


Thanks,
   Felix


>
> @@ -3468,7 +3468,8 @@ int svm_range_list_init(struct kfd_process *p)
>         spin_lock_init(&svms->deferred_list_lock);
>
>         for (i = 0; i < p->n_pdds; i++)
> -               if (KFD_IS_SVM_API_SUPPORTED(p->pdds[i]->dev->adev))
> +               if (KFD_IS_SVM_API_SUPPORTED(p->pdds[i]->dev->adev) &&
> +                   p->pdds[i]->drm_priv)
>                         bitmap_set(svms->bitmap_supported, i, 1);
>
>          /* Value of default granularity cannot exceed 0x1B, the
>
> Regards,
> Philip
>
>>   
>>   	svm_range_set_default_attributes(svms, &prange->preferred_loc,
>>   					 &prange->prefetch_loc,
>> @@ -722,6 +731,13 @@ svm_range_check_attr(struct kfd_process *p,
>>   			break;
>>   		case KFD_IOCTL_SVM_ATTR_ACCESS:
>>   		case KFD_IOCTL_SVM_ATTR_ACCESS_IN_PLACE:
>> +			gpuidx = kfd_process_gpuidx_from_gpuid(p, val);
>> +			if (gpuidx >= 0 && !p->pdds[gpuidx]->drm_priv) {
>> +				pr_debug("GPU %d has no VM acquired, so SVM does not work on it, please acquire VM for it first\n",
>> +					 val);
>> +				return -EINVAL;
>> +			}
>> +			break;
>>   		case KFD_IOCTL_SVM_ATTR_NO_ACCESS:
>>   			gpuidx = kfd_process_gpuidx_from_gpuid(p, val);
>>   			break;
>
