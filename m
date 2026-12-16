Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E5E606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o9qcikUe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1D07112A4D;
	Wed, 16 Dec 2026 15:52:22 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012027.outbound.protection.outlook.com
 [40.93.195.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6358112A47
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:52:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ATSBCPAMj42O+kHy8RwAeGZ6NjcsmR+nQRWTL5iZu67Us86ObY49xbOMIZx1KlFyMeqRSlnfUrr06i4rcscGSNJ0zk7Yd/ddu0dP0uDU/7NRYbFodyI2q+Ue+JLZCBpA/xc8REQrH89283mfIUo0lv5kisJ4z7RjAurS/xoMa513VSohyd7fdYvDtZF2X290RLLqfwE5p1Y5/7grC+QGNWBTh7S7a7PJMppRxSlo+fuCY8G+7MUB+kdUFlGHtb4s9e1twocYdLDaAVtV+EcqS0wXfqj/czpj252u/8VSvn2blx8C91xnrBWlp5QrWeB11na7RJAIkbt1wAR6Uy5oBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u+dh4y0I8dY1Vzedp5BOhAJ9s0AzSxfN+a84P/qXix0=;
 b=rsv263GTqsdksQnGTe+lmCCqB6oXC6kxjhWb39IZ2RYVknSHpagnq358H05QnoWL8BiGjj8DiLPV0epNZd3iVl+p1T9XwadRGg3IjnNro606vA0Oj77cPAT4TkyyUwuaufv/tjQ1FbWAZ1Li/AQW1V0J5PhgdAHK39qOicGo/VGXi2n7C2fyRWj5js+jkCk7xFwrmqvAhQQ//2c/4LfX0NrJ+xCNehNPWLJeXBvcj20M2eaSri3uYYohLcvAinDPbkC2oYmkFZeOwgpSLQ4xHoYEuwQ9zS3UdXuYicCOr8kbU5tNRA75tb3aXrKHHAWebkXEzj77cRQ4aAcIVPAxXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u+dh4y0I8dY1Vzedp5BOhAJ9s0AzSxfN+a84P/qXix0=;
 b=o9qcikUeAHOEGlWj9ZmL0BIEzoDPeCAoalMxWpXuZlRdlCz3RPOOrkEWYs3SWqsgFv/DS1lBBirdtsdyMpXZtRhFSvknj89Jp+Xi6hussvuNcLq5ccNEo7t6TvGFr3HJ3JAcWS16qMNdThNbvtlh8XnYdEwLqSuSslbblGHeJsY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by CY5PR12MB6456.namprd12.prod.outlook.com (2603:10b6:930:34::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 15:52:06 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Wed, 16 Dec 2026
 15:52:06 +0000
Message-ID: <efb44f13-883e-4622-82a2-dc5a25850964@amd.com>
Date: Wed, 16 Dec 2026 10:52:03 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/amdkfd: add a secondary local memory pool on APUs
To: Mario Limonciello <mario.limonciello@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Satya Devineni <meghasri.devineni@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>
References: <20261213194302.42173-1-meghasri.devineni@gmail.com>
 <ccefe090-27cd-418a-bdcd-5c721472f8c3@amd.com>
 <38b7dd5f-727e-45eb-af77-7a68c532ac2c@amd.com>
 <582d4625-a5a9-4c6a-bfbb-c1b48bd046c4@amd.com>
 <4503839c-3e92-4d54-b551-2ec4b32cbd39@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <4503839c-3e92-4d54-b551-2ec4b32cbd39@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0423.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::13) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|CY5PR12MB6456:EE_
X-MS-Office365-Filtering-Correlation-Id: f75b975a-1971-49fa-23fd-08df5b8c8917
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261021121427099003|261021123027099003|261009223027099003|261022113327099003|261022075727099003|261022105027099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info: /yCIzXd8U4+WSoYr6MF0AlifV7+6g3uixWUz2TrNKFieOU3kiprOTYyFcZStXaxy064tvzPm4jVTzplxMbOodtoUN75PotBb2E2uFv2fKib8iOWZ4hhu2IfCfT9NXkmk6WEJH+KBGPi4kBEVL6vRhk5TOP/0GoFgDp/47r7dDufrZnI2TRMJAC794D2BUZrCx+3Bt9QgO2e3Zh8kyj7OnSRWGH6jz3FwQXk32m9h5B/uKzngJCMdKmY6j2Zcwgnnl4BSRbcCm1JmoF2Q/HRMT4K2ei+Q6KxYc0xnsARPbN6crPAVEvvC8akpXOljEUoXx0p/CtJ7jNlFzD9Fjrb5gRUuRceX8NURFXqP/UQNpSZomvMcNr0+U3qb97cX3FnOgG86UTfwM48f7E2pIo8/C7PYt7OimUzM/yZB7PXDkg73BmvYFY+6BkON169Ounm7asKw/czTk+7rtZQH4tHqjTAgt6PAuBlaloaNySaMxfItZRvjyiUt9G8gQe4cBrd+2soqZfW8KuztInLjKr3/mXY58hO9eBbN9stk+cCZVcrbVWzdHg/pmGzFz305SMhNUXuCoHOtpLOHml/aIHwAjAKvc02EU8UPPAxzpPd+Skm56zWjqXZULkA5SRL+YTrBcLqPNmY2kCsyWnIzSOTd4vy5+fd2reomv69R0sHPx6g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261021121427099003)(261021123027099003)(261009223027099003)(261022113327099003)(261022075727099003)(261022105027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102130727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SGhXaTJNWjBib3p5amFNYmhSbDNpVmpncHZwTlBoL2xJWDVtYUNoTGhNR3gr?=
 =?utf-8?B?UTNDQUptZGhieGdXRVlRdGdwdC9aOUJqUFBQK1YyN2EwQXBKbXc3K1ovUm1h?=
 =?utf-8?B?bmpTenpISjlrbXdMVFhSSXJtek0rY3Y0aWxzdEVBYmFlTW9LS2d4RVNUdkN2?=
 =?utf-8?B?bDRQdWNhT0cyeFUzUnJtL3NEcHBEZWxZaHFLL2thaXFubmZQQTY4V1kvOWRy?=
 =?utf-8?B?OWNXUldtaFJ4aVFacUwxUUl5S1ZOWnB2TW54aGFlNFpnb3lQcXRQZGxaRFRv?=
 =?utf-8?B?aWxHK3F5bHVLSEQ0V3VQaUwxUlAwZTNLSnFEcGdvaWRGdjU3VnJYQmdDU1lX?=
 =?utf-8?B?Z2w2YkRUMTVkbERkNlVEbTRYVzd1TlA0YUZmUHRPb1g5OXp4WUlQREhIVGg2?=
 =?utf-8?B?Y21KYjNtcHZGMVQ2aXdKc2sxS3ExMjhUVU9ZTVhtTElucThvNEJkU2g0K2xy?=
 =?utf-8?B?elBpVEoxREJ0TWZGWXJHQUNXT0NLckcxZ1Z0b3MvSXVGSURpNE9xZ2ZQR09Q?=
 =?utf-8?B?ZytmMGhoaVZMamJrdDJIL1J6amtobG9saHhMa1UxZ2RNWWM1T2hNSU1ybnJO?=
 =?utf-8?B?Skk1QzFFa2h4QkdnZTRidkcxQklrYmhNRVB4SWdKVHdYTzBXdzU0MWl0S3gr?=
 =?utf-8?B?M0F5dzIyRExOT3Bua20ra1hUdU1ETDNrTTJuY1FKY2lqL1UvUmZHVzE2aC9D?=
 =?utf-8?B?Zk0xaFRaUjNJaEtGd1Jjb0pCUEVLWWF2bm0xSGNpbk1OR2VTMVlDUHhORW9o?=
 =?utf-8?B?VkhEWXRGQTRPLyttQTZ4Y1lucUYyOHhaNHRnd0xuTHZJYTdyRkg0NEppSDFh?=
 =?utf-8?B?all0ZC9Kb1A4d0VMTGV6YTN5cGhuZmgrUkNwZi9CK2hNQ3dKSzlCeEh6cFpK?=
 =?utf-8?B?OFlQcDNGVG1pWEo4Si9CVzR2WHVEZ0dqamJHTlkwS0xHWXNia3hWaHJPTDM3?=
 =?utf-8?B?bVBDNUN6cnRyM2FKVnI4aWF5eGFLYStCQ3ZmQUhXeEVXTGQ1YmN3eVJvLzlP?=
 =?utf-8?B?VWQzMTlEUFY1b2hXSWRlSDM0dUM2M2Iyd0ltcDA1VnZBNCtvOEdFYkN3aG5I?=
 =?utf-8?B?d05jWkxhZ29leHFOY3BpeGozOVV4cld1dFgwT1Z5UFVXWW5qSzY5Y0pWNkh4?=
 =?utf-8?B?WVUyK2ZJNGhmc2JnWGRBVEZlZWJHUmhrOTIzbGttWSt5Q3g4SGRVMERqaDdX?=
 =?utf-8?B?TFpBOUJ4dHhJa1Q5bFh1c05NR1BBZ2RielAvWXZMdGRJcTFzdXZGV1huNkho?=
 =?utf-8?B?c0szWnZTVVZZdE92Ull5ZlpqZG5hU2lUYTF2UjByV0hWTk93cXkzQWhzd2pP?=
 =?utf-8?B?YnMzQm9neHpFTVRRZXdsaUVGaURHVWFsQUtJTC9SVVdrdkthTzFRSmo0K21D?=
 =?utf-8?B?YldxSFR4L05kaFZ1NXVFYlZYOW1nVi9yMDBVOHRnb0JTMjYzMUVqWFBtMjND?=
 =?utf-8?B?bXJITVlOZ0c3b2tJbnpocEgrby9vMGR1OCtTZzVKWUpINCt6SVBPMk8xWTRp?=
 =?utf-8?B?M0ZxQmgyVTcrempITDJwSnJFeTNSTmJLbHpOYlMvbFA2V3VzajRWbFNZTHVh?=
 =?utf-8?B?VDBvcTdQSHRjRllSVzNhSWtqNjhqeis1Z0tncERMVjRzYjVXcEE0Q1pzczV0?=
 =?utf-8?B?ZlJxUml5c29uZlFveEhGb0JKdjcweit2SVJGVzBNTm9KOVdveHJEWHhRcWJJ?=
 =?utf-8?B?enlqVlkxVXZ3blVtcUIvcUFtYzBNZmFDRVE3MjgyVERteHBSVjk4K2tyalZm?=
 =?utf-8?B?cXQwQTBDRHpsWTlER1JwMG5sbzBwTVBqRTBGOXgzRjBtSnVSTHhXK21KdDRD?=
 =?utf-8?B?UWRvYTFxNERaRmdWaE5ibHQrM1hHOStoMGJHaUhpeEt1QS8xWkQxT1JjUVM2?=
 =?utf-8?B?Nk05TXJnb3N5V0NHdXVvYytKT0lLZUM3aFBQdXBKMEJ6dk81OThQbGowaHlS?=
 =?utf-8?B?d3ZTaTA0Z0FpNTUzcUpZWGxHUncwbW5ZbW42c2FXZERnNXZqQTVyUUV5cEkz?=
 =?utf-8?B?M29UZ3RicEJrck9TVXlHbXRKTGFoSWswVDEyUDFqTGEyWTVIMWlBY3hGRGx1?=
 =?utf-8?B?SGt4Wmc1ejh4VjlmYm9TWEVtanV6M1FIYVFNS29iRnBmdHFISGUvc1YzZVZx?=
 =?utf-8?B?OFovSWNGN1lqSmMzRzdzT3RlYzh1Vnh2c2swUmpGMCtlUDhSQmNCa3BtVlpU?=
 =?utf-8?B?eVNXbVd2TlNjc05oM1VjZ0M2K0lBbDZxaG9GejM0L2ZMNnJCM3JqNS81eXgz?=
 =?utf-8?B?UEZJVXR5dTF0VUV0L0NSU01oNnhRNndmNUp0Q3p6NEtISHljZUpPTGJwZFI2?=
 =?utf-8?Q?mAq8wjEbz2Jdkz6kzp?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f75b975a-1971-49fa-23fd-08df5b8c8917
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:52:06.4802 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d9T6cDNvecyIMxrwSaaUyCUBB45gBq3vAADB5tNZeUMijX7OU1icY0a3muHoGV+Bb53Ba76/KWj+r63YsV3QXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6456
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 09:07, Mario Limonciello wrote:
>
>
> On 12/15/26 02:39, Christian König wrote:
>> On 12/14/26 15:33, Mario Limonciello wrote:
>>> On 12/14/26 05:13, Christian König wrote:
>>>> On 12/13/26 20:42, Satya Devineni wrote:
>>>>> On APUs, KFD local memory is either the VRAM carve-out or GTT, 
>>>>> whichever
>>>>> is larger. A compute buffer cannot use the other one.
>>>>
>>>> Yes it can, over allocation of a pool is perfectly supported by the 
>>>> kernel but intentionally blocked for KFD.
>>>>
>>>>> Large language
>>>>> model weights often do not fit in either pool alone. Example: 
>>>>> Strix Halo
>>>>> (gfx1151) with a 64 GiB carve-out and 31 GiB of GTT. llama.cpp's HIP
>>>>> backend puts the weights of Qwen3.5-122B (Q4_K_XL) in one 71 GiB
>>>>> allocation. It fits in neither pool, so layers go to the CPU. The 
>>>>> same
>>>>> model loads fully on the GPU with Vulkan, and with HIP on Windows,
>>>>> because those use both pools.
>>>>>
>>>>> This series exposes the smaller pool as a secondary local memory 
>>>>> pool.
>>>>> User mode selects it explicitly:
>>>>
>>>> Absolutely clear NAK to such hacks.
>>>>
>>>> If you don't want the over allocation be blocked on KFD then 
>>>> disable that instead.
>>>>
>>>> Regards,
>>>> Christian.
>>>
>>> I don't think it's just about overallocation of the pool. Userspace 
>>> needs to know how much is really available.
>>
>> It does, we have well defined DRM render node interfaces for that.
>>
>> So you can query things like the size and usage of the VRAM and GTT 
>> pools and on allocation time even specify VRAM|GTT as flags for the 
>> allocation and the kernel will do exactly what expected here.
>>
>> The problem is that KFD came up with their own interfaces and memory 
>> allocation model which roughly matches the model used on Windows 
>> instead of that used on Linux.
>>
>> But that memory management model on Windows is running into the exact 
>> those issues now and on Linux we are in the process to completely 
>> deprecate the KFD interfaces.
>>
>> So yes the kernel driver can perfectly do all of that already, it's 
>> just that ROCm doesn't make use of it.
>
> Got it.  This series should totally be discarded then.
>
>>
>>> If you have a 192GB system and configure carveout to 32GB then what 
>>> will happen is that you get 160GB system memory.  This would mean 
>>> that KFD advertises from the 160GB pool (we have a path that offers 
>>> the bigger of GTT or carveout for APUs).
>>>
>>> Userspace would think it needs to work from that pool, since KFD 
>>> wouldn't spill over to the 32GB, so you'll be limited to what those 
>>> models could load.
>>>
>>> Satya and I did talk about this and it doesn't seem to be only a 
>>> kernel change to offer the bigger pool.  ROCm userspace shouldn't be 
>>> trying to make the bigger one shot allocation in the first place.  
>>> It should do smaller chunks like Vulkan does.
>>
>> Yes that is also a problem. The issue is simply that ROCm doesn't 
>> know which resources might be exporter to other drivers and therefore 
>> need to be backed by a single allocation.
>>
>> All of this is currently WIP and driven by Jenny kernel interface 
>> unification project.
>
> Ah, I didn't realize there was something like that going on.  If the 
> render node has everything needed why does rocr-runtime still talk to 
> kfd?  I would think just pure userspace changes switching that to 
> render nodes would work.

I don't see why you need a secondary VRAM pool in the first place. The 
existing KFD API can already allocate GTT BOs. Or create userptr BOs or 
SVM mappings, which is the preferred way to map system memory without 
running into the TTM pages limit.

Regards,
   Felix


>
>>
>> Regards,
>> Christian.
>>
>>>
>>>>
>>>>>
>>>>> - The topology reports it as a separate memory bank with a new heap
>>>>>     type, HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY (8).
>>>>> - KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY, together with
>>>>>     KFD_IOC_ALLOC_MEM_FLAGS_VRAM, places a BO in it.
>>>>> - AMDKFD_IOC_AVAILABLE_MEMORY reports its free memory when
>>>>>     KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY is set in the former pad
>>>>>     field.
>>>>> - The KFD ioctl version becomes 1.26.
>>>>>
>>>>> Patches 1 and 2 prepare the accounting, with no functional change. A
>>>>> VRAM-flag BO is charged by the domain it is placed in, and that 
>>>>> domain
>>>>> is recorded in the BO. Patch 3 adds the pool.
>>>>>
>>>>> Design choices:
>>>>>
>>>>> - The primary pool does not change. Old user mode sees the same bank
>>>>>     sizes, the same free memory and the same gpu_id as before. It 
>>>>> ignores
>>>>>     the new bank.
>>>>> - There is no automatic fallback between pools. Allocations 
>>>>> without the
>>>>>     new flag are placed as before.
>>>>> - One BO is still in one pool. User mode splits a large allocation 
>>>>> into
>>>>>     several BOs and fills the primary pool first, then the 
>>>>> secondary pool.
>>>>>
>>>>> User mode: libhsakmt.
>>>>> - Split large allocations: 
>>>>> https://github.com/ROCm/rocm-systems/pull/18260
>>>>> - Use the secondary pool: 
>>>>> https://github.com/ROCm/rocm-systems/pull/18301
>>>>>
>>>>> Tested on Strix Halo (gfx1151) with a 64 GiB carve-out (secondary 
>>>>> pool
>>>>> = GTT) and with a 32 GiB carve-out (GTT is the primary pool, 
>>>>> secondary
>>>>> pool = VRAM):
>>>>>
>>>>> - A standalone ioctl test covers topology, free memory, allocation in
>>>>>     each pool, invalid flag combinations and accounting after free.
>>>>> - kfdtest KFDMemoryTest.*: same results as without the series
>>>>>     (FlatScratchAccess fails on this system with or without it).
>>>>> - With the libhsakmt changes: single allocations up to 90 GiB (64 GiB
>>>>>     carve-out) and up to 74 GiB (32 GiB carve-out), with data 
>>>>> checked.
>>>>>     HIP IPC of a BO in the secondary pool works. Several llama.cpp 
>>>>> models
>>>>>     load at the same time, across both pools.
>>>>> - Stock ROCm 7.2.1 user mode on the patched kernel reports the same
>>>>>     memory as on an unpatched kernel.
>>>>>
>>>>> Mario Limonciello (2):
>>>>>     drm/amdkfd: charge VRAM allocations by the domain they are 
>>>>> placed in
>>>>>     drm/amdkfd: factor out the BO create flags for VRAM allocations
>>>>>
>>>>> Satya Devineni (1):
>>>>>     drm/amdkfd: add a secondary local memory pool on APUs
>>>>>
>>>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c    |  32 ++-
>>>>>    drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   5 +
>>>>>    .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 242 
>>>>> ++++++++++++++----
>>>>>    drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  24 +-
>>>>>    drivers/gpu/drm/amd/amdkfd/kfd_crat.c         |  19 ++
>>>>>    .../gpu/drm/amd/include/kgd_kfd_interface.h   |   1 +
>>>>>    include/uapi/linux/kfd_ioctl.h                |  12 +-
>>>>>    include/uapi/linux/kfd_sysfs.h                |   5 +
>>>>>    8 files changed, 281 insertions(+), 59 deletions(-)
>>>>>
>>>>>
>>>>> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
>>>>> -- 
>>>>> 2.43.0
>>>>>
>>>>
>>>
>>
>
