Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3397606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5PCIecJA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E2D110E3AD;
	Wed, 16 Dec 2026 12:59:00 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012010.outbound.protection.outlook.com
 [40.107.200.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33AEE10E3AD
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:58:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WbisyBJgZGfEqEaYeP9DG0Ed34FeCevxD89rWXVc3CAfYbfp9m2wDt2sTxoG0mLqrDG6b0rjR5jAO18qSWphp6XmK2yiDH1Wb8lqrx4jp836lu2Kk+aS5uIU422kyWnjGpfsGb8ZbGQN856P+d9XAA23EYanxSFAuylXGLdgq5xS5BG2sdPsUPprHFi4qdz6vddxbGnIDgCVBsUhO5mjLwqwoRE3XhEv8H2xTWEjxw5E3Z8c4klUa7TM9/i+BjbqFYFpCAA+25PIt69lK15/Z6eI66T9ho874d3b2VH60CCrDhzmkqcu4WrYU8zEZn9W4vznIqAkXEqFazuBItkYjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RuoxWDJ79wWadBIJXPijjPZHz9OVCkLI6HxZv+yoJeA=;
 b=k+KIBPozIqmFPOcz4/r8K2TL8LijIJdFrCbYqFxzVuFv4eCioBm9doM5VhbFZ+qNw++qyMPjUeKYTkvK2AmVgONTq9+kbPqTnelXUmXVS/YTfiMuOuRflpzIk1yZ6QyxGhWh4qQwxCspULh8F+SlcJ5c4/pVkNXkpn+SNcGHutj6MXjzDTe+PIjA/bqqIy6aGmsLhmtiWJ/B19EuVKWrOrnqT6OoYSS+W/u5QRdSnTF/Jnsci/8qMRCcxrJA6emUlKXMXQ6d1rRbBBPSAll2btNyJA/1pd6gWwBiPdW/QuRweKsSbHjCZqcGJ+kchWg/Q5dI6UNB6vFtyyXhRRnBDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RuoxWDJ79wWadBIJXPijjPZHz9OVCkLI6HxZv+yoJeA=;
 b=5PCIecJAAchR+UEpFHdzzr5S5ife6FzHxm+jU3emoJFnRLA0HVLSS7/UZ68gLFLFXGZ81fFUBzv1AmF74cyxFaxwieL69fnU3U2SsKMMHOQakP57tGWzUOYQZlgoj112dJrCE64lRiVHk4Q+/6LV3ioplw9D82Fy0mzWYCgJhk0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ0PR12MB7082.namprd12.prod.outlook.com (2603:10b6:a03:4ae::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 12:58:47 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 12:58:47 +0000
Message-ID: <feaaee00-65b2-41ee-b821-a7d85009fb62@amd.com>
Date: Wed, 16 Dec 2026 13:58:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: add a reschedule point to the HMM range walk
To: YuanShang <YuanShang.Mao@amd.com>
Cc: felix.kuehling@amd.com, Milan.Milicevic@amd.com, Nikola.Prica@amd.com,
 alexander.deucher@amd.com, amd-gfx@lists.freedesktop.org, yuansmao@amd.com
References: <db8855d3-7eb6-4a14-90f9-9a9b4861fd22@amd.com>
 <20261216104143.1230458-1-YuanShang.Mao@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216104143.1230458-1-YuanShang.Mao@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN2PR12CA0019.namprd12.prod.outlook.com
 (2603:10b6:208:a8::24) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ0PR12MB7082:EE_
X-MS-Office365-Filtering-Correlation-Id: ee42164f-bea5-4356-4492-08df5b7452b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|56012099006|4143699003|18002099003|22082099003|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: WbuIUU2n/DfF5tfKihZXtuRbp2W2+iHYePs1e0rbTdRAcmASaj/0XU0lNKYsLhvhNuk2cC0RafV7KmU8rZJ+09A9NjunzsZ234DL2XGqH8v71NXV8I9QXLEl7C0BqzLYAkEcEbslap1m0rRowDsz3ZcKuR/0QpiXykHNTdu3uvo7OQ/0iYSZTUY5eWM7SilGEMLS29L2CFLSN/yTAOMOSKKAYJsg3sk3+y98rOG9YCN+Jaro4PnJFqFqQ1OO4fpG39OUhrCVn3ziVvw9QdkleFUH72uYdMdHMjmWYEVYiryGAc4cs5bVpPW+iUkCx1iLGVe1B/AkQtyKO+Zr5KaDQ/vmM07G2C0VDFYK4fmWw2Q3AO2CfC2hEyVPyoY6Qy3yd51xKrgDJs1z/ySdjDmGCLl8AvwIwOoKbFDhEtbM8ZhmJUSUbWCS3Npq1y/Xsx+2/9js/KAQeizmw60JlktQ/hmbdBuOEJXuDvsmQwFMuZcGT2ERkBjPBtaQMCBAt/F1dTti4b33r1WcAredWQaGi86fOZc7U9V5pyMR2UBFFvx0XtghDcPk5IDxUwegrJkvqaf/Pi/cCuTTePwOg5Bpg/WVONrDudTWrV7PqznXW21EBf+jUVjF4apAErT8VUlg
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MTRYMnNaTVU0Mmd4d2VJME42SlRSa2tkbjFjZnV4ajFrYWtib05zbTR1Ris3?=
 =?utf-8?B?bm10L1RIaEtJUWRUWTdoeU5iS3E5V3k5d2MzQXdIcUlTbTgxYkRxb29GMi9a?=
 =?utf-8?B?b0hwaW1iYXBWZlZnSUdaUEpsUmx5RHhZVjhoZFdkbkRiZkNwYnVGRDZGV0Ft?=
 =?utf-8?B?RXh6TVJYektOakpMU2YzZkY3eTloYlhNK0pnMmxaR29RSkh6RHFDNzNYb01N?=
 =?utf-8?B?Zms2OVM0eW1DNG5LaHJxak1UTzVtb25KUDhyeHU3Q09RMlJXVTFVdnJTRXZV?=
 =?utf-8?B?ZDR5SHd6OVViYjk1bWZPRWo5TWdUUmQwbE9DZzR1a2JYOC94SFJSOERTcmJG?=
 =?utf-8?B?MS9hSzZ5Q1hwSHhCZm80WXRYaDhEMzNWVjNjbXA3Q2VtYnEwYUxXaVZQcDJr?=
 =?utf-8?B?WUxmaDBldG12YVkzVCt6UHZUeWZHVEpEMGs1Um1rSFF6OTNLelkwMmo4Rjlz?=
 =?utf-8?B?ZE95akduaTZvR2cxdkloMHlCQVhRc213OExmRWRNYzZsZTRxZGhLM3hIdUYy?=
 =?utf-8?B?R0FpL3ZnaUUrY2VMZXkrU0psaDluL203WVVKZXUxTXRpZWpTRmxGRFY0ZzQr?=
 =?utf-8?B?bDg0eHZvaU11RENvSkxxUEFwNnZaT0RYL1lHMFMwSityc3ZiRERrQW9MQmRJ?=
 =?utf-8?B?dHpJdkZITzJtS2pCeGdDK1llSGFoUHM4aHRiZTFqcnora2RUZHdvV29EVDU0?=
 =?utf-8?B?ZWNSM3kwNjQ1eUM2T2xjZ01EdEl2MmYyVFI0cDdLQm9mcDBOdjdMSTRBTzZh?=
 =?utf-8?B?RkEvMmhXNVQwdWt0SUhIK3poSkRXMnA0WG1KSk1YUkIzNHQ1bUhPTVBvYk9M?=
 =?utf-8?B?eDRVNkh3d2lhYTJXZ2ZDb05USlhqbUcwNzZXU2lONC9nbWRkaEJMUDkydFdO?=
 =?utf-8?B?RWdVdC9UQWwreHdOVjJKeVAyVHJ2WTdKMnBSUUdXb0tMbjlVM3RwKzZUREJX?=
 =?utf-8?B?dzB6Y0Y1cExWTktvZE1nZHZCY3U3eGUyaHYrZjFjemFpbWhwcnRMUWl1VnJz?=
 =?utf-8?B?MHNBL1BPMmEveWRNc1k0UTBISTdiZVdydVE1bjlYQ1RscTVVSWFIZnZ6ZEp1?=
 =?utf-8?B?RlFzd054WUd4enNmZC9oR3k5ZkR1WEYyU05kbFMvdGZmZlJKcFIzeFQ3UCt3?=
 =?utf-8?B?c1JwV2Y3TSsxRFM3Vm9VSlArL1lqNEJBRnB0eWhZbkJxMVVPcS9IWm0wd1FW?=
 =?utf-8?B?cUtvOGpaeXdWQTJTU2pCMUN0S20xUDRZZndjR1pGeUJQbFVIUXJLRm1PSU9C?=
 =?utf-8?B?emY0NnZMUmttL25zZmdBcjVKbHVZSHgwa1JBQzdBbkVVV1FIUElYUzRYOVhB?=
 =?utf-8?B?MUxSenlMdjl6UkVpN0trdm8wcTVlbmVCZ3pKMC9BaTloMFRjbURjR1ZWVDNZ?=
 =?utf-8?B?aStSTm5ncmxyRjEzamJ3aEovK3NNRks3aURpZW10VVZsUkpNQW1BNzhScXFS?=
 =?utf-8?B?UnFHVHdlc1l0NG9DRkdhd2Qxd1JOQ3BPRmtJZEMzcUtsSTVPTXJIbWs0RUVB?=
 =?utf-8?B?dy9yWHdiMnRjUXlqZDRzNzVUWVdpekZyeEVWYVpwWXdOMEJCb2RaTVVPTHJV?=
 =?utf-8?B?TzdqYXVSVUpiY2hQck53bWJuNTVMRkZ3S0l6NEtkZXNuaUMydlp5WWs1SG1m?=
 =?utf-8?B?VDd1b3F3eG8wZ2xnUEM1b3ZuWlpiOU0yK3BxUXlTMGN5UGN3NWM4S1MyRVNv?=
 =?utf-8?B?ZGNvei9lSWRIYVdDT25RdDRZQ3M1VHBsUDc0KzVCMnNuYzJVUGFJdjE1YU95?=
 =?utf-8?B?S1czNmo1UWpVY3RQSnNJbmduOEU5Z0UxRDg4eEN5WlVieDVRRVpLbnhoWUZD?=
 =?utf-8?B?ZU1HK3orYjlGdEFydHh0ZjllWE5FenlnL1ZONjArM3RJOXhJNERoUHhRcDJI?=
 =?utf-8?B?N0x1YllEa1JORFdLVmxIOXZMbWY3WG9ONUFrYUlSZC8xcHptUXVCR09TTTFD?=
 =?utf-8?B?NGZJemJwRVJZOERmaFVtN0VqMWRwU1lIUkgxM25UZkd4d0wwaGpzbVYvWlNT?=
 =?utf-8?B?ZnRVZHJBNEhhdEtuWTVSVEhwMlRzM1AxVWZZS2QvY1ViemxPdVhDaE1OOUNH?=
 =?utf-8?B?bXdESGpzNGdaakxoaStiUjVRMVpReHZzR3h5WW5oalo1eXgyckswRG04ZFkz?=
 =?utf-8?B?UE90SG5BN0s1TDJGRlVhVkJ6RTVlQ0NzTjg1T1MxRWI4Q0ZQeG11NndzT241?=
 =?utf-8?B?eWxYWHk5aTJJd3BreVpLYjN6cVBSV1lzSXRhMVhFSEprMUQ4U2RuV1JjTGd2?=
 =?utf-8?B?YTBCd1ZBYlJMZjhCZFF3dlVib2c4OGUrL01ObWlFRkRPV2NpRVJyUzY2QkRO?=
 =?utf-8?Q?RcecwVJF8qkqJq88Sw?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee42164f-bea5-4356-4492-08df5b7452b2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:58:47.3022 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GRxgqzfKFZ6gDY/Z0MC2dGESpPZPca0ptha5MRo7yOGf3bU507hP1RTW3i0GtvnB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7082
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 11:41, YuanShang wrote:
>> Again clear NAK, I have rejected that multiple times now!
>>
>> KFD needs an upper limit on the userptr size, working around the issues
>> like this here is illegal and can crash badly.
>>
>> Who is pushing for this change now?
> 
> Nobody is pushing it - I hit this call trace while testing and posted
> straight to the list, unaware of the history.

Good, at least not another customer who is abusing that function :)

AMD has an internal ticket where that is tracked and we had a few meetings/calls on that topic.

So far we didn't discussed any of that on the public lists.

> This rejection is the only one I had seen. I have since found the 2023
> thread on James Zhu's "make an improvement on amdgpu_hmm_range_get_pages",
> where v1 proposed exactly this (schedule() -> cond_resched()):
> 
>   https://www.mail-archive.com/amd-gfx@lists.freedesktop.org/msg100776.html
>   https://www.mail-archive.com/amd-gfx@lists.freedesktop.org/msg100857.html
> 
> Your objection there was that cond_resched() is usually a no-op. Felix
> pointed at docs.kernel.org/RCU/stallwarn.html, which still recommends it
> for this today. We observed the call trace on Azure Linux 3.0, which runs
> with PREEMPT_DYNAMIC set to none - there cond_resched() is enabled, not a
> no-op.
> 
> Even with an upper limit in KFD - say 1GiB, matching what GEM_USERPTR got
> in 988145d55c9c - the walk still takes a while: we observed a 2 GiB chunk
> taking ~0.97s, so 1 GiB would be ~0.45s with no reschedule point. No
> watchdog warning at that size, but still a long time to hold a CPU.
> 
> So after reading the history I still don't understand why a reschedule
> point can't be added here.

A HMM range fault is an opportunistically approach to gather pages from the CPU page tables and convert them into DMA addresses for the GPU to use.

You basically have a sequence number which tells you if the DMA addresses are still valid or not until you are able to grab a lock preventing CPU page table modifications and if that fails you restart the process from the beginning.

Adding a schedule(), cond_resched() or similar makes the approach even less likely to succeed than it already is.

So what you try to do here is very counter productive. Instead we actually wanted to use preempt_disable() so that the kernel doesn't scheduled your process away in between acquiring the DMA addresses and using them.

We definitely need to add some kind of sane limit to the userptr size and/or even limit the amount of userptr mappings you can have for the whole process.

Regards,
Christian.

> 
> Regards,
> YuanShang

