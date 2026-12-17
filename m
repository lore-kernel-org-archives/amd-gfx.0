Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF135606A32E
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ESHzQ7LE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FFA41131D7;
	Thu, 17 Dec 2026 15:49:29 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012033.outbound.protection.outlook.com [40.107.209.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D36C21131D7;
 Thu, 17 Dec 2026 15:49:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s3AwfbD/JoPUO7iw6uYztOCr5BBQvPog9GxN1D7eZumlrB8eJKVDPcGRvXXz1nymV2fnyrS7NI/uMxpdKo94ODCAliK/VwEmm94toJv7FFEEbbTlrXMsgZ54DgRtOU10V2msilSIE96/5pL1MK0zh9FtCvM+TRYkkphLV62REElJ/nn82OUcSJSgQsSUg+Qtqim1tHhH8I+mRmVHDI87SLaOVQjJ0LVPxwtrSKBpZq77tUTMGQ2IsGxCpjWtO4n5ZtwFutj1nVbZmoP3RjPfdBMnPVe19n7Vw05chWIfaC91BcT6VtXIXW0JPnlBCl4zCE4/6G2hYu2SKun7obXaZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r3JzpQhuQaM0iCJBoA91CvgyTSV+hoCjdaO1F95UFTI=;
 b=niIAuWD9poSLnRvWc9rURI1PVY33S437vi7HBRNruXJUizghmfE40TiwPBlIAY9d0tFzNQ0BtFnAEYjsoxhvKxw5mmBS65zoLfGPPcDysbCxV5+zfQpxBhlwZCxwxS0DUlanqpvwenXJ/W3UjPAuIwI/n3gmVnhQgdxwhK5iR+SbideebU3eOxtsdTkRJcVOeHp+EW4kXdgoJhdskami3QQIFQNLNnuGlam5QhHZfoVLi2gaK/WZtayBQ/Aw852cXhPCRw+Xp3SGNPY0DJMTY58AaXMDfmE8bKBJLE5ZOSnaIeyXavUnqlHpEhSNMj0y+00wDgFBLgIuDnT8+7DbBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r3JzpQhuQaM0iCJBoA91CvgyTSV+hoCjdaO1F95UFTI=;
 b=ESHzQ7LE3mbCeM6ho/hsQKld4Uqv+aO3SJ8lFF4faZy7/L0hOWUe5WZiCofgVWp3zY5U/YyECXzUUZYzdY1G9Qt63nR1uAP8Cs/oQQRJhl0uEZ1nw+8Bt/m+hRQjPeMAu4agEEg+tkW5KXUunNLpCIoehtDbSfoDBJ4S8qG7/AE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB7802.namprd12.prod.outlook.com (2603:10b6:8:145::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 15:49:16 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 15:49:12 +0000
Message-ID: <be5bdac2-93c8-4e79-b54b-251928361ad4@amd.com>
Date: Thu, 17 Dec 2026 16:49:07 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: fix list walk race in
 amdgpu_vm_lock_individual()
To: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261217152935.901203-1-wirsbf@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217152935.901203-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR0P281CA0103.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a9::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB7802:EE_
X-MS-Office365-Filtering-Correlation-Id: fd44c4dc-f088-4477-3fdf-08df5c554bb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261022105027099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: i3uM1pFa4RRkoSqJj2mcFiOkdOrfl/uGxNfnS/Xn4kQ+jssIvPhAy3G/DjGHqkeb0e2I3B7mTdetPnUjl8cwo9xO4FfzN/MYB0X7553Wb8JZl7czvEU8wF/6y6n2RjWw0Q4xF3qp3uVB/R5QjSbn8Zpce2XEgGBfI7pf0L89ohNWK8FVblij7odtN9kfdSYjZ6rG+4je189lLeHyxMHZVfPcIZMMvWBqjULnn8AuTf7yQZYMQeRUnQQv6R+WpAVNdn0ejPyHI19ZXBRiSsLvjeWTKlu1fb7qd0BvDtmuC2P9P+OhWVl5UUlwn5gLm9zIDf3WGmxfG4Mwob7SMD0aWjl7LYbxSR/mhyoxZcBm6akoe1Rr0OT1cmAM2oo2zjeHaNIm0Ek6QkpjjCWmToHeILvX3A8sMz96nff6X6GzC/alixQlvk29tySvNPlDIASK1NWPq5aq76d5HEFRcvIeleN/BMjrhixuaHidzAbB8B5IDOTNxuI4b1XIrYSlBj0lFJ+hNYTUhfc9y3K83uUNgUd/tvu7XZviJjeePpl38ZEy8CbhW7brkGVyIGv1YLp7yTmdUUkdpBzx74WBMzsI4cG9inxqE+LM0zdgIJqWa0h2PieTATe/npRWbOsI5T7d81wdJMZ647BowHOn9cXq7ceApN4tdDoWEY/nEoWbDYM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022075727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Snh2QVdmQ3Z0S3piNzZ0YU9jMmZkV1NCazZJVXZ4bUdRcENJOUxZV3R0M3cy?=
 =?utf-8?B?bUNlM0tjVUZvOU9EUk1yYUk1OFdadlk4bXN6NzNuR3RUQWUrNzU4UlV1YkUr?=
 =?utf-8?B?TVVDT2VXTXBPMjhSdXpudkcwd1k5ZlRaaURRUFEvODk5T0d2dVc5ZXpCNnd5?=
 =?utf-8?B?UzNGVnlDYVNyLy9OMDEvbm1jYWpJVGcwdXBSenZyUVlNdFJRN3g3YU5DVXBW?=
 =?utf-8?B?WW1hajlON1VwU3JyZ1F5K2JyWHVMNE5Eanh2YXBEM1lMZXNwRWY3MkJmL3Jw?=
 =?utf-8?B?RDhHR0ZkTzFYbGxxV01jbHN6Z0o0SEx6ZXJHL3NVRmN4QXJ6cTJ6NkNReXF1?=
 =?utf-8?B?Yk5Hb3NtekhjTkxzZjZtZUt6L2YzbVpJZjhCd1U0ckVUNjZCL3VldlNsd212?=
 =?utf-8?B?WUpwejlUVjBLWVYwWkpwY0dlM0ExeFZNUzlLSk1kUnR0TmpmQk95eExUTVgx?=
 =?utf-8?B?b0lnV2h4RnM0dG4rc3NleVpVRHdpdUFKaFgvNzJGbmFURXJCbnlMczljZmhi?=
 =?utf-8?B?UWVTN3drQXZJRmJ0UUY2WXdJYjhtRllNRGhuR0F1L1I0SVg2YnZOSGVIeTVy?=
 =?utf-8?B?NG95d0U3bHFiR1JTeEVDYy9YblUvMldKWkdzTkJoOGtHWk5XTExNZEVJT3pZ?=
 =?utf-8?B?TGl1U0ZUQkpxL2NZa3lzRDRDMUhpMXBGVVlrRHA4UDJCdzRSY1dqUEZCci9Y?=
 =?utf-8?B?NDg3YjJjcEllZEV5OTVJWXI4OWVCeWE3ZGRxV0hUTzlWbXJWV2x0akhpOHk5?=
 =?utf-8?B?eWJMNnJ1VkN3OC9IdU8wcjlRYmI5TUtxbHhOZzZvR0tFYmxjaHlqN08zNzNM?=
 =?utf-8?B?Y25Qek14SmNtaUFtb1FwL2pJa25ZT3BHU2NHZmVpZ2JPMVVkMVhaS2t2dU1z?=
 =?utf-8?B?Smd6eTR3VmJvUGUyK0IwNTRJaWJvUGttYWhZSDl4SDNjVDFtVVp0WllqamQ2?=
 =?utf-8?B?SnF5N0Q3TlNseHFQaGhkbE5ra2FxczBVa3hlZXB5alZhTVR4SDZLSldSU2JY?=
 =?utf-8?B?eXZLSFRIandxTHlZYm5ubE1YMG4vS0JSSHFGKzJsand1bHlHWEZ5TTgvYjgz?=
 =?utf-8?B?ZGVZSjlzRERJNVJ3aU90UmhDWnJGaEppOHdzRmRYUWVnZmQxTW43Q2dNelNS?=
 =?utf-8?B?TldzUWNJbThXenZVT01NN2FEVVhDeGNYcldOc3ovcmZCVXB4L3JFVk9rbjBW?=
 =?utf-8?B?WHNzSWMrMDZYSzBMTzZUdjc4MVM5amFVcHBxK0dzbkp6NitOalQ1OURRdkVm?=
 =?utf-8?B?U3AvNm9HcmtadjN6ZWZEWVNTbXFLZU13ZFhUZ0pZb2paWGtnYVVadHpKSjZ4?=
 =?utf-8?B?YlFNeHo0WGgxaGpiWUM4c2w0Tk0wM2UvR1ZFcFdCYUkwaDRVREJuY1ZOOHA2?=
 =?utf-8?B?UTJ5UWwydTZXVU1ZamhQMXNvRFVWS0lhckJCZlZNKzMxSW5Oc1RaSE1WdnBW?=
 =?utf-8?B?bytKYTcxQmJWUGFJREh0aHg2RG41YWhUN043S1UySlZnR3NhQmZGckNROHBs?=
 =?utf-8?B?UmcyS09OcFBlRnR0Yk4rVE40dnZrN0ZmUmY2ellGZzdJTVFjV3YxYWliYXh1?=
 =?utf-8?B?K2oreXo5ckhLMHlrdkRFQTJkeWFUYXZnZ0JheFVZM1RSOFVvN0lJRjVSdy80?=
 =?utf-8?B?ekJYUFljRm1pTUF6Mm9iRnNxRkZaQTNUdXhTZ0RIZE1WTjJXWDZMNEo3YmtL?=
 =?utf-8?B?djJmcjU4bHdhSk9tcHJDME9zZkpyQjdra1lTWEQ0Y3JVVXZTZjMrWmdRNG1I?=
 =?utf-8?B?SUZTamFkVG94V3NCN1RzV2NxRWoyYnBzSXFTNXh5OGZrdUlXUDRYcVlvU1VB?=
 =?utf-8?B?SEkzc3ZvbnZTK1Q2MHZVbUREY3pJLzhFVlU0ZEtxc3dtRk41ZUtoYUhFTHJo?=
 =?utf-8?B?WHFOdVgxSVFhUXdKSmlOZFRNYVZOZXREMkQ3dk1yVEk4L2FGUGx5Qk5OMC9o?=
 =?utf-8?B?K05LLzh1SFdXeXh4dklYa3dCSWVxaVVBbU95a2hWeXZkdGtUSnNxeWo3WFZx?=
 =?utf-8?B?UGVUMjBWUTY4RGY4MEtOemY4RTFFcnBjemcydVZLZm9vSm1RaHlIUmlGV2x0?=
 =?utf-8?B?dVp0dU9MNXpoaDZjMkticmF5U3FEK0YyVWcrUENvQVFzVzRZYUQzZ3MzMm0y?=
 =?utf-8?B?UHE0Q2VXNzFlRnFIY2VxQnFZQTZxdUIzTVdhV0JyeVl1bnByRnVndi9Yd0U2?=
 =?utf-8?B?QlhydEdDQW1rUmJRRW90NTBiNk5GeEs1ZHcvcWJZTE0yY2dFVjNkZU1jUjBi?=
 =?utf-8?B?ZEtlc1NJNWpUYUtmNkFFM2tlUjI0WG1kQWFpR1plcUZ5Y3VNTEEvaDVKSUwz?=
 =?utf-8?Q?IQnU4ds9H5riLqeAYv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd44c4dc-f088-4477-3fdf-08df5c554bb2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:49:12.5755 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: suMuSINQI8IUg9D4tX9X5DkFinAEXbcvcqwrpmIgF37Ixyr3hBNCQbvxE3OHoPMB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7802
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

On 12/17/26 16:29, Li Sheng wrote:
> While vm->individual_lock is dropped to lock a BO, the BO can be moved
> from the individual idle list to the needs_update list. Advancing prev
> unconditionally then skips the next BO and leaves prev pointing to a BO
> which is not locked.
> 
> Only advance prev if the BO is still the next entry on the list.
> 
> Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
> Signed-off-by: Li Sheng <wirsbf@gmail.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
> v2: keep the prev cursor and only advance it if the BO is still on the
>     idle list (Christian)
> 
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index a99c2ef14..0a2c6aa47 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -500,7 +500,8 @@ int amdgpu_vm_lock_individual(struct amdgpu_vm *vm, struct drm_exec *exec,
>  
>  			spin_lock(&vm->individual_lock);
>  		}
> -		prev = prev->next;
> +		if (prev->next == &bo_va->base.vm_status)
> +			prev = prev->next;
>  	}
>  	spin_unlock(&vm->individual_lock);
>  

