Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3463D606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fP3ayzuN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAEF610FC3C;
	Tue,  1 Dec 2026 19:04:17 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012057.outbound.protection.outlook.com
 [40.93.195.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06E7C10FC36
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:04:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j8r83q38SwCtU7NRtJEg5UYZLW3aGUGGJuKiN9OFxvAYnpBWA98i06aIhYsJzeBW72UBE4mdu3gBFGaGJaG5pI1FAAjHB4rgc3AoVliH4R+xcn6f1HtbgdZyelvkyKDPkEFvyFc/Db4ZkgK8K/Xgw1Ebfjvvf7B4Y0mAbITQmM+grAAPFLLq9K2B7a3CK9aQQYqMQSHbsJCBcaYtiwwhUJG03O3rXQSOa9WN7U14OS/WiO73VcrWXZ/KQxWKHvhrKaXUhlY1jwfCj5VgKUEmeqFWvajbqmZrUsicVjbzNAGrONxnRRMKUMl8V0tEH5epTW7vWsMb1u/LIVjkyfiVIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/eTzoV+gOdlO/TUqcSrVJqcCETVGGRts4n6fSjDKb5A=;
 b=Gqbp0AvuIxtWUvNWod/Q8hIA4A+6Te1LURInoEDRJ6NHhAZlOwNHSVAlTGIjhGzP5OA3eRaJkfnlLNWVJwm6kt/CZXbNU8qZCzno89dyAG4Dr5Xh1bhOd4ocGcAxJskrtv0ucOIm6dJ0mr+m0lPBPIz1bgYWKIdBA/0eOvVMZyboC1EYDuXElixfvnbQy+BosNAW0g00ozf8SK3jE3fmle+53hgOTXnsyJp8FNIw99QtOS9RzBHTeIaN+dGmyd5tqUzcwhQ+mxe4C9bhlRkYRFn+X81ubs4hriza51c7B1JzZdC1USA9zPc5c0izVhnbPnDMph7XyB8lAi3+VRK4JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/eTzoV+gOdlO/TUqcSrVJqcCETVGGRts4n6fSjDKb5A=;
 b=fP3ayzuNk62I6W0acwja1eAI4i8XvE3Qc24KzApJWqid7/RwSAeKKf5J0+6VDYA0ieOAJRqkMbAjo9p6buw7RoKq396/DRgOa3JKKSZxmAe3UjzOxBsvKfzng2TZnoqbeZfo/OBh80/jcF2P/Jt7zb2/Sxo01SBHFNl9KTIWe3E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by IA1PR12MB6458.namprd12.prod.outlook.com (2603:10b6:208:3aa::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:04:06 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 19:04:06 +0000
Message-ID: <6e6abe45-b6d6-4647-8de2-3401800c5f30@amd.com>
Date: Tue, 1 Dec 2026 14:04:02 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: add in-place userptr write access upgrade
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Junhua Shen <Junhua.Shen@amd.com>, amd-gfx@lists.freedesktop.org,
 Philip Yang <Philip.Yang@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Cc: Chris Freehill <Chris.Freehill@amd.com>,
 Kent Russell <Kent.Russell@amd.com>, Maneesh Gupta <Maneesh.Gupta@amd.com>,
 Denny Iriawan <Denny.Iriawan@amd.com>, David Yat Sin <David.YatSin@amd.com>,
 Huang Rui <ray.huang@amd.com>, Jenny Liu <Jenny-Jing.Liu@amd.com>,
 Zhu Lingshan <lingshan.zhu@amd.com>, Honglei Huang <honglei1.huang@amd.com>,
 Yiru Ma <yiru.ma@amd.com>
References: <20261201112332.44784-1-Junhua.Shen@amd.com>
 <98d1d9f9-7e34-4d53-b419-7ef534093d1c@amd.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <98d1d9f9-7e34-4d53-b419-7ef534093d1c@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT3PR01CA0139.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:83::31) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|IA1PR12MB6458:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bbc1227-e908-4aba-49e4-08df4fddde91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|4143699003|18002099003|6133799003|261009221227099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|3023799007|22082099003|261022075727099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: k7bvwyGJF3WF0ty6MygIiB0uJ2K3lIpFINGj+rKZLGBxzF6a8VoBUfjUBTbln3orhGN8pfUWh3kHV1lynB2X3LgikhaZEETYm/ouK6ZqNpur1L5wg52GmmOYrnkqs7Sgbv1KJrozKb1ly1NvCzLwXjRArZGGr/WKtUjq5ojQCyJytMNMQD1lTe41P/Yo2AL1LNiOu/kZjaxbbI6+E7xGnMIqqaxQmzPjliQTvQyxCIBFBKm9wZ2ofqMnGZOLcZqpnik1bpz9NTBjPI6Mtg0iMbKARaRrIYoEoqOhJwU3LvJher1DJyHJ3A9ALpD7itxdeoJQcOWKds4njJ82pbW/XlcfWfmg+cFfP8gmlwjVZ70qp2/hcMnd05nNE8oDQVoSshWNabGrePXvtYUKJ181RzvWEE4YPD3d2FhzVFHGy79o6ILWu4xZda3J/rUH9ZSt+SD/5A2wt/tBWwq6BPaYimJOiMJ+zb9BHySgK/HwoLjodGBqE3uTSZld8wEyS2C172AuSsl9Hk0KoE4mmk4w6tGFSmSqJzg0WN8gPtq+uy1BUBLXZDnyhqzE2x0Ge8JrJb2ythHO3U2bC67WKfQVyGNZMEYopUdgaXi+4STLzDCZlxc31GCSaLIUl7g2lnas
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(4143699003)(18002099003)(6133799003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(3023799007)(22082099003)(261022075727099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFI2d2ZVZ09TUldNSUQ5eFBFcU5GM0hpckozdTF4NitaNG1GRFFvdi9ucFpT?=
 =?utf-8?B?bHJkM2RpcU54WkdoTGlJQWtJOVc2TTZZU0hxVCt0Zi9jY09uOC9VUTFuSXhY?=
 =?utf-8?B?d08xVkUyaTk0RFdhc2c0VkcrdDlERk9MNER0UEhGZERWMjB4azc0citudXUz?=
 =?utf-8?B?YTdTeTZnWEtQM0ZOSHQyR096cHhPbVY1dm5FNFNFSlRnejZWQUNObk5nenZU?=
 =?utf-8?B?UnMwNDFQY2J2YUJDN1FyYUErd0liSkdUZ1VMUGk4bW5ZSHlISzE0UjZZbVVm?=
 =?utf-8?B?dmFNVGJYTHEzQmRhQ0lrZDNPWkx5VmlhdC84SzVPL21yZXFHelVMMWtEQXlo?=
 =?utf-8?B?Z3VGUm83ekhEeGpFa1kwTXFOei9jdUlpalhHWXJpendwL3QyZy9INlZSVWdY?=
 =?utf-8?B?c09zRTZJbWtUYmZ0R0J5UXN2aUtwaWpHS1ptK09acVFiTFRqQ2VURnFnUTJ6?=
 =?utf-8?B?U0QvSWtLdEhUR0NUWmJCM2ZkNFJwc2ZQcGdCU3V5WE1CTmk3cmZ1aHFoMGNv?=
 =?utf-8?B?YktpKzNubUpGL1hTRkVzZzE0OHNnWXZaMU04MHBPdVZ2ZlhETXlIRDUwQkVJ?=
 =?utf-8?B?QW5IUnQyWlBVRkl2WnlNMlowMFU3WTR4R044ZW9GZHY1MEZDT0NSMHl4bFNk?=
 =?utf-8?B?dVJyVlhFVDBUQ2JtVXVWUFdRanNoNGlOQ3I4Rlhld0hXMWdHcFBUV045TW9U?=
 =?utf-8?B?NzJ2SHVsWXdIMWdpZGZhazRIYUovSGJJek8zdmR1aGVoT1NSbGgxNzJRVVFI?=
 =?utf-8?B?NU1PNG9sdGlwTUJKQ2dVZzZuSTBWRHlvSHZyTUh2RXNXZXR6OU5zeUlSdW1w?=
 =?utf-8?B?bk0yckZpYTErNmVFRDFFdzR5VzJMTmNlZEZ0OFRLd3QvYitRSzhvZGtGV04x?=
 =?utf-8?B?ejFiQ3oyd0VyZExIT1h0V2pXakxRMU1SNnFwaEUzYlNhbjZ1SVROc1pkdkhQ?=
 =?utf-8?B?Q0F0QkZsWmd2QmY0cUtDSGZmVWZxWVVoQ1lsbnptbG52UFZKTXpLRkVEVzE5?=
 =?utf-8?B?OXBTY1Z2RWpDSVE3WXZDS3Q0RWozRzU4NVdmZThESk5yUDNkRjJYWnczUC9s?=
 =?utf-8?B?MlZkOHBBYlFIWm5KNHVkcWxWRWhYR0Mza0lqd3p1SWVXbXdsb0N4ejlRZEtj?=
 =?utf-8?B?UnUvSXVJN0lFNFF1ZzV5ZDRRNzlXZDFtdU9WYUVEZXBSaFNvZGZVdVY5R1BH?=
 =?utf-8?B?UlBxblUvZ0hVSUVLdGE5cC9kT3dkU29xWHNZb0dMRDYwUy8vY2pmalJMcDR3?=
 =?utf-8?B?NzBJVWszelVoai9YNzVZZ2lUNmN2U2JMUzF0ZklkK1c4aXJHUlN6anpPVWsx?=
 =?utf-8?B?MVRobU5IVm9TMzlJc2hsQ29mTjNZS3hneVFwL3o2NnRESHNJd3JlL1BNY1M1?=
 =?utf-8?B?SVVTaFR6eVowd0VRVXhpQXlsRm5STE1Wb3Vnd1pMQWJkK25ZWE1KWUYzVytn?=
 =?utf-8?B?dnpjTzA2UWtOa2JRd1BKOUh0aWE3UFhPeWRwL3hHcG13MzdhTUxUcllEbElS?=
 =?utf-8?B?MlM3V1UrVDZNRE1QcTNTVlU0NE1oUmZXWDhUSDRBS1p6UGcwUUdOK01Raml5?=
 =?utf-8?B?SDhscHlPMGE4S01YK3ZEdHFCVnlZeFNPcWhidUhNN0x4RjhDTTNvOXA3SnhG?=
 =?utf-8?B?ZGt6RHZmS2M2V1hCUCswQkg4Q3R4c3ExOHVPSm9GTXhKQWxCSzRrZ3M2Uk9M?=
 =?utf-8?B?S2FuVVFpVkVmWUhsbERwTy9pZkJweldkWHprbWlNbG1hbFp1WW95bVgvem5K?=
 =?utf-8?B?YktXalNoWTBuTzJORis5anRnZXlqSzZRRWN4VGtJTERldWk0M3RySnFabGpO?=
 =?utf-8?B?UHVWVmpkczNtSTZ6M0ZTL3lZZHFlYVpnNU5SUXJpWnhldDlmVjExb0FlTkky?=
 =?utf-8?B?dXhrZlBpWDNBL2JmVFdUUWEwU1NwZUYyRVJQaFBxZ1RrTmkxS3pQVHpudFFS?=
 =?utf-8?B?THhGc2FSaS9hV1grMjVvVG9xRTNXWElLTzA0YkpnMXU3TFJCMkdMVmpIaXoy?=
 =?utf-8?B?QWkzbC9iUjQxOHJWVktISnc4dnUxeHFWQ0ptWEw3Wm0vME5CbFBDWTJublo3?=
 =?utf-8?B?TTlHbEtxVHFsTlIzNGlyczBIT0hBNUFEVUJLTjRodjRxdDc0YTdYaExFVUxy?=
 =?utf-8?B?QjBCbGpRcDZkOE1lUTV5elNldkRIQTdaSTNxdjhLbnJ4b2NsMXR4S1NCTjIv?=
 =?utf-8?B?ZVE4aSsyRUNta2pqYVMxc2hXdGZESUlRM0dxWWM4Z1h3RjBhaldwNGYwWUVS?=
 =?utf-8?B?MzlKbGxFYzg1UGZFclJ5TjRycVVEdlFiUVF6TVhndUt1UTEyT0NSNURtR3Jl?=
 =?utf-8?B?M2syUDNIQkRpeVJZSXhlVlVhMHQrQkJTcWVTdzk2M2ovWHhpcVh4QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bbc1227-e908-4aba-49e4-08df4fddde91
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:04:05.6012 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jybX6rNJSrezg2Ycmh/8tiJVbxARLy88EB4pUXwDz4fK8ghJLW3KsRqBkEdDjirMjCEk6I1znzIhlEH6LDQyNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6458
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026-12-01 09:16, Christian König wrote:
> On 12/1/26 12:23, Junhua Shen wrote:
>> Userptr BOs can be registered read-only so that pinning host memory for
>> device access does not request write permission, which would, for
>> example, break the copy-on-write sharing of a private file mapping.
>> When the same host range later needs write access, the only option today
>> is to unregister and re-register it, which recreates the BO and can move
>> its GPU virtual address.
>>
>> Add AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE to upgrade an existing read-only
>> userptr BO to read/write in place, without changing its VA or recreating
>> the BO. On failure the BO keeps its original read-only state.
> Yeah that is clearly not somethign we can do.
>
>> Signed-off-by: Junhua Shen <Junhua.Shen@amd.com>
>> ---
>> Background:
>> In ROCm rocm-systems PR #15545 [1], the runtime changes host-to-device
>> source pins from writable to read-only. Previously, those writable pins
>> requested write permission even though the device only reads the buffer.
>> On a MAP_PRIVATE file mapping, e.g. mmapped model weights, this breaks
>> copy-on-write: every page is copied into anonymous memory, and for
>> userptr the resulting MMU notifier evicts the process queues, repeatedly
>> during a single model load.
>>
>> These read-only pins will be made internally by the runtime and avoid
>> the COW copies, their memory overhead and the resulting queue evictions.
>> However, the same host range can concurrently be registered writable by
>> another user, such as hipHostRegister() or a device-to-host staging pin.
> That is an illegal operation and needs to be rejected somehow.
>
>> User space shares one BO per range and reference-counts it. With SVM, a
>> writable request just clears GPU_RO on the existing range. With
>> userptr, the read-only BO can only be freed and re-allocated, which
>> recreates the BO and can move its GPU VA while other registrants still
>> use it, so user space has to fail the writable request. This ioctl lets
>> userptr behave like SVM.
> That this doesn't work is perfectly intentional behavior, mappings must be made either readonly or read/write but not mixed by the application.
>
> I think we rather need to fix the SVM side to return an error when a read-only range is made read-write without unmapping it in between.

AFAICT this has nothing to do with SVM. This is about the legacy userptr 
API. ROCr shouldn't even use this on GPU+kernel combinations that 
support SVM. Therefore I strongly suspect that this kind of hack isn't 
needed in the upstream driver in the first place.


>
> So clear NAK from my side to this approach here.

I agree.

Regards,
   Felix


>
> Regards,
> Christian.
>
>> This builds on the read-only userptr registration series:
>> https://lore.kernel.org/all/20261117042051.768201-1-Junhua.Shen@amd.com/
>> Without it no KFD userptr is registered read-only and this ioctl is a no-op.
>>
>> Upgrade flow:
>> - Reject non-writable or unmapped VMAs up front, before touching queues.
>> - Evict the process queues, unmap the BO on every GPU where it is mapped,
>>    sync, flush TLBs and drop peer DMA mappings (still DMA_TO_DEVICE).
>> - Re-fault the pages for write, unbind the old read-only GTT binding and
>>    rebind with DMA_BIDIRECTIONAL, then publish WRITABLE and refresh the
>>    cached attachment PTE flags.
>> - Remap on the same GPUs, sync, flush TLBs and restore the queues.
>> On any failure the BO keeps its read-only state and its original mappings
>> are restored. -EAGAIN is propagated and retried by libhsakmt.
>>
>> User space and tests (ROCm rocm-systems [1]):
>> - libhsakmt: use the ioctl when a read-only registered range is
>>    re-registered writable (fmm.c).
>> - kfdtest: KFDMemoryTest.MemoryRegisterReadOnly and
>>    MemoryRegisterUserPtrUpgrade{,Unmapped,ProtReadFail,CowZeroPage,
>>    RemapAfterUnmap,ActiveQueue,MultiGPU}.
>>
>> [1] https://github.com/ROCm/rocm-systems/pull/15545
>>
>> Tested on gfx1151 (single GPU): all of the above pass with HSA_USE_SVM=0;
>> MultiGPU is skipped on single-GPU systems, so the multi-GPU path has not
>> been exercised on hardware.
>>
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   3 +
>>   .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 200 ++++++++++++++++++
>>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      | 130 ++++++++++++
>>   include/uapi/linux/kfd_ioctl.h                |  17 +-
>>   4 files changed, 348 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
>> index 74dc307e5140..f1b899c18505 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
>> @@ -337,6 +337,9 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(struct amdgpu_device *adev,
>>   					  struct kgd_mem *mem, void *drm_priv);
>>   int amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(
>>   		struct amdgpu_device *adev, struct kgd_mem *mem, void *drm_priv);
>> +int amdgpu_amdkfd_gpuvm_check_userptr_writable(struct kgd_mem *mem);
>> +int amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(struct amdgpu_device *adev,
>> +						 struct kgd_mem *mem);
>>   int amdgpu_amdkfd_gpuvm_dmaunmap_mem(struct kgd_mem *mem, void *drm_priv);
>>   int amdgpu_amdkfd_gpuvm_sync_memory(
>>   		struct amdgpu_device *adev, struct kgd_mem *mem, bool intr);
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>> index 342a7cefaacd..51de1ba19d60 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
>> @@ -1937,6 +1937,206 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
>>   	return ret;
>>   }
>>   
>> +/**
>> + * amdgpu_amdkfd_gpuvm_check_userptr_writable - Fast pre-check that all VMAs
>> + * backing a userptr BO are currently mapped and writable.
>> + * @mem: KFD userptr BO to check
>> + *
>> + * Allows callers to reject non-writable (e.g. PROT_READ) or unmapped ranges
>> + * before evicting user queues and tearing down GPU mappings.
>> + *
>> + * Return: 0 if the whole range is writable, -EPERM if a VMA is not writable,
>> + * -EFAULT if part of the range is unmapped, or another negative error code.
>> + */
>> +int amdgpu_amdkfd_gpuvm_check_userptr_writable(struct kgd_mem *mem)
>> +{
>> +	struct amdgpu_bo *bo = mem->bo;
>> +	struct vm_area_struct *vma;
>> +	struct mm_struct *mm;
>> +	unsigned long start, end, addr;
>> +	u64 user_addr = 0;
>> +	int ret;
>> +
>> +	if (!bo || !amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>> +		return -EINVAL;
>> +
>> +	ret = amdgpu_ttm_tt_get_userptr(&bo->tbo, &user_addr);
>> +	if (ret)
>> +		return ret;
>> +
>> +	mm = bo->notifier.mm;
>> +	if (unlikely(!mm))
>> +		return -EFAULT;
>> +
>> +	if (!mmget_not_zero(mm))
>> +		return -ESRCH;
>> +
>> +	start = user_addr;
>> +	if (check_add_overflow(start,
>> +			       (unsigned long)bo->tbo.ttm->num_pages << PAGE_SHIFT,
>> +			       &end)) {
>> +		mmput(mm);
>> +		return -EFAULT;
>> +	}
>> +
>> +	mmap_read_lock(mm);
>> +	addr = start;
>> +	do {
>> +		vma = vma_lookup(mm, addr);
>> +		if (!vma) {
>> +			ret = -EFAULT;
>> +			break;
>> +		}
>> +		if (!(vma->vm_flags & VM_WRITE)) {
>> +			ret = -EPERM;
>> +			break;
>> +		}
>> +		addr = min(end, vma->vm_end);
>> +	} while (addr < end);
>> +	mmap_read_unlock(mm);
>> +	mmput(mm);
>> +
>> +	return ret;
>> +}
>> +
>> +/**
>> + * amdgpu_amdkfd_gpuvm_upgrade_userptr_writable - In-place read-only -> read/write
>> + * upgrade of a userptr BO.
>> + * @adev: amdgpu device
>> + * @mem: KFD BO to upgrade (must be an unmapped userptr BO)
>> + *
>> + * Caller must have quiesced user queues, unmapped and DMA-unmapped all GPU
>> + * mappings of @mem, and will remap them after this returns. On failure, the
>> + * BO's read-only state is preserved so the caller can restore the original
>> + * read-only mappings.
>> + *
>> + * Return: 0 on success or if the BO is already writable, negative error code
>> + * on failure.
>> + */
>> +int amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(struct amdgpu_device *adev,
>> +						 struct kgd_mem *mem)
>> +{
>> +	struct amdkfd_process_info *process_info = mem->process_info;
>> +	struct amdgpu_bo *bo = mem->bo;
>> +	struct ttm_operation_ctx ctx = {
>> +		.interruptible = false,
>> +		.no_wait_gpu = false,
>> +	};
>> +	struct kfd_mem_attachment *entry;
>> +	struct amdgpu_hmm_range *range;
>> +	u64 user_addr = 0;
>> +	bool unbound = false;
>> +	int ret = 0;
>> +
>> +	if (!bo || !amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
>> +		return -EINVAL;
>> +
>> +	/* Already writable: nothing to do. */
>> +	if (!amdgpu_ttm_tt_is_readonly(bo->tbo.ttm))
>> +		return 0;
>> +
>> +	ret = amdgpu_ttm_tt_get_userptr(&bo->tbo, &user_addr);
>> +	if (ret)
>> +		return ret;
>> +
>> +	mutex_lock(&process_info->lock);
>> +
>> +	/* Clear the read-only flag and re-fault the user pages for write
>> +	 * before touching the BO's placement, so a failure (e.g. -EPERM on a
>> +	 * PROT_READ VMA or -EFAULT) leaves the existing read-only BO intact.
>> +	 */
>> +	ret = amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr, 0);
>> +	if (ret)
>> +		goto out_unlock;
>> +
>> +	range = amdgpu_hmm_range_alloc(NULL);
>> +	if (unlikely(!range)) {
>> +		ret = -ENOMEM;
>> +		goto out_restore_ro;
>> +	}
>> +
>> +	ret = amdgpu_ttm_tt_get_user_pages(bo, range);
>> +	if (ret) {
>> +		if (ret == -EAGAIN || ret == -EPERM || ret == -EFAULT)
>> +			pr_debug("%s: Failed to get user pages: %d\n",
>> +				 __func__, ret);
>> +		else
>> +			pr_err("%s: Failed to get user pages: %d\n",
>> +			       __func__, ret);
>> +		goto out_free_range;
>> +	}
>> +
>> +	ret = amdgpu_bo_reserve(bo, true);
>> +	if (ret) {
>> +		pr_err("%s: Failed to reserve BO\n", __func__);
>> +		goto out_free_range;
>> +	}
>> +
>> +	/* Unbind the old GTT mapping with READONLY still set so TTM unmaps
>> +	 * the SG table with its original DMA_TO_DEVICE direction, then rebind
>> +	 * the writable pages with DMA_BIDIRECTIONAL.
>> +	 */
>> +	if (bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
>> +		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
>> +					  AMDGPU_GEM_USERPTR_READONLY);
>> +		amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
>> +		ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
>> +		if (ret) {
>> +			pr_err("%s: failed to unbind RO userptr BO\n", __func__);
>> +			amdgpu_bo_unreserve(bo);
>> +			amdgpu_hmm_range_free(range);
>> +			goto out_unlock;
>> +		}
>> +		unbound = true;
>> +		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr, 0);
>> +	}
>> +
>> +	amdgpu_ttm_tt_set_user_pages(bo->tbo.ttm, range);
>> +	amdgpu_bo_placement_from_domain(bo, mem->domain);
>> +	ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
>> +	if (ret) {
>> +		pr_err("%s: failed to validate BO: %d\n", __func__, ret);
>> +		amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
>> +					  AMDGPU_GEM_USERPTR_READONLY);
>> +		if (unbound) {
>> +			/* Re-bind read-only so the BO is not stranded in
>> +			 * TTM_PL_SYSTEM when the caller remaps it.
>> +			 */
>> +			amdgpu_bo_placement_from_domain(bo, mem->domain);
>> +			if (ttm_bo_validate(&bo->tbo, &bo->placement, &ctx))
>> +				pr_err("%s: failed to restore RO userptr BO\n",
>> +				       __func__);
>> +		}
>> +		amdgpu_bo_unreserve(bo);
>> +		amdgpu_hmm_range_free(range);
>> +		goto out_unlock;
>> +	}
>> +	amdgpu_bo_unreserve(bo);
>> +	amdgpu_hmm_range_free(range);
>> +
>> +	/* Publish the writable state and refresh cached attachment PTE flags
>> +	 * so the caller's remap installs writable PTEs.
>> +	 */
>> +	mutex_lock(&mem->lock);
>> +	mem->alloc_flags |= KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE;
>> +	list_for_each_entry(entry, &mem->attachments, list)
>> +		entry->pte_flags = get_pte_flags(entry->adev,
>> +						 entry->bo_va->base.vm, mem);
>> +	mutex_unlock(&mem->lock);
>> +
>> +	mutex_unlock(&process_info->lock);
>> +	return 0;
>> +
>> +out_free_range:
>> +	amdgpu_hmm_range_free(range);
>> +out_restore_ro:
>> +	amdgpu_ttm_tt_set_userptr(&bo->tbo, user_addr,
>> +				  AMDGPU_GEM_USERPTR_READONLY);
>> +out_unlock:
>> +	mutex_unlock(&process_info->lock);
>> +	return ret;
>> +}
>> +
>>   int amdgpu_amdkfd_gpuvm_free_memory_of_gpu(
>>   		struct amdgpu_device *adev, struct kgd_mem *mem, void *drm_priv,
>>   		uint64_t *size)
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>> index 3d2136adb62b..05898e8b5064 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>> @@ -1277,6 +1277,133 @@ static int kfd_ioctl_alloc_memory_of_gpu(struct file *filep,
>>   	return err;
>>   }
>>   
>> +/* Upgrade an already registered userptr BO from read-only to read/write in
>> + * place.
>> + */
>> +static int kfd_ioctl_upgrade_userptr_writable(struct file *filep,
>> +		struct kfd_process *p, void *data)
>> +{
>> +	struct kfd_ioctl_upgrade_userptr_writable_args *args = data;
>> +	struct kfd_process_device *pdd, *peer_pdd;
>> +	DECLARE_BITMAP(bitmap_mapped, MAX_GPU_INSTANCE);
>> +	DECLARE_BITMAP(bitmap_unmapped, MAX_GPU_INSTANCE);
>> +	bool has_mapped = false;
>> +	struct kgd_mem *mem;
>> +	long err = 0;
>> +	int i;
>> +
>> +	mutex_lock(&p->mutex);
>> +
>> +	pdd = kfd_process_device_data_by_id(p, GET_GPU_ID(args->handle));
>> +	if (!pdd) {
>> +		err = -EINVAL;
>> +		goto err_unlock;
>> +	}
>> +
>> +	mem = kfd_process_device_translate_handle(pdd, GET_IDR_HANDLE(args->handle));
>> +	if (!mem) {
>> +		err = -EINVAL;
>> +		goto err_unlock;
>> +	}
>> +
>> +	if (!(mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_USERPTR)) {
>> +		err = -EINVAL;
>> +		goto err_unlock;
>> +	}
>> +
>> +	if (mem->alloc_flags & KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE)
>> +		goto err_unlock;
>> +
>> +	/* Fast pre-check: reject non-writable or unmapped VMAs before
>> +	 * evicting user queues and tearing down GPU mappings.
>> +	 */
>> +	err = amdgpu_amdkfd_gpuvm_check_userptr_writable(mem);
>> +	if (err)
>> +		goto err_unlock;
>> +
>> +	bitmap_zero(bitmap_mapped, MAX_GPU_INSTANCE);
>> +	bitmap_zero(bitmap_unmapped, MAX_GPU_INSTANCE);
>> +	if (mem->mapped_to_gpu_memory) {
>> +		for (i = 0; i < p->n_pdds; i++) {
>> +			if (p->pdds[i]->drm_priv &&
>> +			    amdgpu_amdkfd_bo_mapped_to_dev(p->pdds[i]->drm_priv,
>> +							   mem))
>> +				set_bit(i, bitmap_mapped);
>> +		}
>> +		has_mapped = !bitmap_empty(bitmap_mapped, p->n_pdds);
>> +	}
>> +
>> +	if (has_mapped) {
>> +		/* Stop all user queues before tearing down the read-only
>> +		 * mappings so no in-flight GPU access faults on unmapped PTEs.
>> +		 */
>> +		err = kfd_process_evict_queues(p, KFD_QUEUE_EVICTION_TRIGGER_USERPTR);
>> +		if (err)
>> +			goto err_unlock;
>> +
>> +		for_each_set_bit(i, bitmap_mapped, p->n_pdds) {
>> +			peer_pdd = p->pdds[i];
>> +			err = amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(peer_pdd->dev->adev,
>> +									mem, peer_pdd->drm_priv);
>> +			if (err)
>> +				break;
>> +			set_bit(i, bitmap_unmapped);
>> +		}
>> +
>> +		/* Sync, flush TLBs, and drop peer DMA mappings for every GPU
>> +		 * actually unmapped above before either upgrading or remapping,
>> +		 * so dmaunmap uses the original DMA_TO_DEVICE direction and
>> +		 * remap will not leak an existing peer SG table.
>> +		 */
>> +		if (!bitmap_empty(bitmap_unmapped, p->n_pdds)) {
>> +			long sync_err;
>> +
>> +			sync_err = amdgpu_amdkfd_gpuvm_sync_memory(pdd->dev->adev, mem, false);
>> +			if (sync_err && !err)
>> +				err = sync_err;
>> +
>> +			for_each_set_bit(i, bitmap_unmapped, p->n_pdds) {
>> +				peer_pdd = p->pdds[i];
>> +				kfd_flush_tlb(peer_pdd);
>> +				amdgpu_amdkfd_gpuvm_dmaunmap_mem(mem, peer_pdd->drm_priv);
>> +			}
>> +		}
>> +	}
>> +
>> +	if (!err)
>> +		err = amdgpu_amdkfd_gpuvm_upgrade_userptr_writable(pdd->dev->adev, mem);
>> +
>> +	if (has_mapped) {
>> +		long map_err;
>> +
>> +		/* Restore mappings on every GPU that was unmapped: writable
>> +		 * PTEs on success, or the original read-only PTEs on rollback.
>> +		 */
>> +		for_each_set_bit(i, bitmap_unmapped, p->n_pdds) {
>> +			peer_pdd = p->pdds[i];
>> +			map_err = amdgpu_amdkfd_gpuvm_map_memory_to_gpu(peer_pdd->dev->adev,
>> +									mem, peer_pdd->drm_priv);
>> +			if (map_err && !err)
>> +				err = map_err;
>> +		}
>> +
>> +		if (!bitmap_empty(bitmap_unmapped, p->n_pdds)) {
>> +			map_err = amdgpu_amdkfd_gpuvm_sync_memory(pdd->dev->adev, mem, false);
>> +			if (map_err && !err)
>> +				err = map_err;
>> +
>> +			for_each_set_bit(i, bitmap_unmapped, p->n_pdds)
>> +				kfd_flush_tlb(p->pdds[i]);
>> +		}
>> +
>> +		kfd_process_restore_queues(p);
>> +	}
>> +
>> +err_unlock:
>> +	mutex_unlock(&p->mutex);
>> +	return err;
>> +}
>> +
>>   static int kfd_ioctl_free_memory_of_gpu(struct file *filep,
>>   					struct kfd_process *p, void *data)
>>   {
>> @@ -3682,6 +3809,9 @@ static const struct amdkfd_ioctl_desc amdkfd_ioctls[] = {
>>   
>>   	AMDKFD_IOCTL_DEF(AMDKFD_IOC_PROFILER,
>>   			kfd_ioctl_profiler, 0),
>> +
>> +	AMDKFD_IOCTL_DEF(AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE,
>> +			kfd_ioctl_upgrade_userptr_writable, 0),
>>   };
>>   
>>   #define AMDKFD_CORE_IOCTL_COUNT	ARRAY_SIZE(amdkfd_ioctls)
>> diff --git a/include/uapi/linux/kfd_ioctl.h b/include/uapi/linux/kfd_ioctl.h
>> index 3d608d6b0ab8..d08166fe98fd 100644
>> --- a/include/uapi/linux/kfd_ioctl.h
>> +++ b/include/uapi/linux/kfd_ioctl.h
>> @@ -50,9 +50,10 @@
>>    * - 1.22 - Add queue creation with metadata ring base address
>>    * - 1.23 - Add profiler control ioctl to enable/disable profiler on a process
>>    * - 1.24 - Enable SVM no-access attributes
>> + * - 1.25 - Add userptr read-only -> read/write upgrade ioctl
>>    */
>>   #define KFD_IOCTL_MAJOR_VERSION 1
>> -#define KFD_IOCTL_MINOR_VERSION 24
>> +#define KFD_IOCTL_MINOR_VERSION 25
>>   
>>   struct kfd_ioctl_get_version_args {
>>   	__u32 major_version;	/* from KFD */
>> @@ -449,6 +450,15 @@ struct kfd_ioctl_alloc_memory_of_gpu_args {
>>   	__u32 flags;
>>   };
>>   
>> +/* Upgrade an already registered userptr BO from read-only to read/write in place
>> + *
>> + * Rebuilds the GPU mapping with write permission without a free/re-alloc; user
>> + * space does not unmap. Only the read-only -> read/write direction is supported.
>> + */
>> +struct kfd_ioctl_upgrade_userptr_writable_args {
>> +	__u64 handle;			/* to KFD */
>> +};
>> +
>>   /* Free memory allocated with kfd_ioctl_alloc_memory_of_gpu
>>    *
>>    * @handle: memory handle returned by alloc
>> @@ -1723,7 +1733,10 @@ struct kfd_ioctl_profiler_args {
>>   #define AMDKFD_IOC_PROFILER			\
>>   		AMDKFD_IOWR(0x28, struct kfd_ioctl_profiler_args)
>>   
>> +#define AMDKFD_IOC_UPGRADE_USERPTR_WRITABLE	\
>> +		AMDKFD_IOW(0x29, struct kfd_ioctl_upgrade_userptr_writable_args)
>> +
>>   #define AMDKFD_COMMAND_START		0x01
>> -#define AMDKFD_COMMAND_END		0x29
>> +#define AMDKFD_COMMAND_END		0x2A
>>   
>>   #endif
