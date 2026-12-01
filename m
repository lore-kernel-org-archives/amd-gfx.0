Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10741606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 04:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sy+IZXJe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E5B210E135;
	Tue,  1 Dec 2026 04:30:37 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012006.outbound.protection.outlook.com [52.101.53.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB43E10E06C;
 Tue,  1 Dec 2026 04:30:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gXnF2J8DJUir3+I5wOdE2hfDB+oE20kxR9bYNxWjsC10TKCZML4ppK9yYLNv9BRjEfJyEATsF522gzUHZYVOgoIFWXNGJ52AII6uUqPQH4ymIufWQTI7xotXxhzSFb5bwWik6u8+v5MmWyOX2mhrYpS6j2ybUNVPYJJo3sYqs+fOwOx9SnHUwKkE34ocnKvibIY8HP9ycWVtYQRbAJdF/Lbe4Y7oacSKGVX9UZKlORJtnWS20ybHVMWupnU4pUXkCwRVXk1s0Lj2Pk9ny9DCNF+uPJY2ljj8+bRo2ToeM4DhmZytyOnEIGhpe8eL8gDGcVeIDTLqzZ6eBCcaWQy5yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4P3Q1r77AQlx/DjWTwcrK02wlgAM/n/swVlcQdgRG4E=;
 b=tjrbr+bDPwQmam4AiJUla2kXMkscNVlJFY1CqMMNLDNjk/OHKwIayYycKY1TfhGGq3GkUIMxug99W+miPrNlJtklGyROAYfMu2jHXk+QIHR2Rj5FGRdVEhqJZDvOSko5ZHV0hF57V0A7gAisQ+0b/+Z1FlIKnWFx4pDeOSdAPYcuRanDitWH6Sq+KFLb7jQdpkgsBWoc38IFyMOw3l7xhFrPN4hCT1IdyvBcnp35musW8l1rN528AG3TAeat0+m8Vh+bJ4ufHIRv1VDXH5v8MS0Q84yhKXnL9kZDAGWW8SEEuRgCkKXjajI/WSRFe/H7XAs601tH045y/W5Og39MNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4P3Q1r77AQlx/DjWTwcrK02wlgAM/n/swVlcQdgRG4E=;
 b=sy+IZXJekHrtVZq0DTVj2qvNOfWFLkKCy2+jmwmxESVyu+1mxg/05WU6LEN4Dvsq2WDhXcmZuKwcME+Sxw1eo1dUGEq1I+sLA7V+D+IBiOKoEkw3ixtSzxF6FF+Hgv1+q+hPWYmKGRvL6e7SqNjo57ZF4ei6n5pRqXY5PyMyym4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by SAWPR12MB999267.namprd12.prod.outlook.com (2603:10b6:806:55f::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 04:30:28 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 04:30:28 +0000
Message-ID: <8a6613e6-eeff-4964-9f7c-98eab0524225@amd.com>
Date: Tue, 1 Dec 2026 10:00:22 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
From: "Lazar, Lijo" <lijo.lazar@amd.com>
To: Lin Huiyi <xinghui79@qq.com>, alexander.deucher@amd.com,
 christian.koenig@amd.com
Cc: airlied@gmail.com, simona@ffwll.ch, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
References: <tencent_7705C8E3D7789A20388DCC730DA5F4616B07@qq.com>
 <0ff1ff17-c878-4102-b271-38e35a6aafe1@amd.com>
Content-Language: en-US
In-Reply-To: <0ff1ff17-c878-4102-b271-38e35a6aafe1@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0304.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:220::9) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|SAWPR12MB999267:EE_
X-MS-Office365-Filtering-Correlation-Id: 219ca45a-5d85-4ff2-68cb-08df4f63d3c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261022105027099003|261022113327099003|261021135927099003|261021130227099003|261021123027099003|261022115727099003|261026140227099003|261021121427099003|261026135527099003|261026130827099003|261028144727099003|261026121527099003|261022075727099003|261021133027099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: B0UCfaocZF100C2N+Y4WIqdhzoQqr8VMXYsyFZ8dWUKCZC+EXinkhUibNGBwg2tQCp5dvoP/PlPd4KLPkbfGO1jrdTt8LKvNrTMHywK5hZGMLDTiZ0USF1scJVjhxV5QLmFkgHHcadt0auTgudYw3RV+oIepfhX8Tm7kd7vEAHv5vQOMFd58sgXVOX8b54PncS0fMOGF20l/ybTWZ7O/0flGjiPi8+EMEgCmpIfFzS+fzCCaWP4wwU/jIuKVxNQAJuhpQNMtED3jAtVcUTQYnmXoPo48egjGNWxFrtpjp4b5Rfz35zvGiYT260+Xv6xa91eMN7mFO/ih3oo7lZqKAlfjFrBL3/MRY52bJYnSSKqSVVbgo0f07binzHa2h9vDPNN6tSQjo1Ex77CKXAOyezDE+iJuA2dYMUfV+qf59QRhKUFnmqJJUEbj+JaReS2rpl+LalRVoKlvEICzIwNlglNIDVEcHnRRrL+dxjr8u6GiNEJsgo0BkdylPtkBxBhJXrA4M+bULPTMOV/XGlKPCV27dbDYykrz9wFOb3WZ70q9yWfolVTRzeqUJaamg0b0yGcQeUhaf6vNAVoCnDsHwvXL8K3bJf4DA6B+BhOVkZw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022113327099003)(261021135927099003)(261021130227099003)(261021123027099003)(261022115727099003)(261026140227099003)(261021121427099003)(261026135527099003)(261026130827099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021133027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?STdGRE9Mdy9WcTRQcm9NNm1qYy9kTXRCLzRtZ041a3NLeE5UUzF6NDZOTzJ1?=
 =?utf-8?B?TFV5NjRLOXRlbGZsYkpFUmJPZEFlOENqUTZERGJ1R2hZNjVNVGVIUVBUU0xt?=
 =?utf-8?B?Qmd4T2ZQbHgrVkdOVXNtdjdYV3NhVlA0OFNMYm04M2pOWk1BSHlObWpEaEJs?=
 =?utf-8?B?QlVxNS96U01sUCtoRmRYQlpOVkhLa0w2TkJGWXRjQzFGWVdzOURoMnYzTHZM?=
 =?utf-8?B?anV5ekVKVW1wS0tuYk9WVk9sbG5xOWdpN2I1NzRhV3lRTW5obERQVWYycE1s?=
 =?utf-8?B?QlYzNVkvclpuVnJQNTF3Nkh4RnJ4eGpvTDJiSmFTcHhZek0yOWd2NFdNejZx?=
 =?utf-8?B?aWVscUUyOVJGUm80YlIrUUhBeGE4S1NTRHNEV1pPQ29SVENleHVwbmpxWVJt?=
 =?utf-8?B?WnBBclJUV2pDT3VyRFA4UXNKUjBUNUc1SnhvRXVGV0pDUnlON3RWTEpkdnhT?=
 =?utf-8?B?TjNpaThnVDVxVWlkU0tYY0tmelNYV2NtenBVQWkwZ2w5VTd0eHA2QXQxbmx2?=
 =?utf-8?B?bm1hTlI0QTl5TC9CWVUySG1PaXVtVHAzNHp4UjRBVE1pajJTOWdsRnRTaTln?=
 =?utf-8?B?aTNaQ0cxSXF2OFQ2NWtWc2R3OTZuUFY4ZThBeHVxR05ZcVNyY21oYnU3a2M3?=
 =?utf-8?B?NXBkWlF0cjZlMEdXMHJEa0Ztd1FsSDgvNWx5UnNYVVlrWC85Uy9PdUVtaDVo?=
 =?utf-8?B?S3ZZZHg5TXFBQ0tNK2JOVFlvUkF2SGZIdEE3bFpkbjY2VkdyekUyQnVuMTUy?=
 =?utf-8?B?RnExazAwUWJVUmM3MnB2TUJJMW1hSDZ4emFnTnNlNmxGTTVVdGhuY2RYVElw?=
 =?utf-8?B?UXBSb2xaUGJheGxKcnYyMGJubzQ5eVllVW0rQ00wSnFDOVFObEJnTVNnTFJy?=
 =?utf-8?B?ZTJCNldha3B4MDFHZlErTmxZdFc5OXdIODBvbk5xZ1FxMmNpWTg4Y0VyT3Qx?=
 =?utf-8?B?WGVkQzNPMXdvV1orZzh5MGNJRE43S2ZHYlpmZzhwL3lUWFZWUC9NV3NRWGcy?=
 =?utf-8?B?cHRtajl4UzlMZGFDWEs5Q25ObkhLSkswL08yaGErem4zNVZRc2VMcXBLQzVx?=
 =?utf-8?B?dldycHE3STlMM2hxZWFYZjJocVZyQXU2dWQzRXdGWW1rSkxXZ2F3QmN4bURv?=
 =?utf-8?B?Skl4cThqakd0Q2JFa3BnbTVHZFFPRUNia3BjQUs3cmlNNStjbC9jRWpLd0xJ?=
 =?utf-8?B?OHVONFFPOS9FZzRuV3VERXp5L1BpNENPbTdXbERxOXhyajdzMU9aSW81QitC?=
 =?utf-8?B?SlZEUUVWT1JIN0s5Q0dFZW10WlB6UDRMeHVnVzlESm9jeFg2K01ydnMrcFpq?=
 =?utf-8?B?cytCUDNGUXo1WWdPTEN0K3ZRSFVUVDBJZ2Irenh0bHdVZ0lycXgrRHBPd1Fq?=
 =?utf-8?B?bUxncndNUkRUOElmZ1h5eVppUFQ1aTViR3NuTk1TV2FOZFU5WStXMDVZZ0lU?=
 =?utf-8?B?emd6SGdtUk4vSWVGR3ZlYXk4WEVjcWpROWZPNURjamJZMnVWUGZpeGNaaHp1?=
 =?utf-8?B?SHVIT1BhSnhlMUxoK0diRUF2R1NQemJTSmptTWR2REtkWTJnRGJES0FTcGV3?=
 =?utf-8?B?VER4VVBicUJyQkdyNGFMQThSYUxYV2VNZ0pnOEk1MGVOdUFGQnlRY3U5Rktt?=
 =?utf-8?B?Q2xBckl1blZ5aDBHYUdlNW16cU9EZ0pmRGx3dEVPNzZkMjZRVVJHT2dWYVNp?=
 =?utf-8?B?QjN2SGwzeVVEU3VkRGZaQmhVa2ZUbFQxUHJYL3FxaE95WEwwSnVxUjhzV2Jr?=
 =?utf-8?B?QlBqUXFQUmQxQTBlS3lOc1MwRU1YVDUweFVsR0hNN0NlOHRxQlYveDlPTmJi?=
 =?utf-8?B?NGNvVFJDb0lvTnpmR2EvVnpXUERFb0t4WFBYbXhkTFl6TkhtTGQwNmxqMU8v?=
 =?utf-8?B?RXk5WDcvVmVMT2kwa3BtcURta2lJR0wrVUNlSHJFTFZBYXdnZE5TY1dQamJO?=
 =?utf-8?B?UWxKNVlXaEpvbHAyWmJwMDNRRzJnNUVlQ2hUVFBzMEZNdVBmTlI3SnlmbS82?=
 =?utf-8?B?MTY4Rm12NmlOZEl5MVNTMkdsZStqc1RCdVJHWWdxSEV1b0RKNm1GamxRNnRr?=
 =?utf-8?B?ZUdjWjFtZW1iUU5YT3E4Qi8wcnNLZklCTTJvVHhDUmNBbmVacHE0M0ViTmlS?=
 =?utf-8?B?YXR1dXVxRnJXR0czQWo5bmNtMHR3WjV6TUxaMHZmVnJ0Z1pGQVZZT0tGQnFl?=
 =?utf-8?B?WlE3N2Z6QVBHZy9BQVRjV1VJeVF1WVJ0NEw1N0ZOZ1RQZ2dJRnFqaWlPSHJZ?=
 =?utf-8?B?eVBpRHBEQXVyNVliUmNQd3RrRWFQdkdmUE9RWVRxMStKNThyUjNRS1JMRnBQ?=
 =?utf-8?Q?o+dEVDeHLi10bfzBK5?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 219ca45a-5d85-4ff2-68cb-08df4f63d3c4
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 04:30:28.5974 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uWTs5/JdOgv3Dn1TksiXIiEpVZEzeyxgmw91UaD4e/CbNeSDKe4igYT8XKd2W0kA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999267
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



On 01-Dec-26 9:52 AM, Lazar, Lijo wrote:
> 
> 
> On 30-Nov-26 7:44 PM, Lin Huiyi wrote:
>> [Some people who received this message don't often get email from 
>> xinghui79@qq.com. Learn why this is important at https://aka.ms/ 
>> LearnAboutSenderIdentification ]
>>
>> __check_local_vpod_integrity() collects the accelerator IDs of all local
>> GPUs that belong to the vPod into a fixed-size local_accels[] array. The
>> loop is bounded by mgpu_info.num_gpu (up to MAX_GPU_INSTANCE, i.e. 64)
>> and only filters peers by vPod membership, so every matching peer is
>> appended unconditionally:
>>
>>          local_accels[n_local_accels++] = accel_id;
>>
>> There is no check that n_local_accels stays below
>> AMDGPU_UALINK_LOCAL_ACCELS_MAX, so a pod with more local GPUs than the
>> array can hold writes past the end of a stack array. The oversized
>> count is then propagated to peer_info->n_local_accels, and the
>> downstream loops in amdgpu_ualink_is_local_accel() and
>> activate_local_vpod() walk past the end of the peer's local_accels[]
>> array as well.
>>
>> The firmware interface allows up to PSP_GFX_MAX_LOCAL_GPUS_UAL_V1 (16)
>> local GPUs per node, so fix the capacity to that value and reject a pod
>> that reports more local peers than the array can hold.
>>
>> Fixes: 0e8eb0dcea51 ("drm/amdgpu: Assign accel state based on ASP 
>> config")
>> Signed-off-by: Lin Huiyi <xinghui79@qq.com>
>> ---
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 8 +++++++-
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h | 2 +-
>>   2 files changed, 8 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_ualink.c
>> index d025b4183b..b4fac5ecab 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
>> @@ -1243,6 +1243,12 @@ static int __check_local_vpod_integrity(struct 
>> amdgpu_device *adev)
>>                                   accel_id);
>>                          return -EINVAL;
>>                  }
>> +               if (n_local_accels >= AMDGPU_UALINK_LOCAL_ACCELS_MAX) {
>> +                       dev_warn(adev->dev,
>> +                                "UALINK: integrity fail: too many 
>> local vpod peers: %u (max %u)\n",
>> +                                n_local_accels + 1, 
>> AMDGPU_UALINK_LOCAL_ACCELS_MAX);
>> +                       return -EINVAL;
>> +               }
>>                  local_accels[n_local_accels++] = accel_id;
>>          }
>>
>> @@ -1257,7 +1263,7 @@ static int __check_local_vpod_integrity(struct 
>> amdgpu_device *adev)
>>
>>                  peer_info->n_local_accels = n_local_accels;
>>                  memcpy(peer_info->local_accels, local_accels,
>> -                      sizeof(local_accels));
>> +                      n_local_accels * sizeof(*local_accels));
> 
> This is incorrect.

On a second look, this optimization is fine.

Thanks,
Lijo

> 
>>          }
>>
>>          return 0;
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_ualink.h
>> index 85c9a9634a..c8577a94a4 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h
>> @@ -34,7 +34,7 @@ struct amdgpu_device;
>>   struct amdgpu_xcp;
>>
>>   #define AMDGPU_UALINK_ACCEL_MAX 256
>> -#define AMDGPU_UALINK_LOCAL_ACCELS_MAX 8
>> +#define AMDGPU_UALINK_LOCAL_ACCELS_MAX 16
> 
> Current max of 8 is sufficient.
> 
> Thanks,
> Lijo
> 
>>   #define AMDGPU_UALINK_STATIONS_MAX 64
>>
>>   /* A vpod_id of 0 is reserved and treated as invalid/no vPod */
>> -- 
>> 2.56.1
> 

