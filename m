Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680AC606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 08:09:57 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10EC2112D75;
	Fri,  4 Dec 2026 08:09:57 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11022112.outbound.protection.outlook.com [52.101.43.112])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A22F410E7D4
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 18:22:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M+XKgyptdqwCaRF02GaI1jkOSFs+ICQXtxCzh4YYnWv9Pe27cVv9f1GCPKKvVjAXeoVPHi1fH+m2L1u61fFbdCpnuULJtxCB+M/6AhdhxI2qFwkmmyc22OraTmBROjyvN06YwsmtP5MZBHO9Jtk+0WH9vM3+wJD5oxCKCJOCvYppjy+YUzpsLhaiu5f+rAnbxlkuNHMq4cxFlaF6QecWDr/cV906b8BWJoPO3zq3Wv63VfedDe1VxlPy+278Jotki90C3XEPBmwDhUbFU9QqbuNlwmKHC6PNLD0d3sW+DqQCGuX229CmDVI++KEUovBFMKqaMsGSGBTA0Cq3R3Eofw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y1ZVusDkTXzzqR1+sb0AF31ZNA7mACq9f7jsmC/6xhw=;
 b=tKoPTSkbs1ZSKpDfIjKn+uEny8jnkhZvt6635YV5Qvcs/uewjSYTZW+UXB9jBU9P/oIX/quNJkuQ7i3ykQTkUQMiXoupXU8iN65INCyWyR8HrsZKIb50dH/QhlDW2FWrxwARA0hYfouOTwTUfW1YCJXvfS666ouNVH5fTJTyp3wUX72ctKm9eQDAKjbzn5tTO6EgEjohY0rgonUOxfr7BjMzRI1Avn93rA9Cbl3iOTThAbDGGEB/etNUTipdPEknJdAOrbHRZXtkZlI/pYgMdb68edl61ojmKmTu0POx1JAXMjYdwWsM14+p0qFmV9PoYdADqyuYvniysv9785IYJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=elyanlabs.ai; dmarc=pass action=none header.from=elyanlabs.ai;
 dkim=pass header.d=elyanlabs.ai; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=elyanlabs.ai;
Received: from SA1PR17MB6456.namprd17.prod.outlook.com (2603:10b6:806:325::17)
 by MW3PR17MB4187.namprd17.prod.outlook.com (2603:10b6:303:51::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:22:02 +0000
Received: from SA1PR17MB6456.namprd17.prod.outlook.com
 ([fe80::868:842f:a2df:8a66]) by SA1PR17MB6456.namprd17.prod.outlook.com
 ([fe80::868:842f:a2df:8a66%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:22:02 +0000
Message-ID: <456eade8-d56c-4d52-978b-b490188d90fc@elyanlabs.ai>
Date: Thu, 3 Dec 2026 12:21:55 -0600
User-Agent: Mozilla Thunderbird
Subject: [RFC PATCH] drm/amdkfd: re-derive doorbell and dequeue state when
 loading a CIK MQD
To: amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Language: en-US
From: Scott Boudreaux <scott@elyanlabs.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA9PR13CA0113.namprd13.prod.outlook.com
 (2603:10b6:806:24::28) To SA1PR17MB6456.namprd17.prod.outlook.com
 (2603:10b6:806:325::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR17MB6456:EE_|MW3PR17MB4187:EE_
X-MS-Office365-Filtering-Correlation-Id: 1647a4ea-2576-4826-2ceb-08df516a5331
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|261028144727099003|56012099006|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261026121527099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: FVrlVmkEAODNdCvKLBneb/tCQBE/h2opaf8h7W2m+V39vVJciPJUUl5HWbqxjGiQRV0B9XduxFNHAIN/eaRnUlQtjTjArJofbVZudkmDwQ/Z5dSgAqD/oqy8BJ3IwLs6TvPP/9Ld0G8PYtkkBVlI9ZuKGL+SQ3iHFSpcmNScRWCoOfIwMZb1KlKOqaFFKSexDF+z+1h/7CcPsuLQm6mKCRvolNSos9+4BubAVAmG67vWwFOkV8CQ7JpwW3bvAMok+qhq35sH8hDAG0JC2xrR5SMClju1TtZ4FRhiUfdT59xUOYlmYt+/bNnyhPw/fz/3n+Lb52c6oBxbrPJUs+K5UQyebHASs+kR5w1dWVMJ4qSGLYuJfixxxJiIhk6ef/8JQfAoKjSvnhoq6fhRddGeOuR4QrDdesSk4LDr0bFrvDgs4XUGnISlgwF4hq4NDepK70cpqNkoYw6p9Y4rJs+uAGnxlm91xvhIKAeMSf1YM7TWzS2pl/Wmg/rNNB4tLQ450JJ44S4RNZypNdMXKwEObd/pZbH+7Q8mfq4H1MQcvBrGU5KmtiB0qiIodKZGc1AxGHILLRo35nN7Bg9Da8kv+wqtDRg6IRfeWBb5IWWj6qvxQxe4LUgpxxyD8hSFjrwFFXDkCt4qT4Mg3NyrkVZKLdL42zBaOY4Ra4HjozlRkgk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR17MB6456.namprd17.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026121527099003)(18002099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0o1S2RqV1dUM0paTnp5MUpCbWQ0MnNOaGVVSU5hMnJDVUJ5YmtNVmVpdjZU?=
 =?utf-8?B?YzNMY2NDK0RSOWtncVlEUklQVDBzRUlISXE1b1U5WlZhTU1sZmRsZk4ySEFm?=
 =?utf-8?B?VzVFdVcrOU83dTBVeW9PeTRqR3doTVVycU1zbVRxOXJBakhDWHBuY2RhNjRG?=
 =?utf-8?B?NzJ4eXYxQkY2M1JmQmpacW5qaWM0QUdvL2pSTDYyT2hEUExBK2JGWm5IaWhT?=
 =?utf-8?B?RFgzWkpweitIRFJuTHN4NkZnMTliY3pUMXl1MFloTGVaczFvclhERi8xNnpm?=
 =?utf-8?B?cEFkUWw1VllnTWtldStsa3JlUWdiOVRXZks0ZWpseHNTTldhaVJ5RjNjd1Jh?=
 =?utf-8?B?M2dpSzRtWEcrS3pYOXBVdzBWbjc1NlQxbVBaVVRhNjJLN2k4SC9kdlJpazVW?=
 =?utf-8?B?NTRVZzZ4ZVlheFh0cU4wcm5udlRWRVdRdjg1dUxZMTZOQVcvRElWR25ZTmJE?=
 =?utf-8?B?c2NGbW9jeG9LbmNVMnN1aFFjR1JaTm9aWnJWSVc4SDBmZTR5eWxYK1YwUzU2?=
 =?utf-8?B?YktuSmVpcDJiVEZkL2NQNjRYeDBTbGRGYS8xRnRqeEtrZzl3WDRVOHJGbVRG?=
 =?utf-8?B?VXB2aTNUZ2RxWFE2NURtd1FWVVFpM2UyNER6czdpVXBKU0VEUFRraUljSlVh?=
 =?utf-8?B?WG8vVkFFT0JiT25jR000NDgxZ2grakF6c01ESmZYUzlob1RhNjlmK2swR1NZ?=
 =?utf-8?B?ejgxTVA1M3lnRW1GdzhuTVBWeVpQNGZkVlRjMTAzWTk3M3h3R2RpZzJUR1BU?=
 =?utf-8?B?YlZ4TDU4SzJucG4yN1N1R3E5ZGt6VE8zMWczN0dZWHZLVk5kWUc5QXl3Y1NZ?=
 =?utf-8?B?a0d1bW44MWw5Z3FaNWNSb0xudkVGN1hIUkR3cmJhWG82eFdmeUoxbVRRZldk?=
 =?utf-8?B?eFZWL0hqQmJBYWFaSFNnZVYveDg0Qnk4Yy9kMW5lRDV6bXdMMVdSSHFxTXBw?=
 =?utf-8?B?RFNoY2ZXL2hyYVVuQ1YrQTQyOW1rS1A2dy9JdGUzWEdldkorVmY3SGVBZTRK?=
 =?utf-8?B?NkhaWURuVnZuYXZsd0VMcktmNTVjRE1nL2Q2L3VId3kvWnFXQzhLT1ZjZlIv?=
 =?utf-8?B?OVVaMDRHZlhCUFRUSFUzYmsyamtuYVluS0I2bzU1ZVVvOWQ3UDBTMEVDMEVM?=
 =?utf-8?B?K0tWYStPZXExKzhsbGV6clIxSmhlN3dsSjVWN0ZWajNPZnc3Nnl4Z2R1WGE2?=
 =?utf-8?B?dmZQQkVTT3U3THVDQ1VWWkx3TnFhZGRZY01GeUZlV0g2YWQxQzhjakQ4N2ZM?=
 =?utf-8?B?c0Z0WGRBVFdpaStnekdERmhBUTNJaWthbytuZkNJMVAxM2NrZVl5NjVTWmVa?=
 =?utf-8?B?dk9IOUpHMXlVc1kwMEtMMlNQNDRJdVpZeUtYbjNucS95Ry8yQmpDOTZibjlH?=
 =?utf-8?B?STAxa2NuQ1BsSSs1U29iVHNLMVl1WGdvaHVsaW1ram1rMis0K09CbnloMW4y?=
 =?utf-8?B?aTFhcitjUzJVR1FxY0I2eGV3U2x3dHVaMm04NXlrcllxR2xHSmpWZWNnblJq?=
 =?utf-8?B?andVMkRYdGIxRXlTT3AyU2VxSjBnM0lFSk9PWWlTZjNZd2E4YmZvMlRSVVQy?=
 =?utf-8?B?cEFHWDI4N3F4Tkk1TDNSSUpIblJja1VZTXRZOVVZck5HV2U2WlFKVHM2aGJq?=
 =?utf-8?B?M0xMV1lSdGd1OTlBZ0xJdXltQllnUkR5TitmNnZ0aTlrc21XNGVVOW9uUFAx?=
 =?utf-8?B?MVhRUUZUaHpkRUt2U1FSL0taM0Eyb29LTnB3aU10eVFIeTdneTJ1REZxOG80?=
 =?utf-8?B?OUhRVWxpWGJhRXBhVU9LQ0d0Q2VuSTJpYWZ1bktrZWRKOVEyZUl0WFdzRFoy?=
 =?utf-8?B?bVFUN3JhVFNZTFYrV21rSDhVY0NtM2ZKQ0xvNDliUXdZSDY5b1VSTGhxc3VZ?=
 =?utf-8?B?ZVB6TEVKVUNvSDY5SHB6T1NrTm1DNUNJOENaRFdaWVNnREI1aG52MTlseTEw?=
 =?utf-8?B?d0VOZ24va2Z2endIWnRtWVlXWkRWMHE3NU1TeVlNcWpWcktlenAya1FtS3dK?=
 =?utf-8?B?VEZ1NGxWZFBabHJpVG03WjN3eUhFSnZkQjI5M3NxTmppcHhpTnBHYi8zYVI1?=
 =?utf-8?B?Lyt6SU9wVGJ5dnNMTFQrL0MrYzBaWlQrRTRWWmV2M3oxM09GRlZOdFhiOGdO?=
 =?utf-8?B?ZFVaTEdlM3h3T0kzT0FxY2ZZdzQveEVlMzVueWVlL0JhM1VNWEJQMHVrWlpw?=
 =?utf-8?B?MVVucmdJUDArczNoblAzZFpZUHFwcG91UjVoTlJTS3hQVTduY1NPblJ4OFBz?=
 =?utf-8?B?eDhsazExYXUrSHhPaDBFLzhSRGVvRVhnUE1UTDgzVGpSK3ByVUYvaFVrVWF5?=
 =?utf-8?B?UjNtZitWTGVDREVSYlM2Z3IrYXRCWnhhWjFleTJWNFZLN1JIODMvQT09?=
X-OriginatorOrg: elyanlabs.ai
X-MS-Exchange-CrossTenant-Network-Message-Id: 1647a4ea-2576-4826-2ceb-08df516a5331
X-MS-Exchange-CrossTenant-AuthSource: SA1PR17MB6456.namprd17.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:22:02.0460 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7c223c91-c2d5-4a20-8d04-8776ce0cd83c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /MIG2TBa93E9N3nq4wOaZwtAv5tgmKgDN32bsZCrwLQqgdf6kF+BOTRB05Dz6qVBnKlXnEiGNFnfQvJLI/Tbsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR17MB4187
X-Mailman-Approved-At: Fri, 04 Dec 2026 08:09:55 +0000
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On gfx7 without the hardware scheduler, a user queue can stop fetching
after its process is evicted and restored. I have seen this on one
device, which mainline does not support.

evict_process_queues_nocpsch() calls kgd_hqd_destroy(), which writes 0
to CP_HQD_PQ_DOORBELL_CONTROL and then writes the dequeue type to
CP_HQD_DEQUEUE_REQUEST. restore_process_queues_nocpsch() later calls
kgd_hqd_load(), which writes every register from CP_MQD_BASE_ADDR to
CP_MQD_CONTROL out of the MQD. Both registers are in that range.

If the MEC saves the HQD back into the MQD when the queue is dequeued,
the MQD then holds the values written by kgd_hqd_destroy(): doorbell
offset 0 and a dequeue request. A queue loaded from that MQD is active
but does not respond to its doorbell. On the firmware I tested,
observations indicate that this is what happens. I have not read the
MQD memory itself, so this is an inference.

Set cp_hqd_pq_doorbell_control and cp_hqd_dequeue_request in
load_mqd() before the MQD is loaded. The doorbell value is the one
__update_mqd() computes. The dequeue request is 0, as it is after the
memset() in init_mqd(). A newly initialized queue is loaded with the
same two values. The saved read pointer is not touched.

load_mqd() runs on every load of a CIK compute queue (create, update
and restore) and is shared with the CIK HIQ and DIQ. On each of those
loads, doorbell status bits and any dequeue request stored in the MQD
are now dropped.

This is an RFC because the failure has only been seen on hardware that
mainline does not support, with MEC firmware that, as far as I know,
is not in linux-firmware. No gfx7 part that mainline supports has been
tested. See the notes below the cut line.

[SIGN-OFF PLACEHOLDER: Scott adds his own Signed-off-by line here.
  Nobody else may add it for him. Delete this bracketed text.]
Assisted-by: LLM
---
Hi Felix, Alex, Christian,

TL;DR: on gfx7 without the hardware scheduler, a compute queue that
is evicted and then restored can come back with its doorbell
disabled and a dequeue request still set, so it never fetches again.
Setting those two MQD fields in load_mqd() before the load fixed it
on the one machine I have, a PS4 Pro on an out-of-tree kernel. It is
an RFC because I cannot test on any gfx7 part mainline supports, and
I would rather ask whether this is the right layer than guess.

Some background on why I am sending this at all: I got further into
running compute on old console hardware than I meant to. That was
possible only because amdgpu and amdkfd are open, so thank you for
that. I am happy to run anything you would like on this box.

Where this was seen
-------------------
A PlayStation 4 Pro (Gladius APU, gfx7) running an out-of-tree 7.3.4
kernel that adds the PS4 ASICs to amdgpu and amdkfd, using the
console's own MEC firmware. KFD runs there without the hardware
scheduler and without CWSR. This hardware is not supported by
mainline, and I am not asking for that support here.

The test programs
-----------------
The tests do not use HIP or ROCr. They use pm4bridge, a small C
library of mine that creates a KFD PM4 compute queue and submits PM4
packets to run a compiled compute kernel.

- t_vadd: c = a + b over 16M floats in three 64 MiB buffers, two
   dispatches, each result checked on the CPU.
- t_vaddloop: the same, repeated N times with a pause between
   dispatches. It prints KFD's evicted_ms counter after each one.

Without the change
------------------
This run is described in docs/FINDINGS.md section 2g. Its raw log is
not in the repository.

RAM was filled with page cache until 457 MiB was free, then t_vadd was
started. evicted_ms went from 0 to 64 about 3 s in. The first dispatch
finished with correct results. The second was not fetched before the
test's 20 s wait ran out ("fence 2 not reached", rptr 11, wptr 22).
Teardown then logged "preemption time out" and "Failed to quiesce
KFD".

Section 2l of the same file records register reads from a queue
restored without the change: CP_HQD_PQ_DOORBELL_CONTROL = 0x40000000
and CP_HQD_DEQUEUE_REQUEST = 1. The raw output of those reads is not
in the repository either. These two values come from my notes only.

With the change
---------------
Raw logs for this run are in prof/evict/v4-squeeze2/.

t_vaddloop ran 160 dispatches 250 ms apart. Four seconds in, a second
process loaded a 3.5 GiB model through Vulkan to fill GTT (it peaked
at 3647 MiB) and force a KFD eviction. tools/hqdscan.py read the HQD
registers through BAR5 every 0.25 s.

- evicted_ms changed once, from 0 to 8. That counter is a duration, so
   "one eviction" is what I infer from the single change.
- All 160 results were bit-exact.
- New queue, first sample: CP_HQD_PQ_DOORBELL_CONTROL = 0xc0003000,
   CP_HQD_DEQUEUE_REQUEST = 0.
- First sample after the counter changed (t = 9.6 s): ACTIVE = 1,
   rptr = wptr = 0xe7, doorbell control 0x40003000, dequeue request 0.
- Next sample (t = 9.8 s): rptr = wptr = 0xf2, doorbell control
   0xc0003000.

0x40003000 is DOORBELL_EN with offset 0x3000. 0xc0003000 has
DOORBELL_HIT set as well.

An earlier run with the change (prof/evict/v4-squeeze1/) is not a
clean result. Dispatches 0 to 20 were bit-exact while evicted_ms went
0 -> 64 -> 128 -> 160. Then fence 22 was not reached within 20 s. In
that run the Vulkan process used the wrong Mesa build, and ring
comp_1.0.0 was timing out every few seconds while the KFD queue
stalled. The stall is most likely a side effect of that, but I have
not proven it. The register sampler did not run in that run.

What the evidence does not show
-------------------------------
hqdscan.py reads the live HQD registers. It does not read the MQD.
That the MEC writes the HQD back into the MQD is therefore an
inference from the code path, the no-fix values in my notes, and the
behaviour with the change. I have no dump of the MQD.

Logs, the register sampler and the test programs:
https://github.com/Scottcjn/ps4-rocm (docs/FINDINGS.md sections 2g and
2l, prof/evict/, tools/hqdscan.py, bridge/pm4bridge/)

What has not been tested
------------------------
- Hawaii, Kaveri or any other gfx7 part that mainline supports. I do
   not have one. I do not know whether the desktop MEC firmware saves
   these two registers back into the MQD on dequeue.
- Only one eviction was seen under clean conditions. There has been
   no long soak run.
- The HIQ and DIQ loads. From reading the code, the HIQ is loaded once
   from a newly initialized MQD, so its values should not change.
- The diff below is against amd-staging-drm-next (base-commit below).
   It has not been built or booted on that tree. The same assignments
   were built and run on the 7.3.4 tree, where kfd_mqd_manager_cik.c
   is the same blob (bb70e57).

Questions
---------
1. Is the MEC expected to save CP_HQD_PQ_DOORBELL_CONTROL and
    CP_HQD_DEQUEUE_REQUEST into the MQD on dequeue on Hawaii or Kaveri?
    If yes, does eviction with a live queue still work there, and why?
2. gfx8 kgd_hqd_destroy() does not clear the doorbell control
    register. Would dropping that write from the gfx7 version be the
    better fix? It would not cover the dequeue request field.
3. If this cannot happen with the firmware in linux-firmware, I will
    keep the change out of tree.

No Fixes: or stable tag for now, since no mainline-supported device is
known to be affected.

Tool use: an LLM coding assistant helped analyse the register dumps,
write the change and draft this text. I reviewed all of it and ran
the tests on my own hardware.

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_cik.c 
b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_cik.c
index bb70e57..917065d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_cik.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_cik.c
@@ -163,6 +163,14 @@ static int load_mqd(struct mqd_manager *mm, void 
*mqd, uint32_t pipe_id,
  	/* AQL write pointer counts in 64B packets, PM4/CP counts in dwords. */
  	uint32_t wptr_shift = (p->format == KFD_QUEUE_FORMAT_AQL ? 4 : 0);
  	uint32_t wptr_mask = (uint32_t)((p->queue_size / 4) - 1);
+	struct cik_mqd *m = get_mqd(mqd);
+
+	/*
+	 * Load the queue with its own doorbell offset and no dequeue
+	 * request, whatever the MQD holds from an earlier dequeue.
+	 */
+	m->cp_hqd_pq_doorbell_control = DOORBELL_OFFSET(p->doorbell_off);
+	m->cp_hqd_dequeue_request = 0;
   	return mm->dev->kfd2kgd->hqd_load(mm->dev->adev, mqd, pipe_id, queue_id,
  					  (uint32_t __user *)p->write_ptr,
-- 
2.43.0

base-commit: f0e06b8eb4bb207e5742f9e1566621f0962878e0
