Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A85606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X0bHl4od
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A265113451;
	Thu, 17 Dec 2026 22:35:43 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013033.outbound.protection.outlook.com
 [40.93.201.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D135F113451
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:35:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xpQFH4nxT/SPzKofo0QnsRpmFhdomjCcYyvRixgY/YzPZZRuOkeFfmMceOeDLLP8tqabgETLgeQbxmauI1iYK4swlBqqUvUu2iUN3I+WvBg9CAzh1Mg9jhzmPjmoNABoHh+dNdJwt2JtF1TynPoy0SpGpu9lwtXBKpUE/1pAXboJXc2He0TiS4QoDurE+gG/mDB0tPq26qGnBuWnfmVgNLRHeWpZRnGlooj6PhgTJeFFc6yi72RuB7ZKFFysnFs6B605wcYDmkpqyeq3SwnOr18Im2eAz7e4W6hIadeDWiXy/qOwSTOOPMWRUCpfwedYtYLJRM1EzQHRPguGyccjmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n7NSRhxy9c3+B1gxBPMfHAeqV4TzDFNEO5FFHXLK4h4=;
 b=mwTaCNj3aEZUyUD8LVCuwxZfcolsrshdoWqk9OtX2u9gspXaXiWDOW8Sm5C2W2xpXXxhFxZbcBjBSzNa4+8afnG33EtL+OD6Oy4imbHliogqj+pwzulNvUrQf4ufoD9tY8zAvp7f1X1NTlyz/8qmQDzKhyRQLcUuyvgAEQn8dx+8vE6+1in4xs9XK2p1OJu1lmVufO9QVrmQ4n1CrlorasTE3zY0uxFsMAKPdkYEFp6yIpU1kC+IiD1u3WOkryVsewChcx7tylqf8y/PaJdSs0XEEX4E8Nmjp4hatLyeRCqXMzgz8FSYlh8ITwrhbPAorTyhWBiOWAjMvtWixG0d6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n7NSRhxy9c3+B1gxBPMfHAeqV4TzDFNEO5FFHXLK4h4=;
 b=X0bHl4od2UY5QtMiGfbVFq0w7iQp3SHcvp7z4ME56pQ5IFAcgAv8vl3Ohn6Pwn8SLdCEcoJAKKcaBv6yn6tMbZdSuon4VzTuYyV6W5FS1tqs7whux3EHZtmyuwC72mrHFTTz1WmAeRFfIHpwR//LSNNgnIGRKd2GX+XUTrsMJRc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB8558.namprd12.prod.outlook.com (2603:10b6:8:187::22)
 by DM6PR12MB4235.namprd12.prod.outlook.com (2603:10b6:5:220::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 22:35:35 +0000
Received: from DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422]) by DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:35:35 +0000
Message-ID: <7bae97d0-76ee-40c0-8004-3bdd28e6f296@amd.com>
Date: Thu, 17 Dec 2026 17:35:34 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/3] drm/amdkfd: allocate the CWSR buffer in contiguous
 CPU visible VRAM
To: Philip Yang <yangp@amd.com>, James Zhu <James.Zhu@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, philip.yang@amd.com,
 Harish.Kasiviswanathan@amd.com, vladimir.indic@amd.com, Heng.Zhou@amd.com,
 Felix.Kuehling@amd.com
References: <20261216152906.417388-1-James.Zhu@amd.com>
 <20261216152906.417388-3-James.Zhu@amd.com>
 <8e3905f4-bae0-454d-a52e-45db148d0caa@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <8e3905f4-bae0-454d-a52e-45db148d0caa@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0241.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10f::11) To DM4PR12MB8558.namprd12.prod.outlook.com
 (2603:10b6:8:187::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB8558:EE_|DM6PR12MB4235:EE_
X-MS-Office365-Filtering-Correlation-Id: 6358e733-7436-409c-6a50-08df5c8e1154
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|56012099006|4143699003|11063799006|18002099003|22082099003|261028144727099003|261009223027099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: s5aRzSc8CGpGfnvArzVJZyTvY6Gr8s4QqvMmGmPtqLnWb8bC+50c7YeRkTwDE523QqCHkv2xOJaO+KLO6yHHsO9Qu+80kJRVBbzyUvLkq/S5nIO231HKTcSX/DPYSRKwRiOjnoLY47OxIijCbPLGOLDSLfeUT+jMxAGqVOzjrEgQs6rjLhNYt3epNqhT233CbbtD3IdeLvEWQPZ/TUgKvRns8MY/r/CV+dqM9ICHKDSnmZrJxBwd2kYXs4Nh0RXqxIRRAEGXBvxK0KkwaWfqyIDN8fvIEK4KVMb60LI5ebBcyd7HSuhk/kEw0FNd2lddxvTeTsv++r/LnKNoZ+o8gszQfO5/QyS8PB7E3HfT3sgHqHe916/FWAEP8+CCOurCErTyI9HA4u31laxUqzvlwYrDypdAUIOCs9ezV88uUDqwVtBMop01kUhSZWGA9yruo44CIa92BmrbDmLL+doEzQ/owUXb9F0p7KOzcJpIpbXIJaqpq4ncms4DWWW7xCJGKZ2A1lvGvvGwkwzuCvSPccqhrNF7DnZ6dRWtBB/PMmB0iX0Cm6UwWGl2lQv5s1rj9hfPefsmBi/S1OhEn+XFa532t7XsgrugEkHv3CZznfv44F89Dn0BNUemzGCETj0YqXy2kN/dp3qjvkjcS2DJV6RJx5qvR536icrEpfvnLzY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB8558.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261028144727099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eHozRmgvNXo3RFJUY2k2Y3d2T2ZJRnpoQXJsNWtFc0Zrek8xNUM0Q2ZzRjF6?=
 =?utf-8?B?R2J5cnJYUkpLYU9xc0todHRGd0RadTV6NGJ6T01EaklUYUtpc2lQTWk4eURy?=
 =?utf-8?B?WGNEYUF3Wk0wQjBBN0YrUUtSZ1lMZ21vV0ZYUTBwOExEaUd6WW5CZmlqRG5u?=
 =?utf-8?B?SHV4bnl5c3N5d2orUks3ZUpSTGFGWFdLb21YNFpDYUcvTmZObGZMWHJtWGxy?=
 =?utf-8?B?N0FFT0ZXNTBIU1l3TzU5NmJrQVNVNTVuNHVDVUZEL0R2czd0M25UZEJCMmpU?=
 =?utf-8?B?NmwxWXFiZUNlcnJ5MnNUY3BocG8vRFB4bURhRElCNEdMMm5nOUVRZ21QNXBY?=
 =?utf-8?B?RFpOZ1A2KytZcFhXVldzOFJzWUV3aWg2VWRiT0QvcXl6RXpXUWlITEJhZi85?=
 =?utf-8?B?L0RIbVZ6UHZsNHdMQ0xCQjdmcC8wMDB4b3M3TERNRnZOVTZJanZXejF2eVgw?=
 =?utf-8?B?SjJDYXFjK2Mrc3R3OEVCT2ZLY2N1ZHVyVWpzSTZLb3g3MWt1OGhWSDJBdkEx?=
 =?utf-8?B?MGs1bE9rYVZHaXExUlFKQlRBOUVzTjI4T3JsRHU2SlpJR1ZKK0tFVS9zODUr?=
 =?utf-8?B?SlNEL1kwQUtoR1BSTitEeVU3cS8wS1daUFdZai85cWR5b293RnpDTEVWaEpi?=
 =?utf-8?B?cUJWai9jWHFwRlo0KzVkRFNZaCsvTTJpWFZWQXY2MUE1WDNsRHJYeTR3dkF6?=
 =?utf-8?B?NjlkTHdNUjR2OFVkQmFUU01lWnNUbkVSazl6bDhCb2EvcVVtWG9NdlVCaGhC?=
 =?utf-8?B?OVI2emZScmhTY3NSbTQyMjVRK0JlTnpLU1Z0SzVGcFpoSVl5aWJRVGNmbXo1?=
 =?utf-8?B?OVMwbGJVc2Y0TXRjeTRmbWRLTDZ1OUlGUTJnR0kzdVhSTEl0elFOL3VKNm1x?=
 =?utf-8?B?YVhIWlZ4eTB6b0svYnBRODM1ektldkR1cGU0TXN0NzhnRlBQY3N0VU1wbmtG?=
 =?utf-8?B?UEdnZ0FDN1YrZSsrbUxIc0dCU1ZkNFkyUDZId0NkNld0UWFUUlFOckpsUWth?=
 =?utf-8?B?WjV2c2xyZFE0VHpkQ1ArN1VaRmhFOWlYbVBjenhjYWF3Y1ZkdnlSUFB3N3NH?=
 =?utf-8?B?YzJnbUFTcjFIU1FHdldycWUrc3JscnovSDlRcU9WalVmVmNkYTVjRi84ZDg0?=
 =?utf-8?B?UHc1T1pLSm1ZMEtRdVZ1QlYzQzhaNTJYaHRXYmpjQkdKSXlYMUc0SHcvWXZj?=
 =?utf-8?B?WXdmZmlzWXdXdSt4Ui9qNkwvNDR0bTFJL3gybmJkQko2Y2gwRGV4bzBxVFV5?=
 =?utf-8?B?MFNmM3F1c2dvcGdxYUx4WEg4aEJ6SUxLRTlwejAxb1dMWit3M08rR2FqaVFM?=
 =?utf-8?B?Y3RiNFB6MWVSVkRzK0F2RjliaWVIWXVLRkZKWGI3YitUdERmOUFOWVRUY3Jt?=
 =?utf-8?B?ajF2Rnl5MS9RcHdIQzZlUGVTOGcxSm9pVUJFOC9GcHhNK2VvKzQrN3NXUk1U?=
 =?utf-8?B?cnNmZzh2MWo5UFFCZTBuQUovelM2TEdFWnM3eVpGK3lnQzE3TlhPSUVUYTNJ?=
 =?utf-8?B?N1NTOFNwdTBnOGdiMThJakdDVlFRWnM2ODdHUzBIOWNzMERvZ0RwT1lTeW9t?=
 =?utf-8?B?RXVZa3FpYml6Q1hWS3FKZnd4MTczSUNEbUd1cXZQRk9tWWhDQXNpRXRwRmpE?=
 =?utf-8?B?UDdXckJDYm5nbzlYS1pIMm5oTUgxTUYvc1ExMGVIL1ZCcVlEd2t1NEN4N0xv?=
 =?utf-8?B?Wm1mSGExMkFDVHFBSHFJZDI2Q1UxQXF2amFSdG9SV254UzlNTklTVmFyb2Jw?=
 =?utf-8?B?c2V2WmJ2VjF2QlVtSFQrY3BQZXZVTU5wQUlmMm5YeTRxYjJzNXhMTGxQNmpX?=
 =?utf-8?B?MkJFeERJelFWQStBQVdmNndWZkhJckhqQzFXNnFRdXpOU2U2VzBIeW1DcTdR?=
 =?utf-8?B?MGJMQ1N3bWhPZTU3RDBkMzcyNU5vZVlublJWdjZ1SGFqV3QwbHJQWTFxZnJK?=
 =?utf-8?B?Y0xiSUw3eGxYUVZxN1JWUmdJYWd5ZkdJUUZkSTVKRVQ5UVBMYkc0b0g3WFlx?=
 =?utf-8?B?WXFsbmhVMldiQXlXNGhZQjRZU2k2WllrMjE2L0Z4SEpnSk0yaCtMT0dIMFVq?=
 =?utf-8?B?UzB3Nis2NGNXSStwQ0tCZ0xTdEpoRTZXTGJ6RjJSeSsydE9COHJRTkZ2SEZz?=
 =?utf-8?B?OXhHOWhwaktGQkdrWUx4TkloNGhvSkFYMFprWTZIYU9kNUxHODVVcDlMZTFv?=
 =?utf-8?B?UFArWlhXQitpVTNBSlB3bWoxaHBtMmxPTGtWT3dGQ21uTmE1dFJZMzFUWjhT?=
 =?utf-8?B?MlN0K2pYODBFMU03MUNvUTIyRFhpeWpxNm5TcHpTaWdDeGo5UjNTTzBiSHFX?=
 =?utf-8?Q?pOpYIhh6sLseF9Nqve?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6358e733-7436-409c-6a50-08df5c8e1154
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB8558.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:35:35.7218 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZjImz4uGJqsdYDFizR8d7oHukJKyVk+hCLB6XwjjnMJUyBP9P8dZTo0Z6TP1W/ed
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4235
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

Thanks!

James

On 2026-12-17 11:50, Philip Yang wrote:
>
>
> On 2026-12-16 10:29, James Zhu wrote:
>> kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
>> VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
>> visible the buffer is placed outside of the visible part and the GPU
>> mapping is set up for that location. amdgpu_bo_pin(), called to map the
>> buffer into the kernel, then moves it into visible VRAM, and the process
>> has to be evicted and restored to fix up the GPU mapping.
>>
>> The kernel also maps the buffer linearly from its first block through
>> the BAR. When VRAM is too fragmented for one 8 KB block the VRAM manager
>> splits the buffer into two separate pages, and the mapping then covers an
>> unrelated page: the trap handler can be written over other VRAM, and one
>> page of the buffer is never initialized.
>>
>> The kernel always writes this buffer, so ask for CPU visible and
>> contiguous VRAM from the start. For a device BO the VRAM manager still
>> falls back to separate pages when no contiguous range is free, but
>> amdgpu_bo_pin(), which runs before the kernel mapping is made, then moves
>> the buffer to a contiguous range, evicting other buffers if needed, or
>> fails.
>>
>> v2: new patch (sashiko-bot)
>> v6: also ask for a contiguous buffer, without a fallback to system
>>      memory, squashed from v5 3/4 (Philip Yang)
>>
>> Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
>> Signed-off-by: James Zhu<James.Zhu@amd.com>
>> ---
>>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 10 ++++++++++
>>   1 file changed, 10 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> index 0e41b9f566d6..ed0d840d2a7f 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> @@ -1677,6 +1677,16 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>>   	else
>>   		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
>>   
>> +	/*
>> +	 * The kernel writes this buffer through a mapping that is linear from
>> +	 * its first block. Ask for CPU visible VRAM, or pinning it for the
>> +	 * kernel mapping moves it after the GPU mapping was set up, and for a
>> +	 * contiguous buffer, the pin makes it contiguous if VRAM is fragmented.
>> +	 */
>> +	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM)
>> +		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
>> +			 KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
>> +
> I suggest removing the additional if statement and setting all three 
> flags together in the existing VRAM allocation branch. The explanatory 
> comment can be moved above the existing conditional.
>
>         flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM |
>              KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
>              KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
>
> with this fixed, this patch is
>
> Reviewed-by: Philip Yang <philip.yang@amd.com>
>
>>   	/* Allocate CWSR TBA/TMA buffers */
>>   	ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>>   				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);
>
