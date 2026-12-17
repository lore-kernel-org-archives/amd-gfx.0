Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9403606C24A
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 16:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uUYlz28o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51EFE113187;
	Thu, 17 Dec 2026 16:06:13 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010013.outbound.protection.outlook.com [52.101.85.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCB7A10EE0A
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 16:06:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FhUrNoh410lggGBgYLwrT1OsNeeX7IDbjtdu9yb/I3uUfIhmThKmUJEZIbQGgBHVyKtwGXCvTGpPiAsTaNxCn/XMUXoDonRtG7uS1lxFcNtTW8glxrpaeUiS0s0lDgDp9oE5NEuA60E8qfA49Hjj71hNpeTKoeAMv22cH0Zui3cwZjY8O+zQKCO918CF7Izh8dtabUQ/616XS+AI2/bt7f9ggYu/kTVABvPnNQoArWVbRPV6/E9bfx8PaRJvIeoIUldwV5LTlCTVNbb+d2+tXYR+CIwfQNkziYl1YGh6x7XIQBLN+t2hkCAxvzIvstcb3nEygjoHjtprN7FibYP0/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZxK4jc/I0rT6S4zwc8m92R+LS3spAEu4jtVLwbraSPo=;
 b=etUI+AI9VF15bmFQaaAv/sAr45yEuWxSPBwoNnuM/CDIRp/jwc4bgyRw7jBsPiFJYa3+qtpqQx2jAa/i4dfjlarQlJ+p7yHtik67JUdaolXLQQ+BdPN7dKP67C0o/BjoUfpifmolzYq40meUWi1RUDwP108VEGW6TB5DLWhBW2uZNfvE6aHAYdlCZ7AWxij4tUKppQIDalz0zuQd8Ud/HMVz3m7U9MBRp+J43UfAY8k8Qu41igcUjiVdPiypszM9vA++EwuF5rAzZ7Vv+W9G3xHf8qE9QoWryc+OiACJA/mW0Xuu/vDcO1mmkRSkR+SLUvD+8knzbJM+UQeJKasZTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZxK4jc/I0rT6S4zwc8m92R+LS3spAEu4jtVLwbraSPo=;
 b=uUYlz28oiUls5MIcH4dyWR8e+tfOt1G785TceXXY+zkGfbJ1ur775ax6p7gUb3wUvKvYibcxnpuryRD2nTTmQEK26ky/tc0CGwPSTYbbVig/w+1O80ZT9oVN4JltRhhYJXm8tw/NBsPOlmzHCVG76lDsvCM1pQJxyqcoIASuJ0c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CY8PR12MB7339.namprd12.prod.outlook.com (2603:10b6:930:51::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 16:06:04 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 16:06:04 +0000
Message-ID: <fd7f72fd-020a-4a95-8acc-03b4299250e7@amd.com>
Date: Thu, 17 Dec 2026 17:05:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: restore SVM ranges on an unbound high
 priority workqueue
To: Philip Yang <yangp@amd.com>, Perry Yuan <perry.yuan@amd.com>,
 Alexander.Deucher@amd.com, Yifan1.Zhang@amd.com,
 amd-gfx@lists.freedesktop.org
References: <20261216073319.1228024-1-perry.yuan@amd.com>
 <fa3c600d-2b2e-44d4-9e2e-3f311669c81e@amd.com>
 <9a9352ff-6d58-45c0-9c67-31914a1addb5@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <9a9352ff-6d58-45c0-9c67-31914a1addb5@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0441.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::10) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CY8PR12MB7339:EE_
X-MS-Office365-Filtering-Correlation-Id: 3737af66-f2cf-4f9a-3864-08df5c57a6a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|261028144727099003|10067099003|261022105027099003|261021135927099003|261022075727099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261026140227099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Czhn93pY3B1HVL4msaKvVzA33wshSebCWHVUPOYV/q7A2E32xnn77svLget56CIZNXHYWhInNFTZNsNwyyNMmkvpokX/zlf5Y6IHEawmkndQVOKNYtl2zRbn6zB7aJ+tLyOEvVmlA6Jo2VlbOZyQ3eo9irvfGaie1fj4oNcGPAhiyihwtz6zUVW6KDMSRWbURtH9fn6jZsbLdv2riz7mIMdxyPlrlzt3sIh98WOfbsq9BI8LsyTAitSSEVOo8wrbzL6H9U4idO61rGRg8pTD3CMJRxbhSWi5aJI99qSsl/MX8c5wvpz/P1Ie+BjHCyxQhNPPMM83QLVP+WtdCqIUm+fzCZaEAJ3+fsen6vvfWHRx7HEnf1XvINMbFz/+Fc8I5jJ05WJhbxKmQa8w2ktAl95+HiMpvoypOvZZKvL1sv8EK/OZz0Wm2t3j+7aXiZoMACjaAELP49rBU6Iwuh7X2hkd18cdDowUvDUYmtV8c3OE6Kj84RQPWUbLDiaB+BKRnTyPdgISm1F9y5L95aao06SSiyn/w3CamaeqPe7muB6wIU9VKuY6TE9Yni497HcVYfl5ydHavwinlejhfQmblSRKkjG8bZFFIpKk/xkKvbdsLkqYDDk9HT/iiulq8uCN7beds8iO+jmDhdHX9N2S7P2uCrTPdcYQh1ApdH+cZjE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(261028144727099003)(10067099003)(261022105027099003)(261021135927099003)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261026140227099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?enVyTkxVaUlQcnNFODRoWWR3TWdJM1Q2QWNBZjdTdmJnQ2w4VzN2aHhNcUZO?=
 =?utf-8?B?THBqdDN2TzZtMUtBcGlISENaMnJDRnUvNE1OZ3c0TVJrNjdvYjBGakRLYlhm?=
 =?utf-8?B?SlVidGxLZzZHdmIyYUFMMFJIRGFCRnF3WmJQVXlPVUdMb2ZlOUZMS240MUpx?=
 =?utf-8?B?bW02dzhOb1VheEszVWJhTHJyZVRUVnhEMUphOCtJQjEzeW5LNkZ0Vm5EQ2Jk?=
 =?utf-8?B?WnV6NFhramZQb05CbThCNGh5WU81c0dYN2FmeWphTGp5ODd1YWg4UkxTZkZy?=
 =?utf-8?B?NjVLa2sxLzdqR1llWWViRGRubXdkdDFIY2NKOVJsL1lBeTQzaWs5WDFUVHZj?=
 =?utf-8?B?T29rVTZadUdRMWJ5WEpuOUpVNmdtYTRyY0t3ZVB4akl0YmNzN2xMZmVLZEJ1?=
 =?utf-8?B?cVFUNnZzNXcxMjh6Tk1wTDQ5Y0hwNXFsMHBBRW5wSEk3R3FVUmZNOXJibVhw?=
 =?utf-8?B?WXh0RytlVXZybzk2a1YybHJvckVYaFNvNzhLRTkyQmgwSHVTQlEwTm1TVUNv?=
 =?utf-8?B?aUxIL0RYa25Gc1dMSnFlV014a0FGNGV1Q2FMOHVzNVdsMkFLdzVkT1dOWDVh?=
 =?utf-8?B?K2dEeDZqVDBrc3ZkeTlLRExrTW5jeTJXRXZNQ3hQQUdDTTdZSnhnMzVCdXBh?=
 =?utf-8?B?R2dHeDFMSUV2ejdiSER2aTM2Z2I2U1VTei9nSDNhejI1TDFnSmh4ampFNmlp?=
 =?utf-8?B?ZkltejV2T0dxQk05UnByQzU3SmR5Z2U5MHN0a1E3VUJYOU16eC9oR3ZPYVh4?=
 =?utf-8?B?NmJzUTVwM0FYK0FwNXJ4Nm83RzNmU3BDOENiSVdJUU5QMm03Zjh4alVJaUx0?=
 =?utf-8?B?WkFpdWRLMVNOMVFEL0FBTEdyQUpDem5RM2ZoSUpqZlVlUzI4cWJFcEMvQTdW?=
 =?utf-8?B?bDJWRVl6czdNV3V3WElqam5EYmRRYnh6QUVaQkNMVVZiMzFqYXd3bHhyakVP?=
 =?utf-8?B?b2MwbkppYkZUK2hSem9rUUpjZTQ4VFhqdFB3WElqaGJrY3h3RTJucjdBVHdG?=
 =?utf-8?B?VWs2OHhEWmNrYVd2UFI4a1ZHcW5DdGU1c3VXeDY1VVhIVlJlSmVqUkFLUnJR?=
 =?utf-8?B?UzcxQ1o2V0VSaWpLTThtMzNyVVhYYXRqSTJSYkRuWkNxamRYZmRwUzdIcGZl?=
 =?utf-8?B?WUV6RHZtdUVBZFBRdUtwS1BKcFpKYzlDMlFScDJLYVlGT0pKSGtrb0o4QWpR?=
 =?utf-8?B?SHZUMDdpRk1JdlVPcDgremEyWDRJbnNvaCtVaEl6RWdSRFJuaFdXTCtKb0hy?=
 =?utf-8?B?cE1RbjBrWmJQTC8zVFQ1VzAvbk5UT1VqR3YyNHdsdC8ySk5rNmpCNXAyNDFP?=
 =?utf-8?B?ZkRrVk1mVHpJU0NBMnBWQUp3dnJ4bSsrM0tLL1RSMW5Bek1TcnBzUWtJMllD?=
 =?utf-8?B?bUFobzZJRmtieitpcE1FT1MrcDRNZzUzUFlodExyVmVlaWVXRmxzQzQ3NEln?=
 =?utf-8?B?emRqWjdmMHFwdGY1Ukp2L3pBd0Y1eitOYis4YkR3LzUrSEo0YUVTNVRMQndz?=
 =?utf-8?B?aVBrTCtGUUJpT3gxWnRiZ3dqL21BWWI0d0hEd3NmaGp0U2xXLzk1TDFRVFln?=
 =?utf-8?B?cW5CWWhEbkhpRU9FWWRqdTlwY1dOODdWL0FrRnpvNmYrYTZOMnZIdVFLOEEx?=
 =?utf-8?B?ZzdtbTBscm1Ec1QrRFFjTmZuMU5XL1hPSkRldkQxZk1YbnpGdWpJL0NzcTMx?=
 =?utf-8?B?SklkUlVvcG0rYkIxaWY4dkE2NWs4bHNsOVlYRnZKN1RiU0VEY3VLRmlZVjRn?=
 =?utf-8?B?ZFFFR0tWcythMmx3aGV4S1VhanhBQllSNUhmQ00vQ0twV1VHR0t3aGw1WnFE?=
 =?utf-8?B?MGMzajlOZytlSHpWeXJWYnBRS1huTTJQbjdUcUlxaU9BcXFyN1dHYS96SFhZ?=
 =?utf-8?B?VXNud202b0dsU2Y0Z05yZzVXS21tcGRldUppKy9XMzdiRkYyYjBKbkFHNWF0?=
 =?utf-8?B?UmlKWFhaQlo0RzFjSjVqbEMxdlFZUkkwbElWeVJtYjJ5VFgvN29yUU1zMFQr?=
 =?utf-8?B?WUZXdEpXM2txbzNvMm1QUVhKY2NiMThFeUJiRjFrQkJGTnZBcnRpNjFiNndi?=
 =?utf-8?B?QnVEc1lZdEJaby9ldWU4M2t3SmdONmpYa3RyZU41eUJadExsUmd0NzMzRGEv?=
 =?utf-8?B?bWFEOEVSWUlGcXlSTXFRTVpSQzZadnNzdWFubXVHTXJUYnVpMzRzeW4vS2cw?=
 =?utf-8?B?d3BBNW04SERuT0dBYjJkZDNiVzl4VVhEK1R3aDJuZXRLOVFqcWNyOCs1RERv?=
 =?utf-8?B?QW5VZnQyZm9QRGY4UXY5emIzZmpNRDJOQ3FEMXBLUFl4VDRvNEZPS0t0aDVO?=
 =?utf-8?Q?gXjEiRmQ0xdESfgl3W?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3737af66-f2cf-4f9a-3864-08df5c57a6a9
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:06:04.0492 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +Vqa4zj4pojtPrSARvR9igW3VLRxeHk2HfgZPkOrOGbiXlQpbNOh47p1nUULqO08
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7339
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 16:57, Philip Yang wrote:
> On 2026-12-16 07:19, Christian König wrote:
>> On 12/16/26 08:33, Perry Yuan wrote:
>>> With XNACK off, an MMU notifier that invalidates a mapped SVM range
>>> evicts the queues of the process and schedules svm_range_restore_work()
>>> to map the ranges again and restore the queues.
>>>
>>> The work is queued on system_freezable_wq, which is a per-CPU workqueue.
>>> It runs with normal priority on the CPU where its timer expires, which
>>> is normally the CPU on which the MMU notifier ran, and competes with the
>>> tasks running there while the queues of the process stay stopped.
>>>
>>> Queue it on a dedicated workqueue that is unbound and high priority. The
>>> workqueue is still freezable. It is visible in sysfs, so that its nice
>>> value, CPU mask and affinity scope can be changed while testing.
>>>
>>> Tested on one AMD Instinct MI308X with XNACK disabled, using
>>>
>>> The benchmark repeatedly migrates GPU-mapped SVM ranges between
>>> two NUMA nodes using move_pages(), while a GPU kernel reads one
>>> DWORD per 4 KiB page.
>>>
>>> The migration thread and GPU submission thread are pinned to
>>> CPU 16 and CPU 18, respectively. Gap is the sleep interval after
>>> each migration. Busy indicates an additional CPU-bound thread
>>> running on the migration CPU.
>> We already found that restoring the GPU context in workqueues is a bad idea to begin with, giving it elogated priority is even worse.
> The SVM restore worker currently runs on system_freezable_wq and can trigger the “hogged CPU for >10ms” warning in dmesg. Moving it to a dedicated unbound workqueue should address this warning.

No, it doesn't fix the problem it just makes the warning message go away.

> I suspect that some of the performance improvements come from running the restore worker at a higher priority. It would be useful to see the performance results with WQ_UNBOUND alone, without WQ_HIGHPRI.

Again no, that are not performance improvements it just illegally gets more time to run and that results in lesser contention.

> KFD already uses workqueues to restore GPU mappings and resume queues following VRAM eviction and SVM page migration. Could you elaborate on the issues previously encountered with restoring GPU contexts in workqueues? Is the concern primarily that the restore worker runs independently of the application's scheduling priority and CPU resource constraints?

See the recent discussion on userfaultfd on the mailing list. The approach of user a worker for the resume queues and SVM page migration is completely invalid and needs to be fixed.

Regards,
Christian.

> 
> Thanks,
> Philip
>> The thread which restores the GPU context needs to be part of the application using it and have the same priority of that.
>>
>> Absolutely clear NAK to that. The whole approach here is rejected.
>>
>> Regards,
>> Christian.
>>
>>> Before: system_freezable_wq
>>> After:  WQ_UNBOUND | WQ_HIGHPRI | WQ_FREEZABLE | WQ_SYSFS
>>>
>>> GPU kernel completion rate (kernels/s, higher is better)
>>>      Size    Gap  Busy      Before       After       Gain
>>>    16 MiB   5 ms    no    20266.74    17977.35    -11.30%
>>>    64 MiB   5 ms    no      779.33     1819.86   +133.51%
>>>    64 MiB   5 ms   yes      349.53     2993.98   +756.57%
>>>   256 MiB   5 ms    no       33.10      254.45   +668.70%
>>>    64 MiB  20 ms    no     4223.57     5254.64    +24.41%
>>>    64 MiB    off    no    16420.78    16474.99     +0.33%
>>>
>>> NUMA page migration throughput (GiB/s, higher is better)
>>>      Size    Gap  Busy      Before       After       Gain
>>>    16 MiB   5 ms    no       0.967       1.172    +21.25%
>>>    64 MiB   5 ms    no       1.144       1.379    +20.60%
>>>    64 MiB   5 ms   yes       0.682       0.796    +16.83%
>>>   256 MiB   5 ms    no       0.758       1.007    +32.93%
>>>    64 MiB  20 ms    no       1.007       1.051     +4.31%
>>>
>>> Queue suspension time (us, lower is better)
>>>      Size    Gap  Busy      Before       After      Saved
>>>    16 MiB   5 ms    no        6647        7907    -18.96%
>>>    64 MiB   5 ms    no       35945       35626     +0.89%
>>>    64 MiB   5 ms   yes       95103       60806    +36.06%
>>>   256 MiB   5 ms    no      388929      229322    +41.04%
>>>    64 MiB  20 ms    no       35975       35684     +0.81%
>>>
>>> Dispatch latency is measured from the first workqueue enqueue
>>> to svm_range_restore_work() entry, excluding the delayed-work
>>> timer.
>>>
>>> Queue suspension time is measured from kgd2kfd_quiesce_mm()
>>> entry to kgd2kfd_resume_mm() return, including scheduling delays,
>>> mapping validation and retries.
>>>
>>> Throughput values are medians of four untraced runs. Latencies
>>> are medians collected from separate ftrace runs.
>>>
>>> The dedicated workqueue reduces median restore worker dispatch
>>> latency from 5-9 ms to 4 us. Queue suspension time decreases by
>>> 36.06% under CPU contention at 64 MiB and by 41.04% at 256 MiB.
>>>
>>> The 16 MiB workload shows an 11.30% reduction in GPU kernel
>>> completion rate. Earlier worker execution also increases restore
>>> retries during ongoing page migration.
>>>
>>> Signed-off-by: Perry Yuan <perry.yuan@amd.com>
>>> ---
>>>  drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  1 +
>>>  drivers/gpu/drm/amd/amdkfd/kfd_process.c | 17 ++++++++++++++++-
>>>  drivers/gpu/drm/amd/amdkfd/kfd_svm.c     |  4 ++--
>>>  3 files changed, 19 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
>>> index 10bb14b08824..38d4ab17a10d 100644
>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
>>> @@ -1114,6 +1114,7 @@ struct amdkfd_ioctl_desc {
>>>  bool kfd_dev_is_large_bar(struct kfd_node *dev);
>>>  
>>>  struct kfd_process *create_process(const struct task_struct *thread, bool primary);
>>> +extern struct workqueue_struct *kfd_svm_restore_wq;
>>>  int kfd_process_create_wq(void);
>>>  void kfd_process_destroy_wq(void);
>>>  void kfd_cleanup_processes(void);
>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>>> index 7fc09674a3bd..c71f5fc360e0 100644
>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>>> @@ -66,6 +66,12 @@ static struct workqueue_struct *kfd_process_wq;
>>>   */
>>>  static struct workqueue_struct *kfd_restore_wq;
>>>  
>>> +/* Restoring evicted SVM ranges takes CPU time while the queues of the
>>> + * process are stopped. Unbound and high priority, so that it does not
>>> + * compete for the CPU on which the MMU notifier ran.
>>> + */
>>> +struct workqueue_struct *kfd_svm_restore_wq;
>>> +
>>>  static struct kfd_process *find_process(const struct task_struct *thread,
>>>  					bool ref);
>>>  static void kfd_process_ref_release(struct kref *ref);
>>> @@ -713,7 +719,12 @@ int kfd_process_create_wq(void)
>>>  		kfd_restore_wq = alloc_ordered_workqueue("kfd_restore_wq",
>>>  							 WQ_FREEZABLE);
>>>  
>>> -	if (!kfd_process_wq || !kfd_restore_wq) {
>>> +	if (!kfd_svm_restore_wq)
>>> +		kfd_svm_restore_wq = alloc_workqueue("kfd_svm_restore_wq",
>>> +						     WQ_UNBOUND | WQ_HIGHPRI |
>>> +						     WQ_FREEZABLE | WQ_SYSFS, 0);
>>> +
>>> +	if (!kfd_process_wq || !kfd_restore_wq || !kfd_svm_restore_wq) {
>>>  		kfd_process_destroy_wq();
>>>  		return -ENOMEM;
>>>  	}
>>> @@ -731,6 +742,10 @@ void kfd_process_destroy_wq(void)
>>>  		destroy_workqueue(kfd_restore_wq);
>>>  		kfd_restore_wq = NULL;
>>>  	}
>>> +	if (kfd_svm_restore_wq) {
>>> +		destroy_workqueue(kfd_svm_restore_wq);
>>> +		kfd_svm_restore_wq = NULL;
>>> +	}
>>>  }
>>>  
>>>  static void kfd_process_free_gpuvm(struct kgd_mem *mem,
>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>>> index e76a60e2ecaa..21d1f73bf5b7 100644
>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>>> @@ -2167,7 +2167,7 @@ static void svm_range_restore_work(struct work_struct *work)
>>>  	 */
>>>  	if (evicted_ranges && r != -ENODEV) {
>>>  		pr_debug("reschedule to restore svm range\n");
>>> -		queue_delayed_work(system_freezable_wq, &svms->restore_work,
>>> +		queue_delayed_work(kfd_svm_restore_wq, &svms->restore_work,
>>>  			msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
>>>  
>>>  		kfd_smi_event_queue_restore_rescheduled(mm);
>>> @@ -2250,7 +2250,7 @@ svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
>>>  				pr_debug("failed to quiesce KFD\n");
>>>  
>>>  			pr_debug("schedule to restore svm %p ranges\n", svms);
>>> -			queue_delayed_work(system_freezable_wq, &svms->restore_work,
>>> +			queue_delayed_work(kfd_svm_restore_wq, &svms->restore_work,
>>>  					   msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
>>>  		}
>>>  		mutex_unlock(&svms->evict_lock);
> 

