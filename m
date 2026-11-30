Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E80606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 20:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ADSjNZAd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BF0C10F425;
	Mon, 30 Nov 2026 20:19:02 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012021.outbound.protection.outlook.com [52.101.48.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D042B10F425
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 20:18:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XASa0GVAPD4Vz6uxL4C85wSnwg0mKDC7ybeJ+RZYcU4UB05J6SNGNP/bIGGQJwS5KfgFEo8mwStg3mBGQw9GFDS/LtbB53gAheKl8JeyloGXCsG3RN1Sajbms3i17BHRNwW8qZIgeuuVjZ+0xXzY5uIJBehL3/dk5WcK9WvewCjO/+veHZ4N4Q/2GNvXSU0LT6pdgqH/gdXbahpGZE+mTdwBTprIgz3xxczsUlQuuk/CrIVHYkbPkxcCJO5CvRo5Ck7MsKNDRpjNxUKyqCa9AiKKW01gz8z1CJl3DNlsnmMrhueZGNcat8Bafk1f35TpGe2mgm2feIpMloAEaRxWRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zQuZXV0s2nJ/fFKQcO5pA0hXs3j/4W+I4AYpQt4dNU8=;
 b=xy5wczi8+Ff4qWEhY8hZaC2REaJuyg8h3w3yEXFwSa5+nfXIF8pqQFJsv7Zf/nqokYDrLrt+VBYYtnLYiLkZpPQjBKrwe18mEmJ8DOgrS8ddZjtRn7Zk4FwMwfadAhb2nU4uxsZAnsB6UQfIGl2q0o+UyomuTEy99gWa6jF8TGR5g9p3R3nE7/oCw5a9tDJyFm7lGt/sBUE6/sbNADzloiLVo+XBoaiwpvCPpjehAaLgnukPtvoQAIcdm6X/4lobqdTjazIdtUuv/SFzBg6UmToVztrLtpaCrywu5o7P6yXQNwT6dow1h7nqCeTTKBC8XG99DU0jqa5I795KABGlQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zQuZXV0s2nJ/fFKQcO5pA0hXs3j/4W+I4AYpQt4dNU8=;
 b=ADSjNZAdALNjdb1mZxmgmJWbheWrcInf8+cp5AbeMilO/AGqm9GQEFPSGsbjwzlOFlAGkaqLXzibZvfRhgwwhHqsbDsYQr5snCNgTLhMwrXsSybwcf41UO5rbrPhd7cb++SCIuv9SsKd1CPNfgwdkquTZhQSpmRE1jv7M7w3Xn4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5336.namprd12.prod.outlook.com (2603:10b6:208:314::8)
 by LV3PR12MB9260.namprd12.prod.outlook.com (2603:10b6:408:1b4::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 20:18:52 +0000
Received: from BL1PR12MB5336.namprd12.prod.outlook.com
 ([fe80::576a:69b5:929c:8640]) by BL1PR12MB5336.namprd12.prod.outlook.com
 ([fe80::576a:69b5:929c:8640%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:18:52 +0000
Message-ID: <7f55a7a9-12c3-446f-b33f-c281aa40e5dd@amd.com>
Date: Mon, 30 Nov 2026 15:18:46 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocation
 across engines
To: amd-gfx@lists.freedesktop.org
References: <20261102154823.20736-1-jinhuieric.huang@amd.com>
 <c1fa1903-0822-4a2e-85a0-12c0244569ed@amd.com>
 <eb4995f0-4c57-455b-b081-46446cf8bfc1@amd.com>
Content-Language: en-US
From: Eric Huang <jinhuieric.huang@amd.com>
In-Reply-To: <eb4995f0-4c57-455b-b081-46446cf8bfc1@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DM6PR05CA0044.namprd05.prod.outlook.com
 (2603:10b6:5:335::13) To BL1PR12MB5336.namprd12.prod.outlook.com
 (2603:10b6:208:314::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5336:EE_|LV3PR12MB9260:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ee18748-8e42-4dd5-2ce1-08df4f1f26bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|261028144727099003|261021123027099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|10067099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: DL3ta1O3zboayIbmWKXB31p8f2yKgpc/NcCEa5bSoIN71I3sPZLPZaoPJ0jSzuOVfKY1Lb+wSkweXbgrtoxL8dCrL9T/a7XHOngIdRT5l/w6RlJqiSALZ86aRAgoBGcc4zJqVoaypMc1bfoosncCg39GFv2emJoPgVg00rXrr65Kf42x7ulxK/tOAzckcn0c3+W1tjqgGiTKffOrFfIf4IX0xOEaN81SG7XgaYFag2tNOhfBuIwwTDl1ZjRRnfJoThbLDUDWZKjfea0B2Tq80WaT0xOvLKU5fJVRw9MADfcKzDRjTAhl0i2i9qL6TewNX8pRZbm79HuGpSnDDuYiHMtt6qlUk1waOUY7wPFv9sWHS/4xTB4QwYJFG/j09xcfg8pKGRCoBRdzqjkM4nHnQ8g5PaETj4+Gc8XqvErAMBZwqnLSfmu7NVbaPIrG683kTLKe/Hhf1bs0/LxC2Yj7K+uza2s090y2miU2jgRrvjnZgpug5zmC/uv7ccvQioydqCEbV1G/cKrEGA3pN5UVC/jPLZrUT9TXCDz4JNW7UhA08f6kgAOCF5npKYeeLrerA5/9pAvpye9Yxz6KgDH86gO8MU9HYGHlZN8ClMX59liXzXKndpwgqv0kTTmCe7mn0t2LQUVxE0RzNNyBppz/VjpB8FzNK0zmdrukRfqXPGs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR12MB5336.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(261028144727099003)(261021123027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0t3Z25YQjR1eWp3NXpTUmtsc3ZiWlQxSEE2SDhKV0ZIWE1oRFBxUzdnWEZP?=
 =?utf-8?B?cmEwN0J4MmZKcEdlM3RnT0toYXI1eVQ1QmNkZTlsMTlURmxPSng3cERUejRy?=
 =?utf-8?B?aE11SUw2dmNFZjBYaEFpeVExM1pUMkR1MVRZRWtmeEpQRjZyTlViRzJvS1N0?=
 =?utf-8?B?UmNVQWxzMkE0eE5zKytrV3B3T2UzK2NKTjFuR0hiazBEUjVFWDVBOEJtNmIy?=
 =?utf-8?B?eEdITU5lRVNQN24xM0grSENkVFRTajYrWkFmakVhS2RldHVob3p4eTVDM0h1?=
 =?utf-8?B?L083TVkwK0JvcmNVWEtaMUhmeVVYUzByTGNEVWZrbUsrWmIxL2lCYWJMbnRl?=
 =?utf-8?B?QkNIa2o4KzZxUURSVkc1WXdSd3lLZGFyNVZaNmxiUUptZkNjVXNFQTdqWUFm?=
 =?utf-8?B?RS92V0sxNzU0b0VYT285cWlxVlZqRVEvMVFubEtpa3FEemxKR2ZzZDZQTWs3?=
 =?utf-8?B?cE1QZVRNck1UYnJ1NmZNMVhxdDhwTzZOSkhELzlhc3NsdldzbFZaYm0reWYx?=
 =?utf-8?B?NW9SZ2xSb1EvOVV5OFlGLzdOeTcwOUsxY1ZWTkJhZUJZanFjWDc1ZVVJN2Ex?=
 =?utf-8?B?VWxrUXlaUUZMWS9IV2czam1iSjd5QUp1enRvT0RKVmpzdUZ3MC9QVXMraDRL?=
 =?utf-8?B?Qy9pa3c5c2NGWmVzeUpyenJ6RXdQdmgwRnlxYUtueVFWU2cxZDI0U1lTNDdO?=
 =?utf-8?B?YzNkUENxcEE1SldZTGZudzdWN0duYVhsRnFPM1hUNktYSmFRZm0wU09IWnBP?=
 =?utf-8?B?dk1FSUNWcDlsU2VQYXNybVNTeXZXMXNKSDJxRjE0dXdIak1CRU9CbGVHRGJC?=
 =?utf-8?B?YURwSEcwNUlNNW5sNlN0c3MrOE15MmlKTFhzRjd4Q3p5ZzlXbWhvQ0E4anpw?=
 =?utf-8?B?bGxJK0FuK3RnZ29WeFUyQTIyaW1ZdHFOZ0o5SlNDZ1FLYnJ1ZS9GV2RsMkQz?=
 =?utf-8?B?a0s2ejNRNlV2Z1Y1S2c3aWVzZXRBbWZldk9vbkpsamNPamlrVkRkUzJkaEg1?=
 =?utf-8?B?dC9DOTFLWWZEOVNwQmhjaFRzN1p3RCtIeVhoZklEYmxSdkJzaXVhZ1RPN0hn?=
 =?utf-8?B?ZXBCTE5VcmdWMGhuOHZaOUZFOHpwYlhTUmkxLzV0di93MGJHbUFjMCtRMU5U?=
 =?utf-8?B?NjlaZ3dCVTJSeldnZXlXM0UzNkJyd1ArWGRXY05SSVp6cDQxSThYVTFiWW9m?=
 =?utf-8?B?Mk1KL3NzWTNOVFRxb0JkSHVOY3hadnZuaXdFUE04VUk2aWlsWGs5R2srMWxT?=
 =?utf-8?B?SkRYZDRuYmNMUm1LUi9POE8rcFJDWGJzMVBDdjlGRGVDQ1dYYzVpZ3BlaS9x?=
 =?utf-8?B?NEIrR2ZGd0gwYzdncklJTE1GTVdDUnlGRGZzMlk4Z3lWRkJlRFpVWWZpRWc1?=
 =?utf-8?B?ODNWeVNCVi9RcVAvVG9KOFQwOGpONDFZZnk4QVNkdWlTUjkxMHg5K0c2ZXh0?=
 =?utf-8?B?S3FVUXNLNzNONzR1TlNZREVkRzhjazBFQnpndUJmODZnVmh0RDRFWnJLT1Ez?=
 =?utf-8?B?NitqN3pnWUllV0Q1Y1c1WlhvTk9tTnZpT0w5UHRtNUxhTnowWi9MT1QrMHNB?=
 =?utf-8?B?MW5oOGFJaFcvM1psbGNqN0xHWXN6NDE1MUwvcjZ1ZTZ5UkNhaVNuWHVuMm1R?=
 =?utf-8?B?cEV3RDZpQS9nVlRGMHdKdVNvQVpEZGQxbWs2R1F5RWR1aGo3bElSbUZKUUFQ?=
 =?utf-8?B?bnd0ODJEek05eTBPaGtEUk02dTgybW5oSnEvSTFDbkNXUTJWb2s4QTVBOEJx?=
 =?utf-8?B?U3dkL1lCVTZPN0JhYmZmTDUramlGY3FVa2EvTXovS0d6U2pWUmhMRFpzaGRX?=
 =?utf-8?B?NDlSdURkQ1BkNlBLa1JJK1czL1ZweWpSR3lKWUY2TldTNHlCN0F0VmpYUUJj?=
 =?utf-8?B?M0EwdFFEdVZRZi81Z0JWQkN6dUpjbkZ2c3BQZ3E1WmxGWHZtMnZOR2hrdzFZ?=
 =?utf-8?B?eEpMb0FsaGRHdjFYY2hZV1Y4YWMycENzV2t5MmtQTk1RNnBybEJ1UDR5V2RT?=
 =?utf-8?B?RTJSTkJXTGp0c3lUOVVTczlMQ2JhRWtWWEVJNy93N1BwUzlLSGdvOTR2dytz?=
 =?utf-8?B?OTFGY1V5TU5ja2xXaVE3aGpjVWp1MTg1WTF5QldQSEJNVUhpaUpQY214ai85?=
 =?utf-8?B?TU1JUjRuZ1RVbitvRmQ3aTI2UCtvY0JkN25mN1dVWnExTVZyM1A3ZjNTRGcx?=
 =?utf-8?B?bXFHcmZscFFFZFpPejhqWHhMUk1kR2oxNnRqYnJWeUVBZmkrWjZNMXdENXAw?=
 =?utf-8?B?NURjSmJvM0lwVnVXY0p4YzVhWWwvVjc0RjhsWDlKcE1rUnNaZ0p2ZUxnYnll?=
 =?utf-8?Q?/AAl3dgWsXRLv9yDAI?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ee18748-8e42-4dd5-2ce1-08df4f1f26bb
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5336.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:18:52.5066 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9efwHD89/tWLO2siaIuvmOZGzWNxWIhwNL7+ysFSdbyaeSEaqHcDoODXVTk3jIhjB6oy8VB33tCA21DaTFs2gg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9260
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

Ping one more again.

On 2026-11-23 09:49, Eric Huang wrote:
> Ping ...
>
> On 2026-11-06 14:25, Eric Huang wrote:
>> Ping.
>>
>> On 2026-11-02 10:48, Eric Huang wrote:
>>> ROCr picks a P2P SDMA engine independently per process, so many
>>> processes sharing a GPU can converge on the same engine while sibling
>>> engines idle. Use the existing per-engine sdma_bitmap/xgmi_sdma_bitmap
>>> occupancy, already tracked across all processes, to redirect queue
>>> creation to a less contended sibling engine when the requested one is
>>> shared with another process or full. Prefers (in order): a fully idle
>>> sibling, a sibling used only by this process, the requested engine if
>>> it still has room, then any sibling with room.
>>>
>>> No uAPI change: KFD never reports the allocated sdma_engine_id back to
>>> userspace, so this redirect is fully transparent to existing callers.
>>>
>>> Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>
>>> ---
>>>   .../drm/amd/amdkfd/kfd_device_queue_manager.c | 147 
>>> +++++++++++++++++-
>>>   1 file changed, 140 insertions(+), 7 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c 
>>> b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
>>> index 7b2f6636ae0f..c8db35952e4b 100644
>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
>>> @@ -70,7 +70,8 @@ static inline void deallocate_hqd(struct 
>>> device_queue_manager *dqm,
>>>                   struct queue *q);
>>>   static int allocate_hqd(struct device_queue_manager *dqm, struct 
>>> queue *q);
>>>   static int allocate_sdma_queue(struct device_queue_manager *dqm,
>>> -                struct queue *q, const uint32_t *restore_sdma_id);
>>> +                struct queue *q, struct qcm_process_device *qpd,
>>> +                const uint32_t *restore_sdma_id);
>>>     static int reset_queues_on_hws_hang(struct device_queue_manager 
>>> *dqm, bool is_sdma);
>>>   static struct queue *find_queue_by_doorbell_offset(struct 
>>> device_queue_manager *dqm,
>>> @@ -807,7 +808,7 @@ static int create_queue_nocpsch(struct 
>>> device_queue_manager *dqm,
>>>               q->pipe, q->queue);
>>>       } else if (q->properties.type == KFD_QUEUE_TYPE_SDMA ||
>>>           q->properties.type == KFD_QUEUE_TYPE_SDMA_XGMI) {
>>> -        retval = allocate_sdma_queue(dqm, q, qd ? &qd->sdma_id : 
>>> NULL);
>>> +        retval = allocate_sdma_queue(dqm, q, qpd, qd ? &qd->sdma_id 
>>> : NULL);
>>>           if (retval)
>>>               goto deallocate_vmid;
>>>           dqm->asic_ops.init_sdma_vm(dqm, q, qpd);
>>> @@ -1923,8 +1924,125 @@ static int stop_nocpsch(struct 
>>> device_queue_manager *dqm)
>>>       return 0;
>>>   }
>>>   +/*
>>> + * Count how many of one physical SDMA engine's queue slots are 
>>> already
>>> + * claimed by a queue, by any process sharing this device. 
>>> Per-engine slots
>>> + * are interleaved in the bitmap with a stride of num_engines, i.e. 
>>> engine
>>> + * "engine" owns bits {engine, engine + num_engines, engine + 
>>> 2*num_engines, ...}.
>>> + */
>>> +static uint32_t sdma_engine_busy_slots(unsigned long *bitmap, 
>>> uint32_t num_engines,
>>> +                    uint32_t num_queues, uint32_t engine)
>>> +{
>>> +    uint32_t slot, busy = 0;
>>> +
>>> +    for (slot = engine; slot < num_queues; slot += num_engines)
>>> +        if (!test_bit(slot, bitmap))
>>> +            busy++;
>>> +
>>> +    return busy;
>>> +}
>>> +
>>> +/*
>>> + * Count how many of this engine's busy slots (per 
>>> sdma_engine_busy_slots())
>>> + * are already owned by the calling process itself, by walking its own
>>> + * (typically short) queue list rather than every queue on the device.
>>> + */
>>> +static uint32_t sdma_engine_own_slots(struct qcm_process_device 
>>> *qpd, uint32_t num_engines,
>>> +                       bool is_xgmi, uint32_t engine)
>>> +{
>>> +    struct queue *cur;
>>> +    uint32_t count = 0;
>>> +
>>> +    list_for_each_entry(cur, &qpd->queues_list, list) {
>>> +        bool cur_is_xgmi = cur->properties.type == 
>>> KFD_QUEUE_TYPE_SDMA_XGMI;
>>> +
>>> +        if (cur->properties.type != KFD_QUEUE_TYPE_SDMA &&
>>> +            cur->properties.type != KFD_QUEUE_TYPE_SDMA_XGMI)
>>> +            continue;
>>> +        if (cur_is_xgmi != is_xgmi)
>>> +            continue;
>>> +        if ((cur->sdma_id % num_engines) == engine)
>>> +            count++;
>>> +    }
>>> +
>>> +    return count;
>>> +}
>>> +
>>> +/*
>>> + * KFD_QUEUE_TYPE_SDMA_BY_ENG_ID callers (ROCr in particular) 
>>> always ask for
>>> + * one concrete engine id, picked with no visibility into what other
>>> + * processes sharing this GPU have already claimed. When several 
>>> independent
>>> + * processes make the same locally-reasonable choice -- e.g. each 
>>> one's
>>> + * round-robin or recommended-engine logic lands on "the first XGMI 
>>> peer I
>>> + * ever talked to" -- they collide on one physical SDMA engine 
>>> while sibling
>>> + * engines sit completely idle, splitting that one engine's 
>>> bandwidth across
>>> + * every colliding process instead of spreading the traffic out.
>>> + *
>>> + * dqm->sdma_bitmap / xgmi_sdma_bitmap already record per-engine slot
>>> + * occupancy across every process on this device. Reuse that existing,
>>> + * cross-process-shared state with redirecting preferred oder: 
>>> requested
>>> + * engine not foreign-shared and still has room, a fully idle sibling,
>>> + * a sibling used only by this process, the requested engine if it 
>>> still
>>> + * has room, then any sibling with room.
>>> + */
>>> +static uint32_t pick_sdma_engine(struct qcm_process_device *qpd, 
>>> unsigned long *bitmap,
>>> +                  uint32_t num_engines, uint32_t num_queues, bool 
>>> is_xgmi,
>>> +                  uint32_t requested_engine)
>>> +{
>>> +    uint32_t eng, busy, own, slots_per_engine = num_queues / 
>>> num_engines;
>>> +    bool requested_has_room;
>>> +    int fallback_own_eng = -1, fallback_any_eng = -1;
>>> +
>>> +    busy = sdma_engine_busy_slots(bitmap, num_engines, num_queues, 
>>> requested_engine);
>>> +    if (busy == 0)
>>> +        return requested_engine;
>>> +
>>> +    requested_has_room = busy < slots_per_engine;
>>> +    own = sdma_engine_own_slots(qpd, num_engines, is_xgmi, 
>>> requested_engine);
>>> +    if (own >= busy && requested_has_room)
>>> +        return requested_engine;
>>> +
>>> +    /*
>>> +     * Single pass over sibling engines: return an idle one 
>>> immediately.
>>> +     * Otherwise remember the first sibling with room, split into a
>>> +     * same-process-only candidate and a general one, so a fallback 
>>> that
>>> +     * is merely shared with ourselves outranks one shared with 
>>> another
>>> +     * process.
>>> +     */
>>> +    for (eng = 0; eng < num_engines; eng++) {
>>> +        uint32_t eng_busy, eng_own;
>>> +
>>> +        if (eng == requested_engine)
>>> +            continue;
>>> +
>>> +        eng_busy = sdma_engine_busy_slots(bitmap, num_engines, 
>>> num_queues, eng);
>>> +        if (eng_busy == 0)
>>> +            return eng;
>>> +        if (eng_busy >= slots_per_engine)
>>> +            continue;
>>> +
>>> +        if (fallback_any_eng < 0)
>>> +            fallback_any_eng = eng;
>>> +
>>> +        if (fallback_own_eng < 0) {
>>> +            eng_own = sdma_engine_own_slots(qpd, num_engines, 
>>> is_xgmi, eng);
>>> +            if (eng_own >= eng_busy)
>>> +                fallback_own_eng = eng;
>>> +        }
>>> +    }
>>> +
>>> +    if (fallback_own_eng >= 0)
>>> +        return (uint32_t)fallback_own_eng;
>>> +
>>> +    if (requested_has_room)
>>> +        return requested_engine;
>>> +
>>> +    return fallback_any_eng >= 0 ? (uint32_t)fallback_any_eng : 
>>> requested_engine;
>>> +}
>>> +
>>>   static int allocate_sdma_queue(struct device_queue_manager *dqm,
>>> -                struct queue *q, const uint32_t *restore_sdma_id)
>>> +                struct queue *q, struct qcm_process_device *qpd,
>>> +                const uint32_t *restore_sdma_id)
>>>   {
>>>       struct device *dev = dqm->dev->adev->dev;
>>>       int bit;
>>> @@ -1995,7 +2113,9 @@ static int allocate_sdma_queue(struct 
>>> device_queue_manager *dqm,
>>>               kfd_get_num_xgmi_sdma_engines(dqm->dev);
>>>       } else if (q->properties.type == KFD_QUEUE_TYPE_SDMA_BY_ENG_ID) {
>>>           int i, num_queues, num_engines, eng_offset = 0, start_engine;
>>> +        uint32_t requested_engine;
>>>           bool free_bit_found = false, is_xgmi = false;
>>> +        unsigned long *engine_bitmap;
>>>             if (q->properties.sdma_engine_id < 
>>> kfd_get_num_sdma_engines(dqm->dev)) {
>>>               num_queues = get_num_sdma_queues(dqm);
>>> @@ -2008,16 +2128,29 @@ static int allocate_sdma_queue(struct 
>>> device_queue_manager *dqm,
>>>               q->properties.type = KFD_QUEUE_TYPE_SDMA_XGMI;
>>>               is_xgmi = true;
>>>           }
>>> +        engine_bitmap = is_xgmi ? dqm->xgmi_sdma_bitmap : 
>>> dqm->sdma_bitmap;
>>> +
>>> +        /*
>>> +         * Treat the caller's engine id as a preference, not a 
>>> mandate:
>>> +         * redirect onto an idle sibling engine if the requested 
>>> one is
>>> +         * already shared by another queue. See pick_sdma_engine().
>>> +         */
>>> +        requested_engine = q->properties.sdma_engine_id - eng_offset;
>>> +        start_engine = pick_sdma_engine(qpd, engine_bitmap, 
>>> num_engines, num_queues,
>>> +                        is_xgmi, requested_engine);
>>> +        if (start_engine != requested_engine)
>>> +            pr_debug("SDMA engine %u busy, redirecting queue to 
>>> idle engine %u\n",
>>> +                 requested_engine + eng_offset, start_engine + 
>>> eng_offset);
>>>             /* Scan available bit based on target engine ID. */
>>> -        start_engine = q->properties.sdma_engine_id - eng_offset;
>>>           for (i = start_engine; i < num_queues; i += num_engines) {
>>>   -            if (!test_bit(i, is_xgmi ? dqm->xgmi_sdma_bitmap : 
>>> dqm->sdma_bitmap))
>>> +            if (!test_bit(i, engine_bitmap))
>>>                   continue;
>>>   -            clear_bit(i, is_xgmi ? dqm->xgmi_sdma_bitmap : 
>>> dqm->sdma_bitmap);
>>> +            clear_bit(i, engine_bitmap);
>>>               q->sdma_id = i;
>>> +            q->properties.sdma_engine_id = start_engine + eng_offset;
>>>               q->properties.sdma_queue_id = q->sdma_id / num_engines;
>>>               free_bit_found = true;
>>>               break;
>>> @@ -2392,7 +2525,7 @@ static int create_queue_cpsch(struct 
>>> device_queue_manager *dqm, struct queue *q,
>>>           q->properties.type == KFD_QUEUE_TYPE_SDMA_XGMI ||
>>>           q->properties.type == KFD_QUEUE_TYPE_SDMA_BY_ENG_ID) {
>>>           dqm_lock(dqm);
>>> -        retval = allocate_sdma_queue(dqm, q, qd ? &qd->sdma_id : 
>>> NULL);
>>> +        retval = allocate_sdma_queue(dqm, q, qpd, qd ? &qd->sdma_id 
>>> : NULL);
>>>           dqm_unlock(dqm);
>>>           if (retval)
>>>               goto out;
>>
>

