Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE8D606A32C
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ms01YTLf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB1AF11298B;
	Thu,  3 Dec 2026 14:53:08 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012022.outbound.protection.outlook.com [52.101.48.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2D8D112969
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 14:53:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BNq9Mhzyp73tbIzmatDZq2tO0qcPM3T3uBxQnspITZb7VOgxZuOsX4viHfFjlPUOvpN9W8ObP0/hJLbkeqTh2p+8PrUq4FkDPXmj5XhVodKrlYThHsrYTqWuhyM0BPF94UtJgshp8IReVPrm4djLxGdNJQ4DVNMTosRayYY4YrzSaRMKQw+R1t6U6OYhZTgNO9dtkJexk230Ec/3X4EMzhjJpSxzs4ob1hWEg4g/686/T7f898baCB6qEuDHl7Qcy+V0fFWz06J0/kcK8qbnIzwroF8x+BD2exsSiZ7VgH0iO5zuWn1Znlc/2iijZqQLKNqWrUeFp5lbIZoLe7e6Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JHCUzf4D+l/LsqHfe9A2y0dttKAFb8CFarDQN7KRsAc=;
 b=qfpx/NZHEnh2TJbfP1Rwo4N3WpxHUk13XpbFxxw7xIOqq7pNHiuJdV5KIW3RRMIo1dSV8MsZQe8IDL+NiPgEwltfy0oKJcXD/VMAxIwe8N25s1SsglKXbk1Js5Ziy8hntwvMMb67RjvTZ1GPe3n+jZXIwM37Mnquy9rYa2jw902/kvqUpYYZngpz1NlchVrekdxhrBDxMhsnUf+I4c7qTYX/WgokTDKVGR2RG5pHlDMGpQT7/oEsxg2LJKbGD5M5roeniOou+2Wy1B6Sl+lGQiCTv0hP5UMA608L+qQHOpF8NboHZ5kGmC+ldHKvRmOYjmG05K8FGlEgeK5Kz3gL/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JHCUzf4D+l/LsqHfe9A2y0dttKAFb8CFarDQN7KRsAc=;
 b=Ms01YTLftXADRYquPo87FqMra58ZqNLkbkSUVFYj1HA/ant1ec+JxSyNSWviaL303yVP8RJCGdh6CLsjY921r5v5wnk614K7N8d28ibiPgZYzsOpWdMI40si6P05nErP88Gv6nwD+Co6vK59ZJS2ZhYKXnXtSEkkGNxC9rIVgKo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MW5PR12MB5684.namprd12.prod.outlook.com (2603:10b6:303:1a1::21)
 by SN7PR12MB6909.namprd12.prod.outlook.com (2603:10b6:806:263::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:52:57 +0000
Received: from MW5PR12MB5684.namprd12.prod.outlook.com
 ([fe80::f0a2:a7d9:42a8:ace6]) by MW5PR12MB5684.namprd12.prod.outlook.com
 ([fe80::f0a2:a7d9:42a8:ace6%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:52:57 +0000
Message-ID: <097cd478-c62a-44a4-9a78-61ac0c808281@amd.com>
Date: Thu, 3 Dec 2026 15:52:52 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: switch vm->tlb_seq to dma_fence_chain
 handling v4
To: phasta@kernel.org, Chong.Li@amd.com, timur.kristof@gmail.com
Cc: amd-gfx@lists.freedesktop.org
References: <20261202154329.9182-1-christian.koenig@amd.com>
 <89ecac3282f4f196dbce86e895b9a7137458edae.camel@mailbox.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <89ecac3282f4f196dbce86e895b9a7137458edae.camel@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BN1PR14CA0026.namprd14.prod.outlook.com
 (2603:10b6:408:e3::31) To MW5PR12MB5684.namprd12.prod.outlook.com
 (2603:10b6:303:1a1::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW5PR12MB5684:EE_|SN7PR12MB6909:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d4ed775-b98e-48ed-62a4-08df514d1dc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: j4OROPx98SecjvaMdkg6tk3padrhQfwQMjDjJ8JQgRx1s0P1RXJbxN8SI/n8NEzKQG12+UcKzYbnyWXjYpzABgVxk9BdHCUOoyj5+NlBpyrmU586kyxdUdWrqkRK4qsNAE5yUgZ7ClmpJ5Cg6UXPRWGLfLCVYbhIp2i3MTJrZFU3GoprZuIZgjvPgNCjQCvkHEatTH86MGYzZZ338dRbAu0wGNxi+TKbo3XYUDD9RJKfzn81Z5P3+GJO7zAHUS2udLRqwUIADxI2JQ6gQeQRveBQA5/7Y5ZR0nszPviL4enEXsH60V8Rlx4nKq/dd8Qj29bMIkp5KCx3DewhS4MDUy00c+v/PuWXk1YJiYGWDj0xlh5ECQdFUS6g5YOHmDq2LYjmBCoJtkXM9Uiqv+NZ2nhwPp5LbwuPUBm5e0Bfwb2QH0sxvD8GkG+DEFc9bM+8tClaVrL38RDxtY6oGXfLooK+5HPnLQk9XLX1scYFxfndTt0gR6Td3BkwOZst4PRoJwcJfr6A5GPfibdqazNqnyYEWE7bhh1dwZV6nKRFseDRmmfymBnrLXg/FjdvMsIfBGmCZzzQk603NFkL2slMg+GUVAz4ovx7e8bJF9pxxlrDgmxf8RgQZd/bj+YAim1J5QIk2qso+8w+bO4mosOWZ3fawefnF3+dNxzFFDN6Cp4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW5PR12MB5684.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MEYyWWxZYlRiSUt3aWJUSk1VNjBEbXVyNlJmUTBWVTFjMnV4aEpqK0w5TlZy?=
 =?utf-8?B?bGgrdzVXVHQvSjJpcXA2YTdRZ2VvSS8ydDNrOGdmemxPYkhKRzBEZ0RGVkhq?=
 =?utf-8?B?M0UrWDFpRDhSOFpHYisxZ0lPOSt4ck9heXAwak5EUTBOckpleTBZVGIwR2o4?=
 =?utf-8?B?c1V6SzMrOGtDSmZnTndiYlZaVkxGRVQ3Wk1Lb3dENGU4WklhTzlUQkd5V29j?=
 =?utf-8?B?dFR0bmdBSGtTVlVpSVFiTU5OMU1uTjFLQzhyWDBwYWNHL1lrd2ZVTzUxaDk5?=
 =?utf-8?B?bVpqRkZTdFlFb0RscmFpdTRSTXJKUU83dHN6dnNsMzNVK3p2dm9PVGgrQ3Vt?=
 =?utf-8?B?S0tEa0RiWHhWbnMxK3k1ZStSNzd4d1JxNy9uOXFocXV5TCtvYlQ2R0FIaHZZ?=
 =?utf-8?B?Vkx3TGpHbEZTclA1YUFlMTdGcERWaFZuaHIranFTL3RPZW5ieGtkZ3g5ZU95?=
 =?utf-8?B?MUszdDN5WWMzSktpcTY3WG5PQm51MUFGRTJFL3RZbkRGc0hOQ2RUeXQ1cGtH?=
 =?utf-8?B?Um1CWk9FU3VUL01LVUZOTWdFZDVlcmp5WHFMYXVhdUZWL0N2N2NoTFJTaDN3?=
 =?utf-8?B?TE1DL1ZPOHBHQ2cvZmVMU3hoeVpTNVJQK3UwTWIyalQrUDR5UjQvei9kS3lt?=
 =?utf-8?B?OFJFUU9PU2JaaUh5UDlMNWRFa09rYm0zc0lYSlN5Z2F2UDRDRnV0cEs0b2Vn?=
 =?utf-8?B?SGJVMlU4bkdtVlFLME4yMXFoSmMzQlB3UHpPQ3ErRDYyNUhiK3RIVjlBcjZH?=
 =?utf-8?B?WEZieXFaemtkUkpleVFFdjA5elFVMzhpVjl6aFRUMFhBSG1EdzhsZzFMVGw4?=
 =?utf-8?B?K2VwZ1crZ2IzSVZ5NmJXZkFUa2tOZkRaRGpSbUNaa1lvRytrczNFcGg1MW8y?=
 =?utf-8?B?aERJYndDRnVvMzJ1MW0xV3Y2NjdvaEh0VGh0UmptQ1RxTDFOdkk2RjRQOWY4?=
 =?utf-8?B?TXI5YkcyS21IQlBUd01NY1lIbFNkT1MyWkpSbWhYcHNWVVlPQ3Rwc2VQOWZ1?=
 =?utf-8?B?ZDNYUkF0c0N4OWt5VHpCTXlFcklJaHhBU05jWFJEMHBab25sT3BxSVd2NHN4?=
 =?utf-8?B?ZzR5MXNheTJxWW1rUkd4Ukwza0xNQXdJR2crR3kzb3MrSlpyb2dQcllveUgx?=
 =?utf-8?B?TmhVTmpmUExWTjZyZkp3N0QwbU5pUmdMdnlLMmNHQlpWZ1M0TmtjeitnWkU5?=
 =?utf-8?B?WmdrT2ZES2Q5bVVEU3JYT2ZqTmdxSXp3OHhwNVlrcStrVFNHTnFLN1FqbGZy?=
 =?utf-8?B?NDUwM1V4Y0Jtc1hqWEg4d0JYSU5wcjRGeVJsc0tjMWtGM3B1QTRiQU5zcmJ3?=
 =?utf-8?B?MFoyN2t2YW9jaitFQVlqT05VSGRnNEk4NEoxUnNPWEVwV3QxY0V4Q2hQekFp?=
 =?utf-8?B?UitiUWh3L2NibmcxYkdRRGo0djYyVTRoQ2w1ZUtHVGk3cTRJUVAxc0hBL05n?=
 =?utf-8?B?YVlZNkNGRXRGelNrYUtzZ2dKeFpCd21BaHFyMXJ1MG44U2liSzQvNGZyMU96?=
 =?utf-8?B?MTRMbWhIS2htZStBU1gwSnZ5S3Z6ekwvZTEvdlJ3YU1DeW1sYTB5Ukt0K2Ju?=
 =?utf-8?B?SC82MCtMbkpZUjh3ajJ2SkpsR0p5Y0RncXRTcWJkYXVWYks2clQwdC84OTRz?=
 =?utf-8?B?YU5GSVZmYnV6cVVPb0tpUFdmNktLaE4xYVpFblRNcnVlRzhhanVTN0N2VjhX?=
 =?utf-8?B?S05BOWhVR1pBTlBKaWRQNDR4MWs4UWRoZUpFRXZLejdrMmpQeHFaZmFFRHVz?=
 =?utf-8?B?RkIvZHhpaEliZDg3cS9VOVIwUEJEcTJJcWlHOXZnK1FidW0ySW1WY0xuSTh5?=
 =?utf-8?B?ZWdoZjlTVDk1S3JjM1pCK2lQSks3c0M4N0thTmlvY0lueHdCVmhzVXNESG1Y?=
 =?utf-8?B?ZkxYUk4wek5ZTytFSmgvY2ZkR2RkQ2VmRUFyYTJxOHRCYmJlZUFKV2NoMSs1?=
 =?utf-8?B?VHVLYzF3eGJxWGpyMDBFOVBzVUt0UU1ZbjZGb2tvMUxSZk5oR0JFWU9xd3do?=
 =?utf-8?B?bkVVMnFLeVF6ZTJodFRWZzRVKzFabTFjbXhNMTFYQW9kRGFtR0MxSXVKS0xI?=
 =?utf-8?B?ckxsa2ZQUUkwSk5iUDR3Y04vS25UOTdyVlVrNUUzV3NpWHBMWVBvbjFQd29w?=
 =?utf-8?B?ZGplL0JyeEo0ZnRZcFNQb3dUQjkwS3NBUlhqZVVEd2NXMnlNQmhTRkhQZGZY?=
 =?utf-8?B?TU9OMU12U3Y4c0FjWlR3d3VKMlN1Wms1cS8wckh5NUVuSVFKcmo1OXNkbFZP?=
 =?utf-8?B?L1VEeWU5Y1dYSUxicU9xWWF5K1FMd0pETjBkTmZrWkdLb3FReE1jZndvcUw5?=
 =?utf-8?Q?fjnd8ScwmZZ3GZr0Sg?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d4ed775-b98e-48ed-62a4-08df514d1dc5
X-MS-Exchange-CrossTenant-AuthSource: MW5PR12MB5684.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:52:56.9566 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lB66HnxrkuUQgHkhnNsnt9Q0K0JvL8q3lCFNFJLUpXww8ynv/DWM9uDVNyrGsXRf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6909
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 10:30, Philipp Stanner wrote:
> On Wed, 2026-12-02 at 16:43 +0100, Christian König wrote:
>> The vm->tlb_seq handling for per VMID based TLB invalidation was always
>> rather fragile and relied on grabbing the dma_fence spinlock to make sure
>> that callbacks executed in the right order. Otherwise it could happen that
>> different callbacks raced with each other (e.g. callback 1 starting
>> worker while callback 2 incremented the sequence which is read by
>> worker).
>>
>> Alan now pointed out that even this doesn't work correctly because
>> different PTDE/PTE updates might use different locks and their signaling
>> is not necessarily in the same order and on the same GPU.
>>
>> Ditch the whole approach and drop the callback, instead use a
>> dma_fence_chain to track all PDE/PTE updates and just iterate over them
>> to get the last completed one when asked. Also make sure that PDE updates
>> use the same path as PTE updates for consistency.
> 
> Yo Christian,
> 
> So "use the last completed one when asked" is the mechanism that
> replaces the lock-cycle on the fence lock. So in other words, you now
> use multiple fences instead of multiple callbacks, correct?

Correct yes. Multiple callbacks are replaced with multiple fence chain nodes.

Since fence chain nodes are self-containing and can be asked for the last signaled sequence it becomes trivial to figure out which SDMA job is completed and which isn't.

>> +uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm)
>> +{
>> +	struct dma_fence *fence;
>> +	u64 tlb_seq = 0;
>> +
>> +	rcu_read_lock();
>> +	fence = dma_fence_get_rcu_safe(&vm->last_seq_flush);
>> +	rcu_read_unlock();
> 
> btw, since we recently talked about this, why can't amdgpu_vm hold its
> own reference to that fence? Whoever sets vm->last_seq_flush() could
> increment the refcount, and who clears it could decrement it, no?

This is actually the classic RCU usage you mentioned multiple times.

The amdgpu_vm component holds a reference to the fence and that reference is replaced while holding the critical lock.

But on the read side I can't grab the critical lock because of potential lock inversion, so instead the read lock is grabbed and then we grab a local reference to the current installed fence.

This way we have a chain node which can't go away and we can look what the last signaled sequence is in the whole chain.

>>  	dma_fence_init64(&f->base, &amdgpu_tlb_fence_ops, &f->lock,
>> -			 vm->tlb_fence_context, atomic64_read(&vm->tlb_seq));
>> +			 vm->tlb_fence_context, vm->tlb_seq);
> 
> What branch is this based on? I recently removed dma_fence_init64(), so
> it doesn't exist in drm-misc-next anymore.

Yeah I noted that as well. That is based on amd-staging-drm-next, Alex will probably resolve the merge conflicts before upstreaming.

Regards,
Christian.

> 
> 
> P.

