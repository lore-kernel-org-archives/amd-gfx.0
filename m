Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA237606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 14:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n0BQfVnI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6545710E045;
	Tue, 22 Dec 2026 14:42:59 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010039.outbound.protection.outlook.com [52.101.46.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A30A510E045
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 14:42:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pTMBHxd1jrhu4JMimz+FOmMDVLbFIzlmwu6Jze7Zx2xrJyB2LBE3R14NLN90LvUfAvD6PlWwYYxnDq2c1EhMJ3NjG9Ebd1DhOTGNQgDDpkhrfXBiwMuSyM6eIqkD5n8Elds5xvWwv7pTbbJ71pSOXxZ27dVj7bDNXQFxPSRZ0sKQQdIqf2B2Ac8T4RSt9sP2pne+dSxUVk9fQ+4flCJCihiVxnjG3nESkoV99g7cVxc0XLk3VtPohY+fNTDaJMxeCv1qcTBvtBmWaF6TyAHp57OxazL6nMP3ec8MvFmEXO2XOIxGLQV1j1XHKoq2AcRW95DSMR5ARSOVs5XSMR2Ocg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6S9Yj9rfmh9pi6Bp2d+8RFennIV0rCvCOk1ot6CFgcM=;
 b=iIO34mHHIHBy3SjthGcRrCtivtJbC+Yj48dfvz+WlmcLSVOQQmNFyAwKJQ3Vj4oLklh4upE9hU7SjabhdiMXHoO+fAp7hzSFWvtON/l2meMSQc85BGFiz6qsUTSGTJ8YD44GaSP8DtWv7lWL6nZyGHxGerfoOuTk/txE7MrJJDCJpD1EA9EvgGkK7VRDxNUb0geUjkoipuu9h/D7iAtBqbdWS1iHLkQYtLPXoQ4eMXBIALlfaksbTKholDWuiGVJKfHawkWFBMwpwa+qPd4lKObVH0zF5xuMkQjHn7696Ca6avZqrE6V1wKrMLa2GFWYgVm8rEfPGNvaQ8p4cPVNDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6S9Yj9rfmh9pi6Bp2d+8RFennIV0rCvCOk1ot6CFgcM=;
 b=n0BQfVnIsxLLndkXr0WwESXLEDRWCIV7sHGKcTD50e7z4FtSpbw9O9K1Z51ToR1Q2kG4pdekpikUrE7Z5Op1hCa6KtejubBIFZHeNHw14dfeGS2TQXXznvEWx5kGSO/LY3B23hFpEha6bxBVkkd5hTzDQgN06M3nFBx4c5JtKew=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH8PR12MB6721.namprd12.prod.outlook.com (2603:10b6:510:1cc::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 14:42:50 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 14:42:50 +0000
Message-ID: <d30b334e-4e78-463f-855b-4a9657c24898@amd.com>
Date: Tue, 22 Dec 2026 15:42:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/amdgpu: limit the collateral damage of multi-ring
 resets
To: Craig Andrews <candrews@integralblue.com>, timur.kristof@gmail.com,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com
References: <e3c8d3366309510c94ad801d2890ab29845ec52a.camel@gmail.com>
 <20261222022552.24854-1-candrews@integralblue.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261222022552.24854-1-candrews@integralblue.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0133.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9e::17) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH8PR12MB6721:EE_
X-MS-Office365-Filtering-Correlation-Id: d5fcc544-160a-4b99-821b-08df6039da67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: yUctNrTPWZa315ewrz3O0ytsm3uW0xH80vMYonZO9SbvanBol4JM1IdfYdOQKqGUPpipFokcY51xml70/AL5fkXdxZRPRLOtYIwdBrHr3LwmTaSVn2/RHWM4RrlZo/+NfqsMIn415RMO0ns7x2oeM54yQKxuE8s+j2q0TO71RfHd2dbreEX0On6N5UtLxzHv3jf/c/d2NwHsbEpuDjnu/SR3VkmgxJUoY7jbUKjeAfvXttt/2T1qGb9o5ip0S7C05QpVY08ne3d8n4W06gMMaiBS+eOZUFRG6EaAAFNpX12IN3fpKdbFR9jyVWlrm3NbzlMswWeJWGNWuTcYsDRJieOrET6mkPEmlCgzNSzsCKXz0MZAWkq+mPDcDPcP3pWSAKBTgasu0JABLFcZCxmSjbkAFZ/8e+N3QJaeX+JOjbyGb+yfXaC0kNJg82LHDx0hfuyZ5bFoxcckkNDi4XfnN01tMRZPFcIxjO9ujoqHAwPfAcHb+S9etjDwwn2+O88K5Y+HL4R5JWhAKHAskskfdqo2t7F+KM7brf/JpMxkuU7AovAhW/+8+P+kZp7bS/ESRfcm9whdGtLQiwE5X6TgyOJKpiAatyyTDUwG26Np5XyFgmsywMAXVVnYgXdmIHIJax3cxb2uigLZPb0yzW8/ai4gKa6v+tQHfS6+ABOzuUM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUpsZ3dpbGRSRUsrbDRtMlpuazlaNGEvUjRMZ3FTZ3V3T09aSG5uNlJ1MlZh?=
 =?utf-8?B?UjgvNjNsSyt6azNtc2lEVzN3TVBOekYwL0lKSWpONEtLNlhpRThCekhQUldS?=
 =?utf-8?B?eVlvamJXQTlaZ29tMkhJam5MclRNVE1RY2NGam9wc2ZSS1lNTGdHbzR5WTJm?=
 =?utf-8?B?d1p3R08zYThBRmdYSU9FcE1tcGt2ZzFQKzBwNFc1WEJ4ZXpsU2pBZ1lZT005?=
 =?utf-8?B?NnNSUHg0U2hySUxOTEJ0MmczeEczbE5VNlpPYUdmVld0VU00blhiWEh0aUJ3?=
 =?utf-8?B?LzVCVnpSd21TZG9xVEhSbW5TM016YnhuUE92QitqMWRzbk5hMklVZithODlz?=
 =?utf-8?B?cEtTMExHajlCYlIwcmd6ZkpDYnNXWkpIampGZ1RHWndkS1J3VVdIZ3VYWnIx?=
 =?utf-8?B?MFlPZ2o4TjZONGNzMTJjeG1yb2xEd2VzRC9oc0phUHMxa004aGNPUWRmdVNX?=
 =?utf-8?B?N1JEYXU1TW9Hem1VS04rai8vSnhVOVFjQit6Y2xGZU04KzM0aXhHQlF3S2hC?=
 =?utf-8?B?ZGM3UTd1ZGF4MVd1SGhnR1lzaUlsQmVKckNLYklpRFIxeHVldVZNMUhkVVAy?=
 =?utf-8?B?MW1QNGZ1MTlxYlgwaktlU2lPaGpVcjAzTlVycDdabytZQXVBMlRUY2RTRHJa?=
 =?utf-8?B?dnRFQnpCMnNoMEVuQmNBbEVGQTBKSEt2V1NOeTBla1dVQ3duZG1nd2QydnUw?=
 =?utf-8?B?YWorbWo0ZElQVW9wMWVnekFwdWE5S09XaHp2K1lKRXFmZUo0ci9TMWNZVWt3?=
 =?utf-8?B?VVpIWVNtSktDWks2RFd1b0txQVY4QXV1TUJjYTJtQkRMRkNMb0lwbWVvN3FX?=
 =?utf-8?B?dTRQYll0cCt1VHNOUlhyVk1oMjFIemJIT0VmdTJqdmhFYTZRY1hpWFpTZFlM?=
 =?utf-8?B?eVFiNFk2WEdQM09aRHE1WGpDMkU2UnZjQmZxYndrdkI2bjlzRUw1VDFuckM3?=
 =?utf-8?B?SGlKUjBPalhhQ0JmeTZnN3d0QUE5bzU2SWJSOHF0UGZmV2ZQbTFqSUVwT0Qr?=
 =?utf-8?B?WC9RdytJdXp4by9PeldybjZ3cTcwQ2hkWGxxc0t3M0RBSUJONEY1a1RtMlMv?=
 =?utf-8?B?bkxLS09QRUZoSXBudzc2YWNNZTBiR0E4RGZMQmxYK0RPNmtjcmpTMlVENVRz?=
 =?utf-8?B?VHRUM2hxOXhEbU1NMmJQVWhNRi9xZ2lvU2lLbTR4RmI1OHNhZzcwbmd3U2dk?=
 =?utf-8?B?QnBaMit6NUZIbEtoalNtVnF1em1TSU9pUnRGUmwwN3U5eGpyUGZTN3VrQVNw?=
 =?utf-8?B?elI1ODJlQ3FwUjRZRUJvOVBMWGRnZVE0c1ltV2pTaWJ3MmhoMXd4QytCbzVz?=
 =?utf-8?B?WFBXS1VHUUdmOGltb0JGeGpuSXVXcTMyRE42dEFvQzRuTnhZcDVTOHgwcDBn?=
 =?utf-8?B?NUpmYnE1ZDJlNlh6TkYwYWZLMlRQVVA1cU1rdW5ZdnlkMXUrTSt5T2FKQ0ZJ?=
 =?utf-8?B?V09ucmIvVEZJbDNJaFp3WXhoNGNpcjJmUzhvc1QyemFzbENxSTZlUEZJTFNN?=
 =?utf-8?B?TkcyalQzcElsVXYxWk9uNGllMTdBY2N0UXBlTW56T3ZSVGhmVlU1U01od09T?=
 =?utf-8?B?K1FmZHBtZktrUGFQTFRFV3FNNzZVRnR1dkVoYjcxS2JtWGdvMWIrVE1Scmww?=
 =?utf-8?B?WUxBZWZMc21wb0RZOHRvaCt6TEE3d3dNZUc3Rjlpd1N0ZjA1NXNpa2czM2xw?=
 =?utf-8?B?R2NVYnBXRy9mZm1xL3Nkdm9Oc3JtNzhkUGlJdnhXdFBMbjREMXdUNlN6cHoz?=
 =?utf-8?B?TFdEblBrNXNPZXEvQjUyZTh5RkhkYTk4QSt1WWFVOWwzaE5iUHpxbWZnUTN4?=
 =?utf-8?B?YWdyYWRucXlOY1RVNlFnNXZOTGFyNTR0YVQyUExaWUloU3Y4MHZ1TTBNVVox?=
 =?utf-8?B?dXIwZnhFckdjL0FwRHgyMGk1KzZ6NG9qWUZ1VWIvZjVwTzhuSFJ0U3RnT2ND?=
 =?utf-8?B?VGE4NVQ1OEFTdlFvY0ZMeFNkRGl5ZXNYOHJleENrNFFseEhUakMyTkZINjR0?=
 =?utf-8?B?K09nYTlNbE1nQSt6WDlFcHVOTGRPd2pyRmhwVTRxM1dBQzFMOS82SXNpMHBs?=
 =?utf-8?B?d1FxSytkK1F1NElJVUNCbmdmSmtCc2IyUjdLYXpjbG92UmE5TU9oazdJWEM0?=
 =?utf-8?B?RlZqbmU1dzVlNHlCY1Z3VDhBcjBrdVRndVUxdW5yWVl5UDc3V2ovdS9kNHkr?=
 =?utf-8?B?N2dUQ0pBTXZKbmRIU01RcmcrenZ4RklYWDRsL1dUY3FHZ21iZzdlRUJYK3lY?=
 =?utf-8?B?QVpVZ09aRzRlRFFtNFBvUnAyME9vRE9XTkJiZW5yYWxxOUVZR20rVFR6ZlJL?=
 =?utf-8?Q?hkjIRJzdQEOylIYd4F?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5fcc544-160a-4b99-821b-08df6039da67
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:42:50.5506 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UdqfCBTZz6r/s6c4fpexo2QrjNtefRKiDstrk513tgtqT9OxqOvF9oiq8deoDxKx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 03:25, Craig Andrews wrote:
> On Mon, 2026-12-21 at 21:39 +0100, Timur Kristof wrote:
>> On Mon, 2026-12-21 at 01:02 -0500, Craig Andrews wrote:
>>> - the multi-ring reset treats the running job of every busy ring as
>>>   guilty (patch 2),
>>
>> This is not an accurate description of what it does. First,
>> amdgpu_job_timedout() calls soft recovery, which kills all shader waves
>> from the timed out job. Afterwards, jobs from other queues get a chance
>> to finish before the reset (and no new jobs are allowed to be started).
> 
> Thank you for that clarification.
> 
> My tests ran with soft recovery disabled (amdgpu.debug_mask=0x4), so I
> only saw the jobs that were still running after the drain wait, and I
> described the result too broadly. Your atomic_add example on 2/3 also
> makes clear why re-running them is wrong; therefore, I'm dropping 2/3 and
> 3/3.

Thanks and sorry for me reacting so allergic for that topic.

We had this logic previously and it didn't worked at all and caused us tons of time spend on something which never worked correctly.

As Timur explained what we have now is pretty much the best we can do with the HW at hand and when isolation is enforced it should work exactly like intended.

Thanks,
Christian.

> 
>>> - a job completed by one reset can trigger another reset (patch 1),
>>
>> This is a valid point.
> 
> I've sent v2 of that patch on its own. You asked there why it needs
> amdgpu_fence_process(). I first thought you were right and dropped the
> call, but then some pending timeouts still caused a second reset. In a
> trace without the call, on Polaris with soft recovery disabled, 2 of 10
> pending timeouts ran before the fence interrupt was handled. One of them,
> with times relative to amdgpu_multi_ring_reset_helper_end():
> 
>   102 us  amdgpu_job_timedout()   comp_1.1.0 fence in memory 17960,
>                                   last_seq 17959, sync_seq 17960
>   116 us  amdgpu_device_ip_soft_reset()
>   298 us  amdgpu_fence_process()  from the interrupt
> 
> The interrupt does arrive, but too late to avoid the second reset, so v2
> keeps the call and explains it. In the other 8 cases the interrupt was
> handled only 26 to 54 us before the check. With v2 as sent, all 12
> pending timeouts in 123 resets were skipped.
> 
>> If you want to really solve that then I suggest to enable enforce
>> isolation on your system. Without that option, it is actually
>> impossible to identify which job is really guilty.
>>
>> Alternatively, if your compute jobs are actually not buggy and don't
>> need to be reset but just run for a longer time then I suggest to
>> simply raise the timeout on your system.
> 
> Enforce isolation solves it here. I ran VA-API transcodes next to a 3 s
> compute dispatch on the RX 580 (7.4.0, soft recovery enabled, default
> lockup_timeout, 18 runs per setting over 6 scenarios):
> 
>   enforce_isolation off: 10 of 15 transcodes lost their context
>   enforce_isolation=1:   0 of 15; only the long dispatch was killed, by
>                          soft recovery, and no IP block reset was needed
> 
> Thanks,
> Craig

