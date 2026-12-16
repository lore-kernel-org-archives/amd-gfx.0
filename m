Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6792606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=spAeZIT2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 438261129D2;
	Wed, 16 Dec 2026 14:55:56 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013007.outbound.protection.outlook.com
 [40.107.201.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C94A21129D2
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 14:55:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oAEQ6XMFdHDwP8v9igB69SjHLOftjbHUIVuuhvDPjBlZ7KuTBJtevqWGCrTi+jODKuzqbApaq3A92Lyg65KPPCvDWGh32gj5Zw6f8FOE5YbyMsZeFXgeS2m364ZAYMFZQPNDjUuAMdFJauvHTPhA2C1gJfCb/FtcjwxbyZEdt2oEXafL+4CJdpFK34SQfhlECFYxh60ffWx+Rwm0qAw6rWMRgd0N1DFBmh6CXDZr4kaxPG8Skf53Pha0kKGp2hDYvQtboHwLG3sicvJLys1aVAM6qWWhcUeFcrLaSQjBVLVtD05gMV4anIeqtRk/Cp5Sk8PVhI2MA2kRFeZ3bB3L0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XEL4yOdw6+xMqhqKB4r7X42UEZRJ/VkEP/ByjOOmD/w=;
 b=S4r8r9oaL4k26a4TBwX2YmInvV8+wRRNn8SeEEg5tslfr9dx5tKjv+J0YiGHfGte3jmcQJDmBdxGgBoVeGk86qHb9/zGWnccoVXINOeg2UBwpmn8/Qz9TX9Z6MskBRwYOqMk84/S87OXvHFz1CNuVzJztk0YG6vlUrKZ48qk4hFQoEASDOA7unejtApHLfT3KSl1Kc6JicACXMzzxhRf8Ipt3EIOoXTd2AgeY63nYeFpgB5Wrk+uur2WO5SmiasVmc6zfbt7cBXhBMRYK1GwIrWDFkNILz2R0Z0QF9Y7LvJd2Fk3+hsPDIqKKJQhMt7sydN8lCm48emkcg28Hx4G+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XEL4yOdw6+xMqhqKB4r7X42UEZRJ/VkEP/ByjOOmD/w=;
 b=spAeZIT2QH3HYQYLVJouhdFhidUfwLOqRJIK73+PJ4FKjJnYuL5GmuS5etRJ1ddzkE177q8WVcamRLvTPzEPv9VXoc6QTE9tvVa/S7HFQIEW5vgaElMlY4nWEUbuVgAkTFm3yDFXbVPp9XureseO/41vqeHcay9evSKpMiAl2TY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by DS0PR12MB999081.namprd12.prod.outlook.com (2603:10b6:8:2ff::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 14:55:46 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:55:45 +0000
Message-ID: <c79199a1-f1a8-4dab-872a-42cd160c1b1f@amd.com>
Date: Wed, 16 Dec 2026 15:55:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/14] drm/amdgpu/userq: add a helper to signal the
 fences of a queue up to a point
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, lijo.lazar@amd.com, mnovales@amd.com
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
 <20261216081405.1981029-7-Jesse.Zhang@amd.com>
 <b3b322fc-e753-412a-b576-99894e3412fb@amd.com>
 <9b10d9b42c14218f340c15f83b3989473ff69313.camel@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <9b10d9b42c14218f340c15f83b3989473ff69313.camel@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0038.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::7) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|DS0PR12MB999081:EE_
X-MS-Office365-Filtering-Correlation-Id: 48f448e6-42fc-42ea-f701-08df5b84a943
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261026140227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: YBUBTxj4O/iudwfA+livqiMU+cSOGiRyS21L7oOH2Ofvc/8Aq/aKenpH2JEi7CBgnwV2iZps3NtHHaobKLy2bWFyzzE0JMz5Qt17mLsgHomQD2VYEDzgoBVtCsgPHDRuDvuEKLTfxxBG5Qc5f0sV7hf6VS/yC27M/pkFWaaO2V/xVTdkhUZfWJiu3bWynALryQafLcHnLHkd9VHJ3741Bqkzu2jZx1Xw2Euj8JkVafYdN1JeXG56vgU2Ldfc+YaOFOsAUyZRGi8WU4iDJQj0nc7XvNGUqJpU1ZH/AlOZ51EGGZcJPoOwIhPRnOed62MUY3CYtUvdNqsGvt0iQKZN9zNlZ+io3fjvUsdO0Gp8IXkKXJDokJ4XVAkH3peMajLo//TNQeHxF7HRLyDVIEvm9+IFSw9HLzBjXvOGRbILBzCYLKv35Qw5da8vn0jxKDyl56s/bECftTkS13c3nICg4rSTLrWCL96WS0DkPT/gN1dvokaKLnDqN1MKAKz32C/KLX8O6u2sQ2qFbFEh0lLFZVNoj24DDNSblA6Ds3aHSCZFI8ZVTZlzhjPNESWMd0iNnV77x5y1CTbmP6/JIg8EpV4DWsLXiHaJ6QNdO5gArRZ4RMht6UEO0us1AtN/cpan
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ty9RYnRDWFhIUnY0WnpJWWJ3RUVXR1pPcFRuVy92a0YzcHpqTjVJQk15enov?=
 =?utf-8?B?QmQ1OVJXcWFyTFgzNzFQT0Q5WkFsZytrbUJvR213bmRpUk9mRFB0cXYreUZu?=
 =?utf-8?B?U0tyem5EcG9PZFViWkhWNHVVT3ZLVFpVVkdFejFQVGJZdUJOSGJMREVOZ3VY?=
 =?utf-8?B?elEzSUhMT3NlL0FHeEpNam9rWnNHYStnU2RSN3hFRElCMmlxWnZWVWxaZklh?=
 =?utf-8?B?M1VTMmFsbVZWOUNMV3JBRjRqRSs2eTZ5WU5NRUVIY3lPNmxLanJyUDhiYS9I?=
 =?utf-8?B?dmVVYVNsOWcvUWQrNWlWY2owVzBCYTJ3aGlrbDRCV3BCd29ja2ZuUVZTVFNa?=
 =?utf-8?B?aURCbTNIdHVDM25XNEYzRDZJaDNqQkVMeUdteHEzMWp0eTFHMTUzM1lydnFo?=
 =?utf-8?B?ZWNMa0xXUEkyUllRZzFRWjVrRllUeWliMlBaVlVqcmdPNXptQ3BlSm1mZWlS?=
 =?utf-8?B?TnZUK2NtQ25JRWlCdXdCcW5FTFBDKzZIS0RrSDBIZklBQ1NqaytyZG90NWI0?=
 =?utf-8?B?eTk3aHJISXlGM1RoUmF0TXZJNmJEdHp6Z1ROZVRPTmhBY0toOU1CVWlDdFRx?=
 =?utf-8?B?K29MUWNTMUdiYzgwOWlrMDNEb1ZrQ3c3RU11aWMrL0hGWW5iRjZScjlXRlc5?=
 =?utf-8?B?ams4NmZIbmc5UGdMbFRFUURuYS9CNExrTTFwOFRvWTJXUXJ0Yndnc1kwaUZj?=
 =?utf-8?B?Nm4yNnFEa29CNGF0WnpHV3g0MlpyN3JLa2tISUQvUk14RWw0U3ZWYnNnbW5G?=
 =?utf-8?B?NGY3Nyt5bCtQdW9HVTQ4M1JLYVorQXVXRHlUdklNYTNDQXN4N1cweFg5akhl?=
 =?utf-8?B?bFV5a3Fja013SDg2MmVOWlNrbTJZVDV5WmxNSlpiM3JCd1RkejBMSUJ0ZklB?=
 =?utf-8?B?U3NBR0VCN0F2U09SeVNrZVE4dlVodTlwOUVabFFjUDRncmxHeXo1Mk9DdEg4?=
 =?utf-8?B?UVI1VHFRdkxrWWJUYkdpYW9CcCt4S1krQTVETC92WVU3RmZ1cEZoUkpaNjV5?=
 =?utf-8?B?Mk9PdG92Slc3amo5YUM1YWw0c1Bwc29vTFlWSjNMRlJqSWgyOTl1UG4yRC9L?=
 =?utf-8?B?QTgyNElEUEtzMHkvTGV1VlF1RXM2UkVXMXlXUGsxc3hLYW1KNU5HeHZKcDh3?=
 =?utf-8?B?UVRBRnlmM3ZHT0IzbFBLd0VCbGFvblVBTVJvQng4a2xod3NnbFhNU2x5T2t3?=
 =?utf-8?B?dmV2SVR6djU4T3VNN0NVcEY0aTZFNGlreDNrZkwrd0ducnVDMkYwWjFuakRP?=
 =?utf-8?B?WExySi9SK0pDeUYvUDR3Vzh2MkJpQnNkM2N6MjJCNVNnYlo0M1Z6TFE2ZEpl?=
 =?utf-8?B?VlBhL1RuYnhCN0tadnh4YTZBZGhhUDM0NHkrYm8xeGNTRWRSZENtaVhFTUJq?=
 =?utf-8?B?Tjh5SUN4RHN3MWF0RVNlcGxBQ3ZzNFBLSER0OEErQlkxa0pKc0NHZ3N3cmFC?=
 =?utf-8?B?NUZrcUh2SG1MU0xRZG1abVZ2L2EwOVVYRTRoNVVITnY1SmdOdTRHdkYraytD?=
 =?utf-8?B?cjRuT295VUpyaCtBSk5NblJSaWt5aG9VWWQ1NnI1djBxb1BoQVMra1Nwb2JG?=
 =?utf-8?B?Ni8wWlUvY1BSZThLb1dsenNJcFhhWS9kblR6S3p3NVNVaDlaTi9wRHhDMXAv?=
 =?utf-8?B?TjFTbGZsNDRhVGFDa2p4dnc4bWIxKzBwTFVDMnBRejZqcjV2eHc2Zi9qdGZF?=
 =?utf-8?B?T21kclo3ZmpLRzBGTzRBZHd6MTZTTXNkVDJPc1FHaHZkcGN4bG5LMUhRVXQ2?=
 =?utf-8?B?YkYxY2JJYWFHWEE4Y0xqeEYyYjJpNEtQUG5CMEZCZU5LMTBxZy96bWFZR1Z1?=
 =?utf-8?B?cFdDZEh0MUpGOHVvNXVVblZIMnBaL2MxcW05eFhOTXR1NVlzOWVYOW9iMTd0?=
 =?utf-8?B?d0hlZUdZSGJKTFo3ZWNESC9zSG1QT2pqN3AyS2I4MGdvZmtrZ3RIb1VxV2p2?=
 =?utf-8?B?cjNLSGNTMm8zRElUcWFnZU4zcGYyYUZ6VFFjaGJ1UjlwV3p2OE9IRDZ5TnpW?=
 =?utf-8?B?QnZuUnU4NFBVQjJOb0JMY3NieTVrb01ibkY5dkxpUkFCalhnVHdYczgyNk9P?=
 =?utf-8?B?Z1N5dkF5VmdMN1hUQ0dRaTFtK2tqWE9MYS9FeEZFSjFQZ3VDQ3JRcC9hUDBD?=
 =?utf-8?B?U0FmQVN4ZExyY3pWajdhTlhBRGdyaktWUnM1TXRKYmVGdnBiWGVoNzlDcytw?=
 =?utf-8?B?ck92WjhhaG1XUGFxVkZOeWZWeDN3dzFNMEM2UkVLV2F3UU5nSklDL2tYM1lZ?=
 =?utf-8?B?Q0lyaWFub1lmazJJS3I3SlRnZWhIOTNWMitrdUlxR3k1aFI5MFpteXNrbllp?=
 =?utf-8?Q?Be3TeqSvR6vfsppkz6?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48f448e6-42fc-42ea-f701-08df5b84a943
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:55:45.0141 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vHg52R63YuZDEuM/kqrD48s8ESaq6jlTL6N5ueZbnSzEUlSeQf4SUPTjcLLhA2SE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999081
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 14:58, Timur Kristóf wrote:
> On Wed, 2026-12-16 at 13:22 +0100, Christian König wrote:
>> On 12/16/26 09:13, Jesse Zhang wrote:
>>> The fence value of a user queue is the write pointer of the queue
>>> when
>>> the work was submitted.
>>> amdgpu_userq_fence_driver_force_completion()
>>> signals all the fences of a queue, as after a reset that dropped
>>> all its
>>> work.
>>>
>>> Add amdgpu_userq_fence_driver_force_completion_with_seqno(), which
>>> only
>>> signals the fences of the work up to a write pointer, with an
>>> error, for
>>> a reset that drops only part of the work of a queue: the work
>>> submitted
>>> after that write pointer still runs.
>>
>> No work on an userqueue should ever run after a reset has canceled
>> previous work.
>>
>> If userspace wants to keep using an userqueue it needs to create a
>> new one.
> 
> That should be mentioned in the documentation here:
> https://docs.kernel.org/gpu/amdgpu/userq.html

Yeah that is a really good point, we need to better document uAPI reset behavior in general I think.

We have had the same approach for kernel queue contexts as well, so I would say we just keep the uAPI consistent unless somebody comes up with a total killer argument why it needs to be different.

Regards,
Christian.

> 
>>
>> So clear NAK to that patch here.
>>
>> Regards,
>> Christian.
>>
>>>
>>> Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
>>> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
>>> ---
>>>  .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.c   | 31
>>> +++++++++++++++++++
>>>  .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.h   |  2 ++
>>>  2 files changed, 33 insertions(+)
>>>
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
>>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
>>> index dd976a50e053..d20dce32168b 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
>>> @@ -460,6 +460,37 @@
>>> amdgpu_userq_fence_driver_force_completion(struct
>>> amdgpu_usermode_queue *userq)
>>>  	}
>>>  }
>>>  
>>> +/*
>>> + * Signal the fences of @userq with a seqno up to @seqno with -
>>> ECANCELED, eg.
>>> + * when a reset dropped the work that would have signaled them.
>>> + */
>>> +void
>>> +amdgpu_userq_fence_driver_force_completion_with_seqno(struct
>>> amdgpu_usermode_queue *userq,
>>> +						      u64 seqno)
>>> +{
>>> +	struct amdgpu_userq_fence_driver *fence_drv = userq-
>>>> fence_drv;
>>> +	struct amdgpu_userq_fence *fence;
>>> +	unsigned long flags;
>>> +
>>> +	if (!fence_drv)
>>> +		return;
>>> +
>>> +	spin_lock_irqsave(&fence_drv->fence_list_lock, flags);
>>> +	list_for_each_entry(fence, &fence_drv->fences, link) {
>>> +		if (fence->base.seqno > seqno)
>>> +			break;
>>> +		spin_lock(dma_fence_spinlock(&fence->base));
>>> +		if (!dma_fence_is_signaled_locked(&fence->base))
>>> +			dma_fence_set_error(&fence->base, -
>>> ECANCELED);
>>> +		spin_unlock(dma_fence_spinlock(&fence->base));
>>> +	}
>>> +	if (amdgpu_userq_fence_read(fence_drv) < seqno)
>>> +		amdgpu_userq_fence_write(fence_drv, seqno);
>>> +	spin_unlock_irqrestore(&fence_drv->fence_list_lock,
>>> flags);
>>> +
>>> +	amdgpu_userq_fence_driver_process(fence_drv);
>>> +}
>>> +
>>>  int amdgpu_userq_signal_ioctl(struct drm_device *dev, void *data,
>>>  			      struct drm_file *filp)
>>>  {
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
>>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
>>> index 0bd51616cef1..0407c8c2575f 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
>>> @@ -65,6 +65,8 @@ int amdgpu_userq_fence_driver_alloc(struct
>>> amdgpu_device *adev,
>>>  void amdgpu_userq_fence_driver_free(struct amdgpu_usermode_queue
>>> *userq);
>>>  int amdgpu_userq_fence_driver_process(struct
>>> amdgpu_userq_fence_driver *fence_drv);
>>>  void amdgpu_userq_fence_driver_force_completion(struct
>>> amdgpu_usermode_queue *userq);
>>> +void amdgpu_userq_fence_driver_force_completion_with_seqno(struct
>>> amdgpu_usermode_queue *userq,
>>> +							   u64
>>> seqno);
>>>  void amdgpu_userq_fence_driver_destroy(struct kref *ref);
>>>  int amdgpu_userq_signal_ioctl(struct drm_device *dev, void *data,
>>>  			      struct drm_file *filp);

