Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF06A606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=prBrT04x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54ADA10EBCB;
	Thu, 10 Dec 2026 14:14:41 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012023.outbound.protection.outlook.com [52.101.48.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ABAA10E368;
 Thu, 10 Dec 2026 14:14:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oROwq0GUuUeKtZXg3ZwiVgHDq93Z/NmYQ4r6eWiL6km3BmEZI6oU5bQtuJkWQjhStfM7Tsgz8Nuv1maeboxSIcIuIO/hTon3H411qJ+DBzHhTWj3p2pUvwm5G/r8cObMBs4uMIVsMZH7iBwpz+zvC2F2XfboelHBsZYcHOCfPcW6HbLov9RJAno3AD5Yeplz4yK7kAqLG/iO06gS/FGpUKJhXgz6C+w0zuJAJ62MOj604Ot9Z4a4c9mgytKnXr8suic1fHOT7u6xJDWBE4MdwK/w0w9KGaMA7C1yyDYzHmaofBa5W/pV1X/frE3jgFds8kcMeLPFqLmzE/dxE+ivhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OCUTL/to9YLcZRHJ24KXxObGCTpvpUIdmEL/YdCpQEY=;
 b=DFfn6ZZWSxXpm/TGGNGb0CvYgB1MxE615BarVXu6nSEHb6bpGxM4m40S9x6/YUQ9wsPunwv6CPcN0NMHMzqezNIKJRMtpnrqHVAF82l41uEqMv3aUVvTyyyqXcIA3WY2xWJJ85tal+9bgoQd/cdPZ0NH0s9n7/VN+x+nwscyuTLZ3kVlOdw53FGR0PdMTxYAeXtq3mQOhkiaaN/ihl5R2rUHQMy6MjKTg+rlFJRqCJdYCnX3bXPxqTF9w6+G4yZQE2BU+CUKseVs03tt5o24360mZEj2noruGlDImLW3c8WZhU6YBJT8BJpDELqyCkbqgsqazpe4o38EeYAep3hGCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OCUTL/to9YLcZRHJ24KXxObGCTpvpUIdmEL/YdCpQEY=;
 b=prBrT04xPGXHH4fyfi27aEJJOpTufIsBuSjW46omgugFClS5dZ5LCE3xM69bGwzCaC24TznO/nJQF1OjQRQ1OOJ6egBHN3NjKc9uyRbXE+m1IpjnhwVuDdx5KpySp+MzfciZpCJ5U7FJOHuxbjY+MWm/s05mmmGG5ejYJak3xzI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB461082.namprd12.prod.outlook.com
 (2603:10b6:207:10f::5) by PH0PR12MB8051.namprd12.prod.outlook.com
 (2603:10b6:510:26d::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:14:22 +0000
Received: from IA4PR12MB461082.namprd12.prod.outlook.com
 ([fe80::e271:aade:e10e:5184]) by IA4PR12MB461082.namprd12.prod.outlook.com
 ([fe80::e271:aade:e10e:5184%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:14:22 +0000
Message-ID: <cccf50b1-684a-436c-861a-2cd13ff051a6@amd.com>
Date: Thu, 10 Dec 2026 19:44:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpu/buddy: clear only the dirty parts of mixed blocks
To: Matthew Auld <matthew.auld@intel.com>, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org
Cc: christian.koenig@amd.com, alexander.deucher@amd.com
References: <20261209111536.253063-1-Arunpravin.PaneerSelvam@amd.com>
 <864e6035-cdc2-4582-aa6e-89fa72ef06d2@intel.com>
Content-Language: en-US
From: Arunpravin Paneer Selvam <arunpravin.paneerselvam@amd.com>
In-Reply-To: <864e6035-cdc2-4582-aa6e-89fa72ef06d2@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN2PR01CA0245.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:21a::10) To IA4PR12MB461082.namprd12.prod.outlook.com
 (2603:10b6:207:10f::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR12MB461082:EE_|PH0PR12MB8051:EE_
X-MS-Office365-Filtering-Correlation-Id: da1e181b-16ae-4a2f-d234-08df56c7e2f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|4143699003|5023799004|11063799006|6133799003|261009223027099003|18002099003|22082099003|261026121527099003|261022105027099003|56012099006|261021121427099003|261021123027099003|10067099003|261026140227099003|261102123227099003|261022113327099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 51FAqUKusBymqrH/c2nftEYFAyTeCQyHU78FEDTX/vQAehPA3hMtZF5YnHt6zWrA5j3ur+H/fCJ5rtF2DBfG2JKQg/Wk0TaDY+sf2+SyZds1YO6tC9RCQTzDHootzeaHROZIkbJH9riki2PMvavDYX2XNj/HdwPwuwdh6+QtTcJSodLgd76BINE2ljY51x29CX3nSiKw9bhkKZjsmBNZ+WgU+N3rMJlHcoOT+4cE254XzVnIYxiUwW9XWg5jd5A5U44Te8H8QIhMbQX2FigdsI3O/i6uq64J5ypquBo7g3B7t4A7060ei+4VND6qhEpHoJ/a7/uw6wSLx0qjIQpfIFUvifqvnFwOcJzNNncyf/xphhd5DY0ZYC5Koeci4ttlbgjt2TBOrgfLtRUF3AQoHYdLO/s0QS2xL3JAxr2nTtzp8rBv304t1FEWBXjCqVYgfLNf+YiEpkDy+KukKOhwsIPRIeJ8ijNF8QR8NFBgLnXUtf0diu0yznj1SORn5JiKogegmgz4GSGlIU2exgtijI/tkkoKaoiW6qaEKUPtuZKPdKDTozx7vtnjwnGzjvMzW5kf6Jk2W5Ea+oaTiket94ngb2pdyGiMLUODl1lXQtD8n5iCLcCirclZ04SnUUpH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA4PR12MB461082.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4143699003)(5023799004)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(56012099006)(261021121427099003)(261021123027099003)(10067099003)(261026140227099003)(261102123227099003)(261022113327099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K2lnNytTTnpOKytHTzBCVFlkZnlUc1J3cGp0Ylc2RHhlbjdML0t3R2lJK3ZJ?=
 =?utf-8?B?SysvUEh6RDhUVXJVb1NLOW4wUExiV3hhb2hrM1R6REhtUlNhbVJITSs5MUh2?=
 =?utf-8?B?ZzJ3UG90cm9SWE1tQ3ZiNEUxNWlVV2pzMnVXbEFFVlNISURpQWh4WlNSMFFy?=
 =?utf-8?B?NnRuaCs5QkcxTncvRmlrektwV0ZGTWQxSHZ1bFdEL0M3Q241b2prcW1zUGdJ?=
 =?utf-8?B?am40eVptT1N0N3dqMUdGU01TWVA1ZVZCU1NoMlB2ejJ0NHdoUWw5WUVWa3FR?=
 =?utf-8?B?QzBFVHZRR25NZU1aaDlLQUVYUWhSMTA3dnJ3QkhFdThuSzg0dEIySFhwanMr?=
 =?utf-8?B?QTQwRy9laFloL0NVdmFjT2Q1RG0xNFhwUGlOSjQyTUh6TjFENUxtSmpQSDkr?=
 =?utf-8?B?VThTbUw5VkpTQW5PMG1mc2h2RG14L0RwTjh6UjFpSVlBNGxUS0tkeGE0VWtQ?=
 =?utf-8?B?aHNaNHpmdlVyN0EvanlkS2JsQzNHdjZMRG9QV0hmYzdWUHVoRTl5QUI0M2FT?=
 =?utf-8?B?S2VEUExjTloxR216S05rLzJoYzl2MWxCSGhFaUJEamhxbVFRUDZSZ1hiUkJh?=
 =?utf-8?B?MFgrQXhmQ0RKd2FDa2FueCt3ZEc1N0ZaQllkbFZlK1BMTWd2cnhOZjZSR083?=
 =?utf-8?B?SnlhRENaK3JMMEpRZXRZbitoM3ZKbFhlR245VGdleCtpZzZMYjZRMHJXN1Zv?=
 =?utf-8?B?dVU4Mm1oYjBTcWVOOWxTS0E3bUd4VUxaMy9TZ0RzNWRoN0h4c1V0WFRRZ25o?=
 =?utf-8?B?clJXb2VQbUgvWUJ5dlVPbkQzVUNhQ2lFNGw2ZGNoMWRHVXlkWVMxalRCaFh2?=
 =?utf-8?B?OHlodTlydnpJOGxOeVdSNk8wbGFoWCtrY1B3b3dDdHV2YzlVVzdFTW1OcExt?=
 =?utf-8?B?SkVlUjFZVlpFR2VxNmRBa3JMQVF6N0hFOTFveTJJSHNQUnZzc0ZRWENoTWF5?=
 =?utf-8?B?Mk1lM3lvRG0rb1QwTGR4amR0TkF3TVJoSWozbXBLUTdCMzNHcWpEUE4vNmRP?=
 =?utf-8?B?SDdkdUsxVi9tSWhCQkJZV3dJNlZwNnUwb3dRcExPSFpVZ3AzVytIeFdySFpB?=
 =?utf-8?B?OFd3ZElzcWJlWTYrT2hySHU0ZG5pcFViY294MEdvelNKQ25BZXlaNUxXM3o0?=
 =?utf-8?B?WC9GcDZiMzNYTVEzZWpPdEF2VEtucnJpNVJpcFpUdEZZTnIxUkFDWTBoYXFx?=
 =?utf-8?B?SVNCSnNxeS9MbTk0V0pvV1p5UHRwOStBNDd6aU5jbmMwQ1MwcTE4TlB6eUlO?=
 =?utf-8?B?OFJTQWZKcGZpY3YybHFDN0h0dzBPQTBwc3BRZC82djhvd21iUzB1bXF0RjRB?=
 =?utf-8?B?ZHRSSFplTWhsYWtiSGhsODJQbDZFc2NWUk5ybndPZklNOWlHaExOblFYWStU?=
 =?utf-8?B?SmxReWFnai9zam9obzllOG9HUTNnd1FRTDdDMjFxRERPV1Bsc0lPZ0NWMGJ5?=
 =?utf-8?B?cWREUGFEOEdLVDlwUGJOb2hxdk9WMHRUdnVPRnNYM0I5ZGI0OWlkc3FQLzIw?=
 =?utf-8?B?eWxDT1lPcGNKOHBrNWkydHJhNXhzazhjZnY4NWtSSzJIRWhFZkV2QXNBVmkv?=
 =?utf-8?B?cjVFRG9TU242ZWtjU29PbHRFSEJQbWxpNlJQR2xrbWxWMlBnSTQ1MFVtdnh2?=
 =?utf-8?B?OW4wZ2pWRWRMbzhHYncyOGxxM2IyM3dhNTRQT2JYNFRWMS95dEVvZld0VEov?=
 =?utf-8?B?bk9NL2I0ZzBjaDYyWXdIWGdIQnhlZG1OelFjRkk0RjBMZHNQZ0hRdlQ1RmN1?=
 =?utf-8?B?QXU4cE53MEczMXdVcWJkVkNXT25BNmZuQSt1WXJkQkxoOEZueDU0d3BuVmRT?=
 =?utf-8?B?NHQyN3ovazJsQmFrbEV1ZElNeklodXhERzRSZFBUSyt6dCs5YlAyZk5xL0Ry?=
 =?utf-8?B?V2hRWWhDQzkzdG5EREs2ODc0ODhMVzRGNEhBaUdsczd1bm1LamVvYVV0a2pu?=
 =?utf-8?B?V2FETVJzMWdkckNMekNvNitlR1IxSll5OC9XcWgwL3dRaTFoY3FTeEl6WEt5?=
 =?utf-8?B?SGl1R05sU1RiNjJldG5ET2w2KzhhRGJTd1ZBa1RUUTZkOHEydFhmNnpuKzVC?=
 =?utf-8?B?VDRQZjNtT3pwMFRmM0lpTHZ0bUZzKy9wODdLd2c5T0xvSVFQVFZzRmhzOWRU?=
 =?utf-8?B?cXFhYlBwRjFVVkRQa3R3YmNCYmZuTUh0eHVtMnYvU01aMC9admlaTGNWUjZz?=
 =?utf-8?B?OEk2NGNiU1E4MEx5Vjl3dEhEeHhGRlFIMWlQcHdzZ1VqNkNHUHB6QnhtZDBq?=
 =?utf-8?B?eWdScHJsQ2xLbFJlVm5qdVZKbGU0N1o1bjB0ZGVPYVZiMld5SHBBLzAwaVNT?=
 =?utf-8?B?YTMzdHZ4NEFrMkZBNzh3Mm9aSVE0a0k1UDZJWUw0d1kwQ01sZ2dlUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da1e181b-16ae-4a2f-d234-08df56c7e2f8
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB461082.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:14:21.9438 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 72HD+qLiR5dbkUnrPa17vOWT4HRA6ZYMehOVs5NR4o2l5OXE2vk+T85x+EEZO/Z9Ax6toyKlzRKF2qegw9+uxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8051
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/2026 9:10 PM, Matthew Auld wrote:
> On 09/12/2026 11:15, Arunpravin Paneer Selvam wrote:
>> When a partially clear (mixed) block is allocated, save its dirty ranges
>> on the block so drivers clear only those instead of the whole block. The
>> ranges are counted first and stored in an exact-size array, so there is
>> no fixed limit. If the allocation fails, the whole block is cleared.
>>
>> Only the dirty ranges of a mixed block are cleared and nothing is 
>> cleared
>> twice.
>>
>> Cc: Matthew Auld <matthew.auld@intel.com>
>> Cc: Christian König <christian.koenig@amd.com>
>> Signed-off-by: Arunpravin Paneer Selvam 
>> <Arunpravin.PaneerSelvam@amd.com>
>
> Makes sense. You have say re-merged 64G page, and perhaps most is 
> already cleared, but driver can only take action on something fully 
> clear, so here we want to expose the extent info which gives the exact 
> dirty tracking for that page?
>
> Could we just mostly re-use the extents for this? So put a link in the 
> extent and just turn that into a list of dirty extents? Then have 
> something like for_each_dirty(block, &range) API, which just loops 
> through that list or something?
>
> As very rough POC: 
> https://gitlab.freedesktop.org/mwa/kernel/-/commit/eec8e7c126d9c5c0f70ea6ebefa594819d98dc5e
>
> Thoughts?
Yes, this approach looks better. Thanks for the suggestion and the PoC. 
I will incorporate it and send out the next version.

Thanks,
Arun.
>
>> ---
>>   drivers/gpu/buddy.c                           | 98 +++++++++++++++----
>>   .../gpu/drm/amd/amdgpu/amdgpu_res_cursor.h    | 44 +++++++++
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       | 14 ++-
>>   include/linux/gpu_buddy.h                     | 31 ++++++
>>   4 files changed, 164 insertions(+), 23 deletions(-)
>>
>> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
>> index a1e9f5ebe05af9..e8b857447fa769 100644
>> --- a/drivers/gpu/buddy.c
>> +++ b/drivers/gpu/buddy.c
>> @@ -173,6 +173,18 @@ next_extent(struct gpu_dirty_tracker 
>> *dirty_tracker, u64 offset)
>>       return dirty_extent;
>>   }
>>   +static struct gpu_dirty_extent *
>> +first_overlap_extent(struct gpu_dirty_tracker *dirty_tracker, u64 
>> start)
>> +{
>> +    struct gpu_dirty_extent *dirty_extent;
>> +
>> +    dirty_extent = prev_extent(dirty_tracker, start + 1);
>> +    if (!dirty_extent || dirty_extent->end <= start)
>> +        dirty_extent = next_extent(dirty_tracker, start);
>> +
>> +    return dirty_extent;
>> +}
>> +
>>   static void insert_extent(struct gpu_dirty_tracker *dirty_tracker,
>>                 struct gpu_dirty_extent *dirty_extent)
>>   {
>> @@ -292,16 +304,17 @@ static void gpu_dirty_tracker_mark_dirty(struct 
>> gpu_dirty_tracker *dirty_tracker
>>    * the removed range falls strictly inside it.
>>    */
>>   static void gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker 
>> *dirty_tracker,
>> -                       u64 start, u64 size)
>> +                       u64 start, u64 size,
>> +                       struct gpu_dirty_range *out,
>> +                       unsigned int cap)
>>   {
>>       struct gpu_dirty_extent *dirty_extent, *next;
>>       u64 end = start + size;
>> +    unsigned int i = 0;
>>         gpu_buddy_assert(size);
>>   -    dirty_extent = prev_extent(dirty_tracker, start + 1);
>> -    if (!dirty_extent)
>> -        dirty_extent = next_extent(dirty_tracker, start);
>> +    dirty_extent = first_overlap_extent(dirty_tracker, start);
>>         while (dirty_extent && dirty_extent->start < end) {
>>           struct rb_node *next_node = rb_next(&dirty_extent->rb);
>> @@ -313,10 +326,10 @@ static void 
>> gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
>>           else
>>               next = NULL;
>>   -        /* Skip a non-overlapping neighbour returned by 
>> prev_extent(). */
>> -        if (extent_end <= start) {
>> -            dirty_extent = next;
>> -            continue;
>> +        if (out && i < cap) {
>> +            out[i].start = max(extent_start, start);
>> +            out[i].end = min(extent_end, end);
>> +            i++;
>>           }
>>             if (extent_start < start && extent_end > end) {
>> @@ -368,6 +381,24 @@ static void 
>> gpu_dirty_tracker_remove_range(struct gpu_dirty_tracker *dirty_track
>>       }
>>   }
>>   +static unsigned int gpu_dirty_tracker_count(struct 
>> gpu_dirty_tracker *dirty_tracker,
>> +                        u64 start, u64 size)
>> +{
>> +    struct gpu_dirty_extent *dirty_extent;
>> +    u64 end = start + size;
>> +    unsigned int n = 0;
>> +
>> +    dirty_extent = first_overlap_extent(dirty_tracker, start);
>> +
>> +    while (dirty_extent && dirty_extent->start < end) {
>> +        n++;
>> +        dirty_extent = rb_entry_safe(rb_next(&dirty_extent->rb),
>> +                         struct gpu_dirty_extent, rb);
>> +    }
>> +
>> +    return n;
>> +}
>> +
>>   static enum gpu_block_state
>>   gpu_dirty_range_state(struct gpu_dirty_tracker *dirty_tracker,
>>                 u64 start, u64 size)
>> @@ -613,9 +644,38 @@ static struct gpu_buddy_block 
>> *gpu_block_alloc(struct gpu_buddy *mm,
>>   static void gpu_block_free(struct gpu_buddy *mm,
>>                  struct gpu_buddy_block *block)
>>   {
>> +    kfree(block->dirty_ranges);
>>       kmem_cache_free(slab_blocks, block);
>>   }
>>   +static void gpu_buddy_remove_dirty(struct gpu_buddy *mm,
>> +                   struct gpu_buddy_block *block)
>> +{
>> +    u64 start = gpu_buddy_block_offset(block);
>> +    u64 size = gpu_buddy_block_size(mm, block);
>> +    struct gpu_dirty_range *ranges = NULL;
>> +    unsigned int num_ranges = 0;
>> +
>> +    if (gpu_buddy_block_is_clear(block))
>> +        return;
>> +
>> +    if (block->has_clear) {
>> +        num_ranges = gpu_dirty_tracker_count(&mm->dirty, start, size);
>> +        if (num_ranges)
>> +            ranges = kmalloc_array(num_ranges, sizeof(*ranges),
>> +                           GFP_KERNEL);
>> +    }
>> +
>> +    gpu_dirty_tracker_remove_range(&mm->dirty, start, size, ranges,
>> +                       num_ranges);
>> +
>> +    if (!ranges)
>> +        return;
>> +
>> +    block->dirty_ranges = ranges;
>> +    block->num_dirty_ranges = num_ranges;
>> +}
>> +
>>   static struct gpu_buddy_block *
>>   rbtree_get_free_block(const struct rb_node *node)
>>   {
>> @@ -758,6 +818,10 @@ static void __mark_free(struct gpu_buddy *mm,
>>               struct gpu_buddy_block *block,
>>               enum gpu_block_state block_state)
>>   {
>> +    kfree(block->dirty_ranges);
>> +    block->dirty_ranges = NULL;
>> +    block->num_dirty_ranges = 0;
>> +
>>       if (gpu_buddy_block_is_allocated(block))
>> mm->used_scoreboard[gpu_buddy_block_order(block)]--;
>>   @@ -1634,18 +1698,12 @@ static int __alloc_range(struct gpu_buddy *mm,
>>             if (contains(start, end, block_start, block_end)) {
>>               if (gpu_buddy_block_is_free(block)) {
>> -                u64 block_offset;
>>                   u64 block_size;
>>                     block_size = gpu_buddy_block_size(mm, block);
>> -                block_offset = gpu_buddy_block_offset(block);
>> -
>> -                if (!gpu_buddy_block_is_clear(block))
>> - gpu_dirty_tracker_remove_range(&mm->dirty,
>> -                                       block_offset,
>> -                                       block_size);
>> -
>> +                gpu_buddy_remove_dirty(mm, block);
>>                   mark_allocated(mm, block);
>> +
>>                   total_allocated += block_size;
>>                   mm->avail -= block_size;
>>   @@ -1901,7 +1959,8 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
>>           if (!was_clear) {
>>               gpu_dirty_tracker_remove_range(&mm->dirty,
>>                                  gpu_buddy_block_offset(block),
>> -                               gpu_buddy_block_size(mm, block));
>> +                               gpu_buddy_block_size(mm, block),
>> +                               NULL, 0);
>>           }
>>           if (was_clear)
>>               block->header |= GPU_BUDDY_HEADER_CLEAR;
>> @@ -2112,10 +2171,7 @@ int gpu_buddy_alloc_blocks(struct gpu_buddy *mm,
>>               goto err_free;
>>           } while (1);
>>   -        if (!gpu_buddy_block_is_clear(block))
>> -            gpu_dirty_tracker_remove_range(&mm->dirty,
>> -                               gpu_buddy_block_offset(block),
>> -                               gpu_buddy_block_size(mm, block));
>> +        gpu_buddy_remove_dirty(mm, block);
>>             mark_allocated(mm, block);
>>           mm->avail -= gpu_buddy_block_size(mm, block);
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h 
>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
>> index 6650b1194c0f2c..e9a1f27ae3c346 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_res_cursor.h
>> @@ -192,4 +192,48 @@ static inline bool amdgpu_res_cleared(struct 
>> amdgpu_res_cursor *cur)
>>       return true;
>>   }
>>   +/**
>> + * amdgpu_res_next_dirty - find the next dirty range
>> + *
>> + * @cur: the cursor to check
>> + * @skip: returns the number of clean bytes to skip from @cur
>> + * @len: returns the number of dirty bytes after @skip, 0 if none
>> + *
>> + * Find the next range at @cur that needs clearing, using the dirty 
>> ranges
>> + * stored by the buddy allocator. The whole node is dirty if none 
>> are stored.
>> + */
>> +static inline void amdgpu_res_next_dirty(struct amdgpu_res_cursor *cur,
>> +                     u64 *skip, u64 *len)
>> +{
>> +    const struct gpu_dirty_range *ranges;
>> +    unsigned int num_ranges, i;
>> +
>> +    *skip = 0;
>> +    *len = cur->size;
>> +
>> +    if (cur->mem_type != TTM_PL_VRAM)
>> +        return;
>> +
>> +    ranges = gpu_buddy_block_dirty_ranges(cur->node, &num_ranges);
>> +    if (!ranges)
>> +        return;
>> +
>> +    for (i = 0; i < num_ranges; i++) {
>> +        if (ranges[i].end <= cur->start)
>> +            continue;
>> +        if (ranges[i].start >= cur->start + cur->size)
>> +            break;
>> +        if (ranges[i].start > cur->start) {
>> +            *skip = ranges[i].start - cur->start;
>> +            *len = 0;
>> +        } else {
>> +            *len = min_t(u64, ranges[i].end - cur->start, cur->size);
>> +        }
>> +        return;
>> +    }
>> +
>> +    *skip = cur->size;
>> +    *len = 0;
>> +}
>> +
>>   #endif
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c 
>> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> index 30ec5cb9ddf5c4..bab8230d4ee771 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
>> @@ -2684,16 +2684,26 @@ int amdgpu_ttm_clear_buffer(struct 
>> amdgpu_ttm_buffer_entity *entity,
>>         mutex_lock(&entity->lock);
>>       while (dst.remaining) {
>> +        u64 cur_size, to, skip, len;
>>           struct dma_fence *next;
>> -        uint64_t cur_size, to;
>>             if (consider_clear_status && amdgpu_res_cleared(&dst)) {
>>               amdgpu_res_next(&dst, dst.size);
>>               continue;
>>           }
>>   +        /* Only clear the dirty parts of a partially clear block */
>> +        skip = 0;
>> +        len = dst.size;
>> +        if (consider_clear_status)
>> +            amdgpu_res_next_dirty(&dst, &skip, &len);
>> +        if (!len) {
>> +            amdgpu_res_next(&dst, skip);
>> +            continue;
>> +        }
>> +
>>           /* Never fill more than 256MiB at once to avoid timeouts */
>> -        cur_size = min(dst.size, 256ULL << 20);
>> +        cur_size = min(len, 256ULL << 20);
>>             r = amdgpu_ttm_map_buffer(entity, &bo->tbo, 
>> bo->tbo.resource, &dst,
>>                         0, false, &cur_size, &to, &vm_needs_flush, 
>> false);
>> diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
>> index 8037f5a0feb137..bd5a943fd01fbc 100644
>> --- a/include/linux/gpu_buddy.h
>> +++ b/include/linux/gpu_buddy.h
>> @@ -78,6 +78,19 @@ enum gpu_block_state {
>>       GPU_BLOCK_CLEAR = 2,
>>   };
>>   +/**
>> + * struct gpu_dirty_range - a dirty address range inside an 
>> allocated block
>> + *
>> + * A dirty range of a partially clear block that the driver must clear.
>> + *
>> + * @start: absolute start address of the range
>> + * @end: absolute end address of the range
>> + */
>> +struct gpu_dirty_range {
>> +    u64 start;
>> +    u64 end;
>> +};
>> +
>>   /**
>>    * struct gpu_buddy_block - Block within a buddy allocator
>>    *
>> @@ -146,6 +159,8 @@ struct gpu_buddy_block {
>>        * GPU_BUDDY_NO_FREE_ORDER if none. Protected by the driver lock.
>>        */
>>       s8 subtree_max_free_order;
>> +    unsigned int num_dirty_ranges;
>> +    struct gpu_dirty_range *dirty_ranges;
>>   };
>>     #define GPU_BUDDY_NO_FREE_ORDER (-1)
>> @@ -153,6 +168,22 @@ struct gpu_buddy_block {
>>   /* Order-zero must be at least SZ_4K */
>>   #define GPU_BUDDY_MAX_ORDER (63 - 12)
>>   +/**
>> + * gpu_buddy_block_dirty_ranges - dirty sub-ranges of an allocated 
>> block
>> + * @block: allocated block
>> + * @num_ranges: returns the number of entries
>> + *
>> + * Returns the dirty ranges of a partially clear block, or NULL if none
>> + * are stored. In that case a dirty block must be cleared entirely.
>> + */
>> +static inline const struct gpu_dirty_range *
>> +gpu_buddy_block_dirty_ranges(const struct gpu_buddy_block *block,
>> +                 unsigned int *num_ranges)
>> +{
>> +    *num_ranges = block->num_dirty_ranges;
>> +    return block->dirty_ranges;
>> +}
>> +
>>   /**
>>    * struct gpu_dirty_extent - a contiguous dirty address range
>>    *
>

