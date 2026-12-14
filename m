Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17BC606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m4f4UpXX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 637A910F67E;
	Mon, 14 Dec 2026 14:09:28 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010029.outbound.protection.outlook.com [52.101.201.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 191B310F67E
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:09:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CUaR0+SQBTKtICjfGbzCB8yiVIWu7RLaqiSKpfE9+Gx48G+tpSDheTTmRgcS/BIVnrZaSTQo/cmOzn369ROMDum9y+QwEB4SckqfQV5/nUaJnl3QL8zkYD2KwrJnNg74IAx3EQhe0u6ZHRQRhTFrRtXL6nx7w/F1fBw18RH10Flr5Wah+Bohzf/7ZptOV3IiaegcWHd4FkkdjEbEwuDway9XORbWpsCE/Fe0i2gBPuRwTvAn0ktrwtlBVcQm19uGuU8423JbYhWk1wVEaPpaJ8IBgphEv0Tst52J8HSGIFiOoeKmucJfw8c2IoWZoKQ8bY3NABjZUKI+pKSxaLxx9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s37jf4aqmhQ2fmUj/fVJ5gE0fByJnLkVvKHRHqfpDqY=;
 b=YVFLuhOP+GsHoQC0tczF0ovD8zNgYpjzhTDuQrUaEec6ZTXYREra3cEj3QJfd0rfI0EQayy98QO0KcFgjyzQ54dKMmjwZqInMV0cwjR/XF43B/s66KRsztvz9Ah1Qv+MkFmK9janGpjVOrit3RWxldAPZdKPqHk6ORLfB+AS5mwAwaxTsv8e8K9oiLQMj4+bYJ+Bq2XQRYS5jZiZABW1KXPSqtMfAQ1I4LRAq0iul5RXCsVG5tuSSlwZco1GxozfsBH8mV9aBO+losoLgfNffi6KBAFLY5L149sv6Azvjkx1rDFbI2n8igEepBrciV1oTqjDUz8kHxm/QjHOFbBdwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s37jf4aqmhQ2fmUj/fVJ5gE0fByJnLkVvKHRHqfpDqY=;
 b=m4f4UpXXWN5rakjI6YM3hnt5ZcsCfsPyoCF2zvD/WSh4eUb5yHvtI4WBqIzw2rVJuonm93hLXme7IuMwpgkcF+NtFzAfr9YJJO/zrWRoMO3bZOdPRvHdsgnxMiSDge1zcIrRUSJ7uerwDYVe3Dp/iY2VGcL65LbidW2Qk8a1WbI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB8558.namprd12.prod.outlook.com (2603:10b6:8:187::22)
 by DM3PR12MB9328.namprd12.prod.outlook.com (2603:10b6:0:44::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 14:09:14 +0000
Received: from DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422]) by DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 14:09:13 +0000
Content-Type: multipart/alternative;
 boundary="------------S0ycaq0Uu2aRbWcxUb8iyqOs"
Message-ID: <49bec67a-5515-47af-b14a-b9dcaca03a66@amd.com>
Date: Mon, 14 Dec 2026 09:09:11 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/4] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after
 system resume
To: Philip Yang <yangp@amd.com>, James Zhu <James.Zhu@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, philip.yang@amd.com,
 Harish.Kasiviswanathan@amd.com, vladimir.indic@amd.com, Heng.Zhou@amd.com,
 Felix.Kuehling@amd.com
References: <20261207160852.4074298-1-James.Zhu@amd.com>
 <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261207181319.4089368-3-James.Zhu@amd.com>
 <bb3935e5-7f87-479e-b087-63f1f4e3d3c2@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <bb3935e5-7f87-479e-b087-63f1f4e3d3c2@amd.com>
X-ClientProxiedBy: YT4PR01CA0077.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ff::22) To DM4PR12MB8558.namprd12.prod.outlook.com
 (2603:10b6:8:187::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB8558:EE_|DM3PR12MB9328:EE_
X-MS-Office365-Filtering-Correlation-Id: 382eabdb-8308-482c-9f2e-08df59ebd4cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261022113327099003|261026135527099003|261026121527099003|261026130827099003|261026140227099003|4143699003|11063799006|5023799004|8096899003;
X-Microsoft-Antispam-Message-Info: vsKz7iUm5pjL7RNFb1g37jlqZ7BzBld4hTDBw56tKzT3TOd4dfkPVeci/SSJ4IF9HkKJEXsbONulZ7BtjHQDxyU/IlikxVmiEtjo27mrWRDsCKgD29WAkARCjy3PMuKAzXt5k5dD8w2ztAZLvV+3ZXdL0PoCEYg9okQfXur/vCOmOBAHmg6rkspNsWhGD1YcZ+VnrbHuJLHe6sdHDCMlvn/gjXzRm526r1+Ekeuc2m57y+3M9D94q/Hu5yYSqzP2qKDn+D+e8RNbQx4Rx1b6N8cC+TEvcdPa+fpvD7gT5KsNOmseTKb1nO9RLViJf65YZxHQplb37Rs+macFu2GidaPdhKljfojhqdHuXMnwcr9R5HTo+zD58QMHwpBBfmA2rWxPfzDc/6R835idGC/HoBozYkVZHdNOvu8unqgQyTqCQbxEE5sLiG5CdwD4XJldbCi99cH77vcU2LqkFnqdUQK+TANIc41EL+1pCRt8h9IX1w+8WM1ofkz6O3miBPEY3n+arc7dCScvZ4rYgfzERC8hp8RaYD6qLQbbLzrVmo8i87IS3Xb0xXzJcVDfLvEQslnGpjZ5S1lnvUx6PlsRbqEuxlZWjQbLXyjaMiwJ7EL4reg1lbqzsbwZzXNwVJbvzM/C+u3fLvxl5QasVXUEwBW4Kha3vLOQW4/uivo0TJw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB8558.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261022113327099003)(261026135527099003)(261026121527099003)(261026130827099003)(261026140227099003)(4143699003)(11063799006)(5023799004)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MkRGWk4zallPUDREVWE1QVBWZ2NlV1ZhTUJWa3VuWUVpdmVOMzRqS056dVJP?=
 =?utf-8?B?R3RiUzZDSSs3RXRCazFzYU5kNkxBVWJvUnFtVmhwaTY3TkhuanhDVDBQa3hT?=
 =?utf-8?B?d0F3eCswS2g3Ynk5dnA5aEt4SENpWjRNcW5Gcjd2NGxraVFHS0hCNWR6eWYr?=
 =?utf-8?B?THVRa0ZpSno3NkpjMVJSMmdpdU8rWWFOQTl0WWFnU3Z3dWZJYklaN2UyM3Fj?=
 =?utf-8?B?bGZHV09ZZy9OeU0zNTdRSEQ0TUlDY0lFdXRkdmhZdWhYYURTblZ0VTVJY0ZD?=
 =?utf-8?B?ZlVlbzlIcEVtSzBsZXZsR0dVRFZ1bzhjYWJJRHV1aUhmOTN3ZkhFZm5vbnky?=
 =?utf-8?B?V3U3RlhlYXAvUk05Ri9IM0VkVWNDQUFMZ29teThsd2xWOUhXbmUxRjhiVk56?=
 =?utf-8?B?NVRvYzQrTXdBL0VVNkgySmhjSnRwMFk5VGZJdEVOeVNvSlRrb2JJdnN1dGNU?=
 =?utf-8?B?UVBWVW5KdTNnZkRqeTBxSmRRL3Q1djIyaHF4TFFtVjRhVTdSdzdnZXBJc2tH?=
 =?utf-8?B?R3hqUWxFbVhhcXdZNHBsdHM0UHdOdVR2c0svM0RIWGQzSzd2UU4xSmNDN3Iw?=
 =?utf-8?B?KzhBN0V5NWdTTDd0L0RDWFZ1ZDdsRGkrMTJzNFoyOTQrTE12OGpmTUJjVlc3?=
 =?utf-8?B?K0JsMmJOa2Z5MmE0SmxEUmpMU3haTmZLaFpGanFiMS92STRJeUVkUVN1K0RI?=
 =?utf-8?B?K01lQkJUdHlnbnFTaWZXYUdWWnZFaEJsV1BuZjlBM2xsYWsrc29HNlVQbGpn?=
 =?utf-8?B?aWxRc1AvT0o0b3ErdTBZZ3FFdW1lZGJLZzNZVG42bkkyazdUYWduWlFtOHVX?=
 =?utf-8?B?Q242dE52c1piUkxKUFlreWc3emFlRG0wZG9ETDVLUXBpbGNGQ3ZpV3dwTmZZ?=
 =?utf-8?B?R1Y4ZUI3emZXUGNUdUpObzNGOThTUTlxdkR5V3VESHcrN3pTYmplYSs3MjZB?=
 =?utf-8?B?eklOYkV1emREbkcrNXZKaXNpd0taM2xab2plUCtCUmdJdlV6cWNBQ1dqZDZx?=
 =?utf-8?B?bE5DaHlZQ1pCL2hFSDJwSll2TGZQTURNWmc5NUx4UTUrTDJRSnVQZkFwaXNu?=
 =?utf-8?B?TDNubGpPOXowcDI5WFRJUlFGVGZTZEJoVTlOMWNlZ1c3Q3Y1L2k2clA3eDhl?=
 =?utf-8?B?S0J6ZjZOeHFqM21PWDJqRGJveFNOMm1JcWJrdkdyZlhGN3k5N2k0OUNuZzh3?=
 =?utf-8?B?Q0U2R0luSS9OQlJyYThMa09yakJwYjJmQllzYVV1TDFVQkRuTWJaRTZtUFky?=
 =?utf-8?B?MWpFQnRJZFRnV3I0KzM4eGkwZHZYMUI0UVFtUHhPYS9Tdis0cFZCTWJuOHls?=
 =?utf-8?B?anVySXhzcmVVSzBXUDZzdG0xS2RMenNGUEgzb3FYWnZCM1h1bjdHeGlwRnBQ?=
 =?utf-8?B?VFExdDhDRkUrUFRjbHF1cnlkaDYxclFWcWlLcm5mYWhJbTVNU2pBUm5PU09Q?=
 =?utf-8?B?UVllb3BVdW9YSDMrRWpPOWpJMStCT0dKcFh1LzRuaFkxVW45SWEzVDNNdGNL?=
 =?utf-8?B?TEpxQUkyN3ZMbElhaVg3dmdEZVlXbFM5UFNSL1dPNGhBWVd6N0VqN0xEblVx?=
 =?utf-8?B?QThuNllIRU5qaG1EcnkzM2FmeFRIdFlXcURrWFdibUhPVDNGYlIwQUFkb1lZ?=
 =?utf-8?B?a2ZFTGpGaWN3RFduWjRNK3Qvem82RUtzczh3WGwya3VpbzdiZ0ZaSU1pTE9r?=
 =?utf-8?B?WkpGTjlJVzJ3bVE3N1Q0WWZjVzFiTzRTQXpHejJhVXBLVGdmdXBGZjZyc3J4?=
 =?utf-8?B?c1pvcHhIa21vNHd5VlljeTNOem0zTzlYZjEvQTVpVDhlaThVWnZCeG9kZDRv?=
 =?utf-8?B?MTJjQlVzeEF4K0VLYk0wc3UyMlFGQ0dib3BlMGYwb3hrc1NtVU1oOG04VWZo?=
 =?utf-8?B?ckdoR0xXVXo1SEw5NkZ0eEpaZUlnTlRtYWEvNmRjZXQ3d20zUTFnbytBWi9a?=
 =?utf-8?B?SGt5dEdJL2M3c3lzeDc4ditkWkJhYzhNckJPdklvZVV2bkZrWUE1cmlnbXRF?=
 =?utf-8?B?Qlo2ampJa2M3UmlmOTQ2VzU0QTZBOU5mdC9nWFQ3dFpCYms2YjFzVmdSK1Bn?=
 =?utf-8?B?bjNiVWo2V1oyNldhWlBBaklPUTZqQS83bmxqOFIzMHVaK2pVdEU0ZDFacTNC?=
 =?utf-8?B?Q1lhMkMxTmNPS2w1ZEhxTHZTTmQ1czlCWVdSeStGV21qS0JQaGFwdHlaWHdq?=
 =?utf-8?B?TGx3SmxxNHZiUjBMYTNTRUFkUVc0aitCSzgwU3AySFJ3OEhQQ1lBUVowT0pJ?=
 =?utf-8?B?ZWRKQ0VWcjBHbzRpa2d2UmdKcENnTlRUNlY5SEk1ZVM5Vm0wanBXS0Z5dldt?=
 =?utf-8?Q?kYfFyzRtOYhJkuhYJs?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 382eabdb-8308-482c-9f2e-08df59ebd4cd
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB8558.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:09:13.6422 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EfBOM1W1TyN5EKWKNfSI/W6WiK77QBkgdZXnfk2ipfjSMOKCCoevSBiyOy5vLOZ7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9328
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------S0ycaq0Uu2aRbWcxUb8iyqOs
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Philip

Great thanks!

Best Regards!

James Zhu

On 2026-12-11 17:17, Philip Yang wrote:
>
>
> On 2026-12-07 13:13, James Zhu wrote:
>> The CWSR TBA/TMA buffer is pinned, so it is not evicted on suspend. When
>> it lives in VRAM its contents are lost once the GPU loses power, and
>> nothing writes them again on resume. The first context switch after
>> resume then runs a garbage trap handler and hangs the GPU.
> MQD BO is pinned on VRAM, we unpin to evict it to system memory when 
> suspend and repin to restore it to VRAM when resume to keep the MQD 
> content, this is another way to handle this case.
>
> Because CWSR isa and second-level trap handler user space address is 
> not changed after resume, to recopy CWSR isa to VRAM is simpler to 
> avoid extra BO movement.
>> Only the kernel writes this buffer: the CWSR trap handler, the
>> second-level TBA/TMA addresses and the debug trap flag. Keep a copy of
>> the three TMA values and rebuild the whole buffer from kgd2kfd_resume()
>> on system resume, before the queue manager is started, and flush HDP
>> so that the GPU sees it.
>>
>> This is done once per kfd_dev, for the pdds of all its nodes.
>>
>> Until now the ioctls that write the buffer ran under p->mutex. The
>> rebuild cannot take p->mutex: it walks the process table under
>> kfd_processes_mutex, and p->mutex is already taken outside of
>> kfd_processes_mutex. User space is frozen on system resume, but not when
>> vga_switcheroo powers the GPU off and on,
> a switcheroo power cycle is the only path where kgd2kfd_resume() runs 
> while user processes can still issue ioctls, because the CWSR buffer 
> is only in VRAM on GC >= 9.4.2, so no switcheroo device has the CWSR 
> buffer in VRAM, cwsr_lock guards a case that can't happen, please 
> remove the cwsr_lock, drop all lock usage and "Hide the mapping" step 
> inside kfd_process_device_destroy_cwsr_dgpu
[JZ] Sure. Thanks!
>>   and there the rebuild would
>> race with the set trap handler and debug trap ioctls. Add a per pdd
>> cwsr_lock for the buffer, its mapping and the saved values. It is a leaf
>> lock, nothing is taken under it.
>>
>> Runtime suspend would lose the contents the same way, so hold a runtime
>> PM reference from the time a CWSR buffer is placed in VRAM until the
>> pdd is destroyed, instead of rebuilding there.
>>
>> The writes at allocation and from the set trap handler and debug trap
>> ioctls did not flush HDP either. Do it for a buffer in VRAM, outside of
>> cwsr_lock.
>>
>> v2: flush HDP after the existing writes as well (sashiko-bot)
>> v3: skip the HDP flush while a GPU reset is running, walk the process
>>      table with hash_for_each() under kfd_processes_mutex (sashiko-bot)
>>
>> Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
>> Signed-off-by: James Zhu<James.Zhu@amd.com>
>> ---
>>   drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  11 ++
>>   drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  16 +++
>>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 127 +++++++++++++++++++++--
>>   3 files changed, 147 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
>> index 2200f5c7c38d..8dc48a1eb5aa 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
>> @@ -1134,6 +1134,17 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
>>   	if (!kfd->init_complete)
>>   		return 0;
>>   
>> +	/*
>> +	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
>> +	 * it before any queue can be mapped. This also runs when vga_switcheroo
>> +	 * powers the GPU back on, and in the unwind of a failed suspend, where
>> +	 * it is merely redundant. Runtime resume is skipped: a pdd with such a
>> +	 * buffer holds a runtime PM reference, so the device was never runtime
>> +	 * suspended.
>> +	 */
>> +	if (kfd->adev->in_suspend && !kfd->adev->in_runpm)
>> +		kfd_process_restore_cwsr(kfd);
>> +
>>   	for (i = 0; i < kfd->num_nodes; i++) {
>>   		ret = kfd_resume(kfd->nodes[i]);
>>   		if (ret)
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
>> index 8eac086aa108..c5cfd2d848fd 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
>> @@ -733,6 +733,21 @@ struct qcm_process_device {
>>   	uint64_t cwsr_base;
>>   	uint64_t tba_addr;
>>   	uint64_t tma_addr;
>> +	/*
>> +	 * cwsr_lock protects cwsr_map and tba2_addr, tma2_addr and
>> +	 * trap_debug_flag, which mirror what the kernel wrote into the
>> +	 * first-level TMA so that it can be rebuilt.
>> +	 * The ioctls that write them hold p->mutex, but that does not cover
>> +	 * kfd_process_restore_cwsr(): it walks the process table under
>> +	 * kfd_processes_mutex, where p->mutex cannot be taken (the Arcturus
>> +	 * debug trap callback suspends and resumes KFD with p->mutex held),
>> +	 * and it can run with user space not frozen (vga_switcheroo).
>> +	 * Nothing is taken under this lock.
>> +	 */
>> +	struct mutex cwsr_lock;
>> +	uint64_t tba2_addr;
>> +	uint64_t tma2_addr;
> maybe rename to user_tba_addr, user_tma_addr, it's the second-level 
> trap handler that always comes from user space, tba2_addr looks like 
> copy of tba_addr.
[JZ] Sure, Thanks!
>
> Regards,
> Philip
>> +	bool trap_debug_flag;
>>   
>>   	/* IB memory */
>>   	struct kgd_mem *ib_mem;
>> @@ -1141,6 +1156,7 @@ int kfd_process_restore_queues(struct kfd_process *p);
>>   void kfd_suspend_all_processes(void);
>>   void kfd_process_wait_gpu_reset_complete(struct kfd_process *p);
>>   int kfd_resume_all_processes(void);
>> +void kfd_process_restore_cwsr(struct kfd_dev *kfd);
>>   
>>   struct kfd_process_device *kfd_process_device_data_by_id(struct kfd_process *process,
>>   							 uint32_t gpu_id);
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> index 5dc657f32d38..0f1a132ade3b 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> @@ -1294,6 +1294,7 @@ static void kfd_process_destroy_pdds(struct kfd_process *p)
>>   		mutex_destroy(&pdd->doorbell_mutex);
>>   
>>   		kfree(pdd->vm_fault_exc_data);
>> +		mutex_destroy(&pdd->qpd.cwsr_lock);
>>   		kfree(pdd);
>>   		p->pdds[i] = NULL;
>>   	}
>> @@ -1582,6 +1583,77 @@ void kfd_cleanup_processes(void)
>>   	mmu_notifier_synchronize();
>>   }
>>   
>> +/*
>> + * Make the GPU see CPU writes to a CWSR buffer in VRAM. A GPU reset flushes
>> + * HDP anyway, so skip the flush while one is running.
>> + */
>> +static void kfd_process_flush_cwsr(struct amdgpu_device *adev)
>> +{
>> +	if (!down_read_trylock(&adev->reset_domain->sem))
>> +		return;
>> +
>> +	amdgpu_device_flush_hdp(adev, NULL);
>> +	up_read(&adev->reset_domain->sem);
>> +}
>> +
>> +/*
>> + * Write the CWSR trap handler and the TMA fields. Only the kernel writes this
>> + * buffer, so this also rebuilds it after VRAM lost its contents. For a buffer
>> + * in VRAM the caller flushes HDP after dropping cwsr_lock.
>> + */
>> +static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
>> +{
>> +	struct qcm_process_device *qpd = &pdd->qpd;
>> +	struct kfd_dev *kfd = pdd->dev->kfd;
>> +
>> +	lockdep_assert_held(&qpd->cwsr_lock);
>> +
>> +	iosys_map_memset(&qpd->cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
>> +	iosys_map_memcpy_to(&qpd->cwsr_map, 0, kfd->cwsr_isa,
>> +			    kfd->cwsr_isa_size);
>> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
>> +		     uint64_t, qpd->tba2_addr);
>> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
>> +		     uint64_t, qpd->tma2_addr);
>> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
>> +		     uint64_t, qpd->trap_debug_flag);
>> +}
>> +
>> +/*
>> + * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
>> + * VRAM. kfd_processes_mutex keeps the processes in the table from being torn
>> + * down. See cwsr_lock for why p->mutex is not used here.
>> + */
>> +void kfd_process_restore_cwsr(struct kfd_dev *kfd)
>> +{
>> +	struct kfd_process *p;
>> +	bool rebuilt = false;
>> +	unsigned int temp;
>> +	int i;
>> +
>> +	mutex_lock(&kfd_processes_mutex);
>> +	hash_for_each(kfd_processes_table, temp, p, kfd_processes) {
>> +		for (i = 0; i < p->n_pdds; i++) {
>> +			struct kfd_process_device *pdd = p->pdds[i];
>> +
>> +			if (pdd->dev->kfd != kfd)
>> +				continue;
>> +
>> +			mutex_lock(&pdd->qpd.cwsr_lock);
>> +			if (pdd->qpd.cwsr_map.is_iomem) {
>> +				kfd_process_device_fill_cwsr(pdd);
>> +				rebuilt = true;
>> +			}
>> +			mutex_unlock(&pdd->qpd.cwsr_lock);
>> +		}
>> +	}
>> +	mutex_unlock(&kfd_processes_mutex);
>> +
>> +	/* The GPU must see the CPU writes to VRAM before queues are mapped */
>> +	if (rebuilt)
>> +		kfd_process_flush_cwsr(kfd->adev);
>> +}
>> +
>>   static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>>   {
>>   	struct kfd_node *dev = pdd->dev;
>> @@ -1605,6 +1677,17 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>>   	else
>>   		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
>>   
>> +	/*
>> +	 * The buffer is pinned, so it is not evicted and its contents are lost
>> +	 * when VRAM loses power. Keep the device out of runtime suspend from
>> +	 * here until the pdd is destroyed; system resume rebuilds the buffer.
>> +	 */
>> +	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
>> +		ret = kfd_process_device_runtime_get(pdd);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +
>>   	/* Allocate CWSR TBA/TMA buffers */
>>   	ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>>   				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);
>> @@ -1613,20 +1696,23 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>>   
>>   	qpd->cwsr_mem = mem;
>>   
>> +	mutex_lock(&qpd->cwsr_lock);
>> +
>>   	/* Set up iosys_map based on whether memory is MMIO or system memory */
>>   	if (mem->bo->kmap.bo_kmap_type & TTM_BO_MAP_IOMEM_MASK)
>>   		iosys_map_set_vaddr_iomem(&qpd->cwsr_map, kaddr);
>>   	else
>>   		iosys_map_set_vaddr(&qpd->cwsr_map, kaddr);
>>   
>> -	qpd->tba_addr = qpd->cwsr_base;
>> +	qpd->trap_debug_flag = pdd->process->debug_trap_enabled;
>> +	kfd_process_device_fill_cwsr(pdd);
>> +
>> +	mutex_unlock(&qpd->cwsr_lock);
>>   
>> -	/* Copy CWSR ISA to buffer using appropriate accessor */
>> -	iosys_map_memcpy_to(&qpd->cwsr_map, 0, dev->kfd->cwsr_isa,
>> -			    dev->kfd->cwsr_isa_size);
>> +	if (qpd->cwsr_map.is_iomem)
>> +		kfd_process_flush_cwsr(dev->adev);
>>   
>> -	kfd_process_set_trap_debug_flag(&pdd->qpd,
>> -					pdd->process->debug_trap_enabled);
>> +	qpd->tba_addr = qpd->cwsr_base;
>>   
>>   	qpd->tma_addr = qpd->tba_addr + KFD_CWSR_TMA_OFFSET;
>>   	pr_debug("set tba :0x%llx, tma:0x%llx, cwsr_map:%s at %p for pqm.\n",
>> @@ -1642,30 +1728,47 @@ static void kfd_process_device_destroy_cwsr_dgpu(struct kfd_process_device *pdd)
>>   {
>>   	struct kfd_node *dev = pdd->dev;
>>   	struct qcm_process_device *qpd = &pdd->qpd;
>> +	struct iosys_map map;
>>   
>>   	if (!dev->kfd->cwsr_enabled || iosys_map_is_null(&qpd->cwsr_map) || !qpd->cwsr_base)
>>   		return;
>>   
>> -	kfd_process_free_gpuvm_map(qpd->cwsr_mem, pdd, &qpd->cwsr_map);
>> +	/* Hide the mapping from kfd_process_restore_cwsr() before it goes */
>> +	mutex_lock(&qpd->cwsr_lock);
>> +	map = qpd->cwsr_map;
>> +	iosys_map_clear(&qpd->cwsr_map);
>> +	mutex_unlock(&qpd->cwsr_lock);
>> +
>> +	kfd_process_free_gpuvm_map(qpd->cwsr_mem, pdd, &map);
>>   }
>>   
>>   void kfd_process_set_trap_handler(struct qcm_process_device *qpd,
>>   				  uint64_t tba_addr,
>>   				  uint64_t tma_addr)
>>   {
>> +	bool flush = false;
>> +
>> +	mutex_lock(&qpd->cwsr_lock);
>>   	if (!iosys_map_is_null(&qpd->cwsr_map)) {
>>   		/* KFD trap handler is bound, record as second-level TBA/TMA
>>   		 * in first-level TMA. First-level trap will jump to second.
>>   		 */
>> +		qpd->tba2_addr = tba_addr;
>> +		qpd->tma2_addr = tma_addr;
>>   		iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
>>   			     uint64_t, tba_addr);
>>   		iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
>>   			     uint64_t, tma_addr);
>> +		flush = qpd->cwsr_map.is_iomem;
>>   	} else {
>>   		/* No trap handler bound, bind as first-level TBA/TMA. */
>>   		qpd->tba_addr = tba_addr;
>>   		qpd->tma_addr = tma_addr;
>>   	}
>> +	mutex_unlock(&qpd->cwsr_lock);
>> +
>> +	if (flush)
>> +		kfd_process_flush_cwsr(qpd->dqm->dev->adev);
>>   }
>>   
>>   bool kfd_process_xnack_mode(struct kfd_process *p, bool supported)
>> @@ -1726,11 +1829,20 @@ bool kfd_process_xnack_mode(struct kfd_process *p, bool supported)
>>   void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
>>   				     bool enabled)
>>   {
>> +	bool flush = false;
>> +
>> +	mutex_lock(&qpd->cwsr_lock);
>>   	if (!iosys_map_is_null(&qpd->cwsr_map)) {
>> +		qpd->trap_debug_flag = enabled;
>>   		iosys_map_wr(&qpd->cwsr_map,
>>   			     KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
>>   			     uint64_t, enabled);
>> +		flush = qpd->cwsr_map.is_iomem;
>>   	}
>> +	mutex_unlock(&qpd->cwsr_lock);
>> +
>> +	if (flush)
>> +		kfd_process_flush_cwsr(qpd->dqm->dev->adev);
>>   }
>>   
>>   /*
>> @@ -1915,6 +2027,7 @@ struct kfd_process_device *kfd_create_process_device_data(struct kfd_node *dev,
>>   	pdd->bound = PDD_UNBOUND;
>>   	pdd->already_dequeued = false;
>>   	pdd->runtime_inuse = false;
>> +	mutex_init(&pdd->qpd.cwsr_lock);
>>   	atomic64_set(&pdd->vram_usage, 0);
>>   	pdd->sdma_past_activity_counter = 0;
>>   	pdd->user_gpu_id = dev->id;
>
--------------S0ycaq0Uu2aRbWcxUb8iyqOs
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p>Hi Philip</p>
    <p>Great thanks!</p>
    <p>Best Regards!</p>
    <p>James Zhu</p>
    <div class="moz-cite-prefix">On 2026-12-11 17:17, Philip Yang wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:bb3935e5-7f87-479e-b087-63f1f4e3d3c2@amd.com">
      
      <br>
      <br>
      <div class="moz-cite-prefix">On 2026-12-07 13:13, James Zhu wrote:<br>
      </div>
      <blockquote type="cite" cite="mid:20261207181319.4089368-3-James.Zhu@amd.com">
        <pre wrap="" class="moz-quote-pre">The CWSR TBA/TMA buffer is pinned, so it is not evicted on suspend. When
it lives in VRAM its contents are lost once the GPU loses power, and
nothing writes them again on resume. The first context switch after
resume then runs a garbage trap handler and hangs the GPU.</pre>
      </blockquote>
      MQD BO is pinned on VRAM, we unpin to evict it to system memory
      when suspend and repin to restore it to VRAM when resume to keep
      the MQD content, this is another way to handle this case.<br>
      <br>
      Because CWSR isa and second-level trap handler user space address
      is not changed after resume, to recopy CWSR isa to VRAM is simpler
      to avoid extra BO movement.&nbsp;
      <blockquote type="cite" cite="mid:20261207181319.4089368-3-James.Zhu@amd.com">
        <pre wrap="" class="moz-quote-pre">Only the kernel writes this buffer: the CWSR trap handler, the
second-level TBA/TMA addresses and the debug trap flag. Keep a copy of
the three TMA values and rebuild the whole buffer from kgd2kfd_resume()
on system resume, before the queue manager is started, and flush HDP
so that the GPU sees it.

This is done once per kfd_dev, for the pdds of all its nodes.

Until now the ioctls that write the buffer ran under p-&gt;mutex. The
rebuild cannot take p-&gt;mutex: it walks the process table under
kfd_processes_mutex, and p-&gt;mutex is already taken outside of
kfd_processes_mutex. User space is frozen on system resume, but not when
vga_switcheroo powers the GPU off and on,</pre>
      </blockquote>
      a switcheroo power cycle is the only path where kgd2kfd_resume()
      runs while user processes can still issue ioctls, because the CWSR
      buffer is only in VRAM on GC &gt;= 9.4.2, so no switcheroo device
      has the CWSR buffer in VRAM, cwsr_lock guards a case that can't
      happen, please remove the cwsr_lock, drop all lock usage and &quot;<span style="white-space: pre-wrap">Hide the mapping&quot; step inside </span><span style="white-space: pre-wrap">kfd_process_device_destroy_cwsr_dgpu</span></blockquote>
    [JZ] Sure. Thanks!
    <blockquote type="cite" cite="mid:bb3935e5-7f87-479e-b087-63f1f4e3d3c2@amd.com">
      <blockquote type="cite" cite="mid:20261207181319.4089368-3-James.Zhu@amd.com">
        <pre wrap="" class="moz-quote-pre"> and there the rebuild would
race with the set trap handler and debug trap ioctls. Add a per pdd
cwsr_lock for the buffer, its mapping and the saved values. It is a leaf
lock, nothing is taken under it.

Runtime suspend would lose the contents the same way, so hold a runtime
PM reference from the time a CWSR buffer is placed in VRAM until the
pdd is destroyed, instead of rebuilding there.

The writes at allocation and from the set trap handler and debug trap
ioctls did not flush HDP either. Do it for a buffer in VRAM, outside of
cwsr_lock.

v2: flush HDP after the existing writes as well (sashiko-bot)
v3: skip the HDP flush while a GPU reset is running, walk the process
    table with hash_for_each() under kfd_processes_mutex (sashiko-bot)

Fixes: fe5966d4fdcb (&quot;drm/amdkfd: move TBA/TMA from system to device memory&quot;)
Signed-off-by: James Zhu <a class="moz-txt-link-rfc2396E" href="mailto:James.Zhu@amd.com" moz-do-not-send="true">&lt;James.Zhu@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  11 ++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  16 +++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 127 +++++++++++++++++++++--
 3 files changed, 147 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 2200f5c7c38d..8dc48a1eb5aa 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1134,6 +1134,17 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
 	if (!kfd-&gt;init_complete)
 		return 0;
 
+	/*
+	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
+	 * it before any queue can be mapped. This also runs when vga_switcheroo
+	 * powers the GPU back on, and in the unwind of a failed suspend, where
+	 * it is merely redundant. Runtime resume is skipped: a pdd with such a
+	 * buffer holds a runtime PM reference, so the device was never runtime
+	 * suspended.
+	 */
+	if (kfd-&gt;adev-&gt;in_suspend &amp;&amp; !kfd-&gt;adev-&gt;in_runpm)
+		kfd_process_restore_cwsr(kfd);
+
 	for (i = 0; i &lt; kfd-&gt;num_nodes; i++) {
 		ret = kfd_resume(kfd-&gt;nodes[i]);
 		if (ret)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 8eac086aa108..c5cfd2d848fd 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -733,6 +733,21 @@ struct qcm_process_device {
 	uint64_t cwsr_base;
 	uint64_t tba_addr;
 	uint64_t tma_addr;
+	/*
+	 * cwsr_lock protects cwsr_map and tba2_addr, tma2_addr and
+	 * trap_debug_flag, which mirror what the kernel wrote into the
+	 * first-level TMA so that it can be rebuilt.
+	 * The ioctls that write them hold p-&gt;mutex, but that does not cover
+	 * kfd_process_restore_cwsr(): it walks the process table under
+	 * kfd_processes_mutex, where p-&gt;mutex cannot be taken (the Arcturus
+	 * debug trap callback suspends and resumes KFD with p-&gt;mutex held),
+	 * and it can run with user space not frozen (vga_switcheroo).
+	 * Nothing is taken under this lock.
+	 */
+	struct mutex cwsr_lock;
+	uint64_t tba2_addr;
+	uint64_t tma2_addr;</pre>
      </blockquote>
      maybe rename to user_tba_addr, user_tma_addr, it's the
      second-level trap handler that always comes from user space,
      tba2_addr looks like copy of tba_addr.<br>
    </blockquote>
    [JZ] Sure, Thanks!
    <blockquote type="cite" cite="mid:bb3935e5-7f87-479e-b087-63f1f4e3d3c2@amd.com"><br>
      Regards,<br>
      Philip
      <blockquote type="cite" cite="mid:20261207181319.4089368-3-James.Zhu@amd.com">
        <pre wrap="" class="moz-quote-pre">+	bool trap_debug_flag;
 
 	/* IB memory */
 	struct kgd_mem *ib_mem;
@@ -1141,6 +1156,7 @@ int kfd_process_restore_queues(struct kfd_process *p);
 void kfd_suspend_all_processes(void);
 void kfd_process_wait_gpu_reset_complete(struct kfd_process *p);
 int kfd_resume_all_processes(void);
+void kfd_process_restore_cwsr(struct kfd_dev *kfd);
 
 struct kfd_process_device *kfd_process_device_data_by_id(struct kfd_process *process,
 							 uint32_t gpu_id);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 5dc657f32d38..0f1a132ade3b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1294,6 +1294,7 @@ static void kfd_process_destroy_pdds(struct kfd_process *p)
 		mutex_destroy(&amp;pdd-&gt;doorbell_mutex);
 
 		kfree(pdd-&gt;vm_fault_exc_data);
+		mutex_destroy(&amp;pdd-&gt;qpd.cwsr_lock);
 		kfree(pdd);
 		p-&gt;pdds[i] = NULL;
 	}
@@ -1582,6 +1583,77 @@ void kfd_cleanup_processes(void)
 	mmu_notifier_synchronize();
 }
 
+/*
+ * Make the GPU see CPU writes to a CWSR buffer in VRAM. A GPU reset flushes
+ * HDP anyway, so skip the flush while one is running.
+ */
+static void kfd_process_flush_cwsr(struct amdgpu_device *adev)
+{
+	if (!down_read_trylock(&amp;adev-&gt;reset_domain-&gt;sem))
+		return;
+
+	amdgpu_device_flush_hdp(adev, NULL);
+	up_read(&amp;adev-&gt;reset_domain-&gt;sem);
+}</pre>
      </blockquote>
      <blockquote type="cite" cite="mid:20261207181319.4089368-3-James.Zhu@amd.com">
        <pre wrap="" class="moz-quote-pre">+
+/*
+ * Write the CWSR trap handler and the TMA fields. Only the kernel writes this
+ * buffer, so this also rebuilds it after VRAM lost its contents. For a buffer
+ * in VRAM the caller flushes HDP after dropping cwsr_lock.
+ */
+static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
+{
+	struct qcm_process_device *qpd = &amp;pdd-&gt;qpd;
+	struct kfd_dev *kfd = pdd-&gt;dev-&gt;kfd;
+
+	lockdep_assert_held(&amp;qpd-&gt;cwsr_lock);
+
+	iosys_map_memset(&amp;qpd-&gt;cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
+	iosys_map_memcpy_to(&amp;qpd-&gt;cwsr_map, 0, kfd-&gt;cwsr_isa,
+			    kfd-&gt;cwsr_isa_size);
+	iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET,
+		     uint64_t, qpd-&gt;tba2_addr);
+	iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
+		     uint64_t, qpd-&gt;tma2_addr);
+	iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
+		     uint64_t, qpd-&gt;trap_debug_flag);
+}
+
+/*
+ * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
+ * VRAM. kfd_processes_mutex keeps the processes in the table from being torn
+ * down. See cwsr_lock for why p-&gt;mutex is not used here.
+ */
+void kfd_process_restore_cwsr(struct kfd_dev *kfd)
+{
+	struct kfd_process *p;
+	bool rebuilt = false;
+	unsigned int temp;
+	int i;
+
+	mutex_lock(&amp;kfd_processes_mutex);
+	hash_for_each(kfd_processes_table, temp, p, kfd_processes) {
+		for (i = 0; i &lt; p-&gt;n_pdds; i++) {
+			struct kfd_process_device *pdd = p-&gt;pdds[i];
+
+			if (pdd-&gt;dev-&gt;kfd != kfd)
+				continue;
+
+			mutex_lock(&amp;pdd-&gt;qpd.cwsr_lock);
+			if (pdd-&gt;qpd.cwsr_map.is_iomem) {
+				kfd_process_device_fill_cwsr(pdd);
+				rebuilt = true;
+			}
+			mutex_unlock(&amp;pdd-&gt;qpd.cwsr_lock);
+		}
+	}
+	mutex_unlock(&amp;kfd_processes_mutex);
+
+	/* The GPU must see the CPU writes to VRAM before queues are mapped */
+	if (rebuilt)
+		kfd_process_flush_cwsr(kfd-&gt;adev);
+}
+
 static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 {
 	struct kfd_node *dev = pdd-&gt;dev;
@@ -1605,6 +1677,17 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
 
+	/*
+	 * The buffer is pinned, so it is not evicted and its contents are lost
+	 * when VRAM loses power. Keep the device out of runtime suspend from
+	 * here until the pdd is destroyed; system resume rebuilds the buffer.
+	 */
+	if (flags &amp; KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
+		ret = kfd_process_device_runtime_get(pdd);
+		if (ret)
+			return ret;
+	}
+
 	/* Allocate CWSR TBA/TMA buffers */
 	ret = kfd_process_alloc_gpuvm(pdd, qpd-&gt;cwsr_base,
 				      KFD_CWSR_TBA_TMA_SIZE, flags, &amp;mem, &amp;kaddr);
@@ -1613,20 +1696,23 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 
 	qpd-&gt;cwsr_mem = mem;
 
+	mutex_lock(&amp;qpd-&gt;cwsr_lock);
+
 	/* Set up iosys_map based on whether memory is MMIO or system memory */
 	if (mem-&gt;bo-&gt;kmap.bo_kmap_type &amp; TTM_BO_MAP_IOMEM_MASK)
 		iosys_map_set_vaddr_iomem(&amp;qpd-&gt;cwsr_map, kaddr);
 	else
 		iosys_map_set_vaddr(&amp;qpd-&gt;cwsr_map, kaddr);
 
-	qpd-&gt;tba_addr = qpd-&gt;cwsr_base;
+	qpd-&gt;trap_debug_flag = pdd-&gt;process-&gt;debug_trap_enabled;
+	kfd_process_device_fill_cwsr(pdd);
+
+	mutex_unlock(&amp;qpd-&gt;cwsr_lock);
 
-	/* Copy CWSR ISA to buffer using appropriate accessor */
-	iosys_map_memcpy_to(&amp;qpd-&gt;cwsr_map, 0, dev-&gt;kfd-&gt;cwsr_isa,
-			    dev-&gt;kfd-&gt;cwsr_isa_size);
+	if (qpd-&gt;cwsr_map.is_iomem)
+		kfd_process_flush_cwsr(dev-&gt;adev);
 
-	kfd_process_set_trap_debug_flag(&amp;pdd-&gt;qpd,
-					pdd-&gt;process-&gt;debug_trap_enabled);
+	qpd-&gt;tba_addr = qpd-&gt;cwsr_base;
 
 	qpd-&gt;tma_addr = qpd-&gt;tba_addr + KFD_CWSR_TMA_OFFSET;
 	pr_debug(&quot;set tba :0x%llx, tma:0x%llx, cwsr_map:%s at %p for pqm.\n&quot;,
@@ -1642,30 +1728,47 @@ static void kfd_process_device_destroy_cwsr_dgpu(struct kfd_process_device *pdd)
 {
 	struct kfd_node *dev = pdd-&gt;dev;
 	struct qcm_process_device *qpd = &amp;pdd-&gt;qpd;
+	struct iosys_map map;
 
 	if (!dev-&gt;kfd-&gt;cwsr_enabled || iosys_map_is_null(&amp;qpd-&gt;cwsr_map) || !qpd-&gt;cwsr_base)
 		return;
 
-	kfd_process_free_gpuvm_map(qpd-&gt;cwsr_mem, pdd, &amp;qpd-&gt;cwsr_map);
+	/* Hide the mapping from kfd_process_restore_cwsr() before it goes */
+	mutex_lock(&amp;qpd-&gt;cwsr_lock);
+	map = qpd-&gt;cwsr_map;
+	iosys_map_clear(&amp;qpd-&gt;cwsr_map);
+	mutex_unlock(&amp;qpd-&gt;cwsr_lock);
+
+	kfd_process_free_gpuvm_map(qpd-&gt;cwsr_mem, pdd, &amp;map);
 }
 
 void kfd_process_set_trap_handler(struct qcm_process_device *qpd,
 				  uint64_t tba_addr,
 				  uint64_t tma_addr)
 {
+	bool flush = false;
+
+	mutex_lock(&amp;qpd-&gt;cwsr_lock);
 	if (!iosys_map_is_null(&amp;qpd-&gt;cwsr_map)) {
 		/* KFD trap handler is bound, record as second-level TBA/TMA
 		 * in first-level TMA. First-level trap will jump to second.
 		 */
+		qpd-&gt;tba2_addr = tba_addr;
+		qpd-&gt;tma2_addr = tma_addr;
 		iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET,
 			     uint64_t, tba_addr);
 		iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
 			     uint64_t, tma_addr);
+		flush = qpd-&gt;cwsr_map.is_iomem;
 	} else {
 		/* No trap handler bound, bind as first-level TBA/TMA. */
 		qpd-&gt;tba_addr = tba_addr;
 		qpd-&gt;tma_addr = tma_addr;
 	}
+	mutex_unlock(&amp;qpd-&gt;cwsr_lock);
+
+	if (flush)
+		kfd_process_flush_cwsr(qpd-&gt;dqm-&gt;dev-&gt;adev);
 }
 
 bool kfd_process_xnack_mode(struct kfd_process *p, bool supported)
@@ -1726,11 +1829,20 @@ bool kfd_process_xnack_mode(struct kfd_process *p, bool supported)
 void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
 				     bool enabled)
 {
+	bool flush = false;
+
+	mutex_lock(&amp;qpd-&gt;cwsr_lock);
 	if (!iosys_map_is_null(&amp;qpd-&gt;cwsr_map)) {
+		qpd-&gt;trap_debug_flag = enabled;
 		iosys_map_wr(&amp;qpd-&gt;cwsr_map,
 			     KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
 			     uint64_t, enabled);
+		flush = qpd-&gt;cwsr_map.is_iomem;
 	}
+	mutex_unlock(&amp;qpd-&gt;cwsr_lock);
+
+	if (flush)
+		kfd_process_flush_cwsr(qpd-&gt;dqm-&gt;dev-&gt;adev);
 }
 
 /*
@@ -1915,6 +2027,7 @@ struct kfd_process_device *kfd_create_process_device_data(struct kfd_node *dev,
 	pdd-&gt;bound = PDD_UNBOUND;
 	pdd-&gt;already_dequeued = false;
 	pdd-&gt;runtime_inuse = false;
+	mutex_init(&amp;pdd-&gt;qpd.cwsr_lock);
 	atomic64_set(&amp;pdd-&gt;vram_usage, 0);
 	pdd-&gt;sdma_past_activity_counter = 0;
 	pdd-&gt;user_gpu_id = dev-&gt;id;
</pre>
      </blockquote>
      <br>
    </blockquote>
  </body>
</html>

--------------S0ycaq0Uu2aRbWcxUb8iyqOs--
