Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86054606A33C
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 15:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uv9le/5w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 233FF10EA42;
	Thu, 17 Dec 2026 15:57:29 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011007.outbound.protection.outlook.com [40.107.208.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2698410E5B0
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:57:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H6dxZ3EDymQMKDHODf59e7zxY+ZgB2XYWbOQva2hwvguxdteF/1zi9uoXECo0VSeDjNhegVb+WSFrml6hQEVB0Sq08ZwITTGhkeTPVHkc/LJezxMRwzywmHDPbtA5Fcaw+iILdyDz3if1Sj3T0BKTZK81Uy4WWtgoTxbuK7UYkz6QGpuT6Ol3ueMXFrNv7UwR98uhue32AeGJdQFqu/sR76INyO13MBgTH+I5ydrNoxJYc3+OeK7PxHlwfHUNa5zXe75spADn8urvF01JN67uRi5ZXC33Ym1iym1ovhDtFXEkpACRgLwTIe8r56T07kKHbLcc5xXodMjJF5g2kxScg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9TTYT/TtwBSA0/HM0kRC9iNZGOfmvBUnd0x5VK9SYX8=;
 b=leDmqlVBbW9uAZxJuVZx6GsKT0WH8K1a3ei81XJgSboKz0wf44j8cWe/uH1hLtqZxGa8LSc2ksvp1Vz1UHai0ZzMq/msTOEOEFq7A8HIuYmHSTJGy+NxVlgja8z22pQhaMRy/OjsRny6z8ZUF3jCB24Jo+R01jcwPKx4Dce+zARluHlCuto4U7yISaO/hfyJqzRzexcy3NxfDI61DSR13SGMadvXojqe7tw8Qc/G2znimblMHNLJGBgrBJKdlYvwvWGKrv42Mt31XetRi/Kd2JzeqnxHVwcCXJ/AKnGSc7OiDxBuN1YH5GO5sbN2E/PBCXIR6YXGsgsaGnPR0FKN0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9TTYT/TtwBSA0/HM0kRC9iNZGOfmvBUnd0x5VK9SYX8=;
 b=uv9le/5wIFgHDL+WngN4Tw+sMJE0lMZLUnXub8ejLErOqArOm7VeZgBli0rFgvVBwWjaDcBGF7EiTqhCJHtle31Ej9Ym2iMWiniIk5Q7b2M/KdFG/vOiPOrabiilVjGo3FYN/en+ffKZM4i1jt3GbHITCpUO+IGi1nLJbfIvxMw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by CY8PR12MB7489.namprd12.prod.outlook.com (2603:10b6:930:90::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 15:57:17 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 15:57:16 +0000
Content-Type: multipart/alternative;
 boundary="------------GQ0rPa6rhupVJlI1dsB0ziXc"
Message-ID: <9a9352ff-6d58-45c0-9c67-31914a1addb5@amd.com>
Date: Thu, 17 Dec 2026 10:57:14 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: restore SVM ranges on an unbound high
 priority workqueue
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Perry Yuan <perry.yuan@amd.com>, Alexander.Deucher@amd.com,
 Yifan1.Zhang@amd.com, amd-gfx@lists.freedesktop.org
References: <20261216073319.1228024-1-perry.yuan@amd.com>
 <fa3c600d-2b2e-44d4-9e2e-3f311669c81e@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <fa3c600d-2b2e-44d4-9e2e-3f311669c81e@amd.com>
X-ClientProxiedBy: YQBPR0101CA0125.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:5::28) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|CY8PR12MB7489:EE_
X-MS-Office365-Filtering-Correlation-Id: 98e570ed-7659-406e-e7dc-08df5c566c5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261021135927099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|6133799003|11063799006|4143699003|8096899003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: JOhfd+Q5NMm3ySUza/DhdP22CftehBMGrl3Hu5ICdHa//KLXZLZ4ekaGrjF+X8pQrzvYCkImbxLUIqGeck00RRBAHNC/C/FKDmc1TeRNvoFQ2w5NLeObsEK4sQ8M6+gxYiioGsvoe22QRnHTN+qRglEW8B885pyj1Inixhb+y5K4E6ZaV0d4VSZ+DSP6ZN8rJOE0t/iaSWZiZc1AIIBYr0qvOJXf9YPpw6aU4agvuiL9/197tnjHzuRu8n4IxZnhs805JmiQzB2igMoXOex0I/gDJbqpWmoxUz3PdT8TthXuUXUKlqjtRvL1UVrXqUuJDuTd9pS5eJmlRCcyrA5RktKjATRqkIA0kJv3/TI9gT0MFEIghNB3rf4rO9J/jxiQOX0nNG/EHAoZkDZXhE8pBiVahLSjJb6gs1F96hU7CfTJ9umFjdbLWGuzm/syduOCl55bzYpX52RKHVSsTXy9UvKUo5N7OnhRmSj5imEmbEDYBF74fk0kQ7rwxYDTB7PoYTZHZn3dfQVsoeSqW+O+seZGaTgYRBLAZSKrKWIO800V0X4LKhtStQv/SnQuCKElZhpKr3T85dSu8pphM6JWDxwJPjjnYzTitUufbdneVndh4TPgsXcNZySjpgvO4f9Fc6K0Zm28TPJWzpAPZgoDn8bG5HUaSzHyCQXIlcqd1ps=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261021135927099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(6133799003)(11063799006)(4143699003)(8096899003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VjAyWnd1ajRnVWRkVVc2YzZRbTdTU05iYVl5OEM0ZkhFOElkK3QvWjljdzRX?=
 =?utf-8?B?bS9FUHNGc0tmaDN6RGh4NlVDZDlzTnZCU01XZnpKV1NIQ1NNdEMxZnNXSk1a?=
 =?utf-8?B?Mll3ZTNaRVVXWW1KcWdZWFFFWGwzY2liVWV1ZzhXV3c5UkZ4NnhvUVIyN3lh?=
 =?utf-8?B?TlVGcG5mend3ZDdwY1ZGN01XNnFVRWdPbE94S1RWTkJuRFptUzFIYWVtRkU0?=
 =?utf-8?B?TkNIT1VLQmYzSnIyU1c0Q3lGK01QMXhQak5uOTAvVVZwNDVHUG9EdHo0a0JV?=
 =?utf-8?B?OVN1djU1b0JYSDVlUWhka3RHWmQ0VGJMVGF6YVBUNUdGeDMzS1lFRzdUbXNG?=
 =?utf-8?B?V3UvdnE1YUMwaDBjWjV2MURremw2MWJUcmhHT1ZUc0M3UXkvSlpkMEdIQ2ox?=
 =?utf-8?B?NkNpVnJySjFaSm8zeDBReCtHNnYwSHB2b0luL2szNVVTdW1IUXM2KytNeTF3?=
 =?utf-8?B?eDEvSlJyaGlNSmpmN0lVTnBRUDJwT1g5T2h3NFhXTHpteFg0dktWL3RFRW9t?=
 =?utf-8?B?b0V0ZDlSYXppODBOakF3RVBHRmRqWHVRVTFtb2cvb3FTdFN3ZlMvZnlKU3RQ?=
 =?utf-8?B?SkNCS3UvZFRRVEFQZjl4ZzIvWlljSExkdmx3cVJsOWFybTl2RnhXd2xOSXV2?=
 =?utf-8?B?c3ArT2ZzV1dJam94UzZHMXJ0SE9YZ1JscHNWSnBDWVpTSllXUnFmQ2RCd2xK?=
 =?utf-8?B?eVNvMHpvRDk4TjNoMk5PNGVYQ05KKzlLSG5tQ1FtVDk3MU5pYjBCbDRvUE1w?=
 =?utf-8?B?MHd5bEIxYjBBZ0F1Q0tKQ1FRZmZzN2E4bm16Sy9ieUdPYTlQek5JdXdqeWVH?=
 =?utf-8?B?bzd2TGViUDhneDJlRGt3dG1BQVc2M3h1Y3F6UmxEd2syL0NMR3QySTdQV09F?=
 =?utf-8?B?R1UrOHM2VWJKS2xZYnJtUjBMZHN3NkE3bHNzUnhqbzJFY2h5TVoxMWhIb3hw?=
 =?utf-8?B?MmJzWlE1Z1dWQ0o3S2NQSGU3OGc5M2wzTnpLSDBQOEVpbTEweUR4Qmh6TTRG?=
 =?utf-8?B?anIvM0xJTWxXS2F6NHZsa01EMHJmUG92bTRWaHA2ZUVMMnlXejVDMmc5czhj?=
 =?utf-8?B?K2lTcFVkOVNKYUc5azhTL3cxUzB2d25NWXZqVXlyWDJsbHl0N3VnZkhjQkJs?=
 =?utf-8?B?NlVEN3lUUkpEa3planRNWHZjUit1cW1NYmpkdjJXOWxuWkVKcEJrQ1pQTTRW?=
 =?utf-8?B?T0pUdDl4dSswc2xuc1l6ZjRVeTFBME5OUjR3YUNHeU9nbEVKbUJkenk5UzNr?=
 =?utf-8?B?MExYdXd1VFZ4VFpjVi9uSkxDNG9LK0IwUzZ2T0lWd0JDejBseEk0WlNSWU56?=
 =?utf-8?B?RVkxeW9tVmZVVEdIUWtKVllYSXlqTFppdzhSVHVCWTAvdHBIMVo0OXd5QXVI?=
 =?utf-8?B?ZjdJMWxTS3AyNEFNMkovd010Z1VGSkFFMWo5NFJkOU93Uit1bHkyeUJ3UmdT?=
 =?utf-8?B?NjBZSjYzaFV5SC9MdGZ4VCtuU2F2TThMakt2SjlaTlBIcVYyK1EyYVgxNkFY?=
 =?utf-8?B?QlRGOW5KS29HRysvcVhmSHJVZnZGd2dJdEREcUE3K1JBTElkSWpTSWplTDRI?=
 =?utf-8?B?NkNRa2tuaitjZzJna0dzbFlBV3h0eVFrNGNuZk80WHd2TFdHbzVGNnN4cmRw?=
 =?utf-8?B?NU8zckhCOTYvRW1kVkxSSk5oZGYwdk9ibnFRU2RTcDU2KzZDcVUrcXE3L2V6?=
 =?utf-8?B?eWtSZFp4a1U1VXN2Ynphc29SMkNmOW9SWTBKV3JmQkhka0wzZmdaZ3BYWk50?=
 =?utf-8?B?aDF0cnQvQUlnOUkrMlZVbVVIZlNMVHBNRVpIUGJ4dUNmaWlWeDJuc3E3SWRQ?=
 =?utf-8?B?ODlYTXlRa0VqOXpjcjNmOEU1WFBWY3NzbUFqeTgzd1hBTnVBQ3Azdytnckk5?=
 =?utf-8?B?RXJKSDNXakdjUGp2RXFwc291ZGFrU3Z3eEZLOEFOL21QRmduam9Xajc5Z1dR?=
 =?utf-8?B?SXVDdFR2MGZONGdoZ2dVUmEyOStCWEdzdzIvK3pvcmVVM0ZqUFNJbkZueDV4?=
 =?utf-8?B?YnpxN3pOT0orZU9DbTRWNTVlVEdHQkM2d093TUFTc0U2WXA1eHpUSnpha0tI?=
 =?utf-8?B?bXpzSmROZGtyMEpHOWpqZ1Fvb1doUWx3Z1BtVGZZWXZFM0xGWXp0czlQTzVl?=
 =?utf-8?B?SWVDMzVna0hLRFlyRkZkR1owTyswczdvbXFtQXJjdFBXMnBUcFErSHdlL01O?=
 =?utf-8?B?cDh5VTdzT2YwLzhkVzBkQWJ2NWZ1cklueVJicFBhZjF6SzhVUGo1Q2pSckdn?=
 =?utf-8?B?UEFKUVdqbWI2Vk83Qjh3OEJFdlVLL3lMcmpOL25ZNGprL21pdlR1RFVwcmVh?=
 =?utf-8?Q?AXLZZ11fDqMwN4Gnsd?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 98e570ed-7659-406e-e7dc-08df5c566c5e
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:57:16.8368 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ta+Loz1UkmyH/d24dUPGhuKkegAgQYY8XPZOV5ASoDpxY+ouA8WUBnpIBceBGxrm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7489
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

--------------GQ0rPa6rhupVJlI1dsB0ziXc
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 2026-12-16 07:19, Christian König wrote:
> On 12/16/26 08:33, Perry Yuan wrote:
>> With XNACK off, an MMU notifier that invalidates a mapped SVM range
>> evicts the queues of the process and schedules svm_range_restore_work()
>> to map the ranges again and restore the queues.
>>
>> The work is queued on system_freezable_wq, which is a per-CPU workqueue.
>> It runs with normal priority on the CPU where its timer expires, which
>> is normally the CPU on which the MMU notifier ran, and competes with the
>> tasks running there while the queues of the process stay stopped.
>>
>> Queue it on a dedicated workqueue that is unbound and high priority. The
>> workqueue is still freezable. It is visible in sysfs, so that its nice
>> value, CPU mask and affinity scope can be changed while testing.
>>
>> Tested on one AMD Instinct MI308X with XNACK disabled, using
>>
>> The benchmark repeatedly migrates GPU-mapped SVM ranges between
>> two NUMA nodes using move_pages(), while a GPU kernel reads one
>> DWORD per 4 KiB page.
>>
>> The migration thread and GPU submission thread are pinned to
>> CPU 16 and CPU 18, respectively. Gap is the sleep interval after
>> each migration. Busy indicates an additional CPU-bound thread
>> running on the migration CPU.
> We already found that restoring the GPU context in workqueues is a bad idea to begin with, giving it elogated priority is even worse.
The SVM restore worker currently runs on system_freezable_wq and can 
trigger the “hogged CPU for >10ms” warning in dmesg. Moving it to a 
dedicated unbound workqueue should address this warning.

I suspect that some of the performance improvements come from running 
the restore worker at a higher priority. It would be useful to see the 
performance results with WQ_UNBOUND alone, without WQ_HIGHPRI.

KFD already uses workqueues to restore GPU mappings and resume queues 
following VRAM eviction and SVM page migration. Could you elaborate on 
the issues previously encountered with restoring GPU contexts in 
workqueues? Is the concern primarily that the restore worker runs 
independently of the application's scheduling priority and CPU resource 
constraints?

Thanks,
Philip
>
> The thread which restores the GPU context needs to be part of the application using it and have the same priority of that.
>
> Absolutely clear NAK to that. The whole approach here is rejected.
>
> Regards,
> Christian.
>
>> Before: system_freezable_wq
>> After:  WQ_UNBOUND | WQ_HIGHPRI | WQ_FREEZABLE | WQ_SYSFS
>>
>> GPU kernel completion rate (kernels/s, higher is better)
>>       Size    Gap  Busy      Before       After       Gain
>>     16 MiB   5 ms    no    20266.74    17977.35    -11.30%
>>     64 MiB   5 ms    no      779.33     1819.86   +133.51%
>>     64 MiB   5 ms   yes      349.53     2993.98   +756.57%
>>    256 MiB   5 ms    no       33.10      254.45   +668.70%
>>     64 MiB  20 ms    no     4223.57     5254.64    +24.41%
>>     64 MiB    off    no    16420.78    16474.99     +0.33%
>>
>> NUMA page migration throughput (GiB/s, higher is better)
>>       Size    Gap  Busy      Before       After       Gain
>>     16 MiB   5 ms    no       0.967       1.172    +21.25%
>>     64 MiB   5 ms    no       1.144       1.379    +20.60%
>>     64 MiB   5 ms   yes       0.682       0.796    +16.83%
>>    256 MiB   5 ms    no       0.758       1.007    +32.93%
>>     64 MiB  20 ms    no       1.007       1.051     +4.31%
>>
>> Queue suspension time (us, lower is better)
>>       Size    Gap  Busy      Before       After      Saved
>>     16 MiB   5 ms    no        6647        7907    -18.96%
>>     64 MiB   5 ms    no       35945       35626     +0.89%
>>     64 MiB   5 ms   yes       95103       60806    +36.06%
>>    256 MiB   5 ms    no      388929      229322    +41.04%
>>     64 MiB  20 ms    no       35975       35684     +0.81%
>>
>> Dispatch latency is measured from the first workqueue enqueue
>> to svm_range_restore_work() entry, excluding the delayed-work
>> timer.
>>
>> Queue suspension time is measured from kgd2kfd_quiesce_mm()
>> entry to kgd2kfd_resume_mm() return, including scheduling delays,
>> mapping validation and retries.
>>
>> Throughput values are medians of four untraced runs. Latencies
>> are medians collected from separate ftrace runs.
>>
>> The dedicated workqueue reduces median restore worker dispatch
>> latency from 5-9 ms to 4 us. Queue suspension time decreases by
>> 36.06% under CPU contention at 64 MiB and by 41.04% at 256 MiB.
>>
>> The 16 MiB workload shows an 11.30% reduction in GPU kernel
>> completion rate. Earlier worker execution also increases restore
>> retries during ongoing page migration.
>>
>> Signed-off-by: Perry Yuan<perry.yuan@amd.com>
>> ---
>>   drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  1 +
>>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 17 ++++++++++++++++-
>>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c     |  4 ++--
>>   3 files changed, 19 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
>> index 10bb14b08824..38d4ab17a10d 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
>> @@ -1114,6 +1114,7 @@ struct amdkfd_ioctl_desc {
>>   bool kfd_dev_is_large_bar(struct kfd_node *dev);
>>   
>>   struct kfd_process *create_process(const struct task_struct *thread, bool primary);
>> +extern struct workqueue_struct *kfd_svm_restore_wq;
>>   int kfd_process_create_wq(void);
>>   void kfd_process_destroy_wq(void);
>>   void kfd_cleanup_processes(void);
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> index 7fc09674a3bd..c71f5fc360e0 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> @@ -66,6 +66,12 @@ static struct workqueue_struct *kfd_process_wq;
>>    */
>>   static struct workqueue_struct *kfd_restore_wq;
>>   
>> +/* Restoring evicted SVM ranges takes CPU time while the queues of the
>> + * process are stopped. Unbound and high priority, so that it does not
>> + * compete for the CPU on which the MMU notifier ran.
>> + */
>> +struct workqueue_struct *kfd_svm_restore_wq;
>> +
>>   static struct kfd_process *find_process(const struct task_struct *thread,
>>   					bool ref);
>>   static void kfd_process_ref_release(struct kref *ref);
>> @@ -713,7 +719,12 @@ int kfd_process_create_wq(void)
>>   		kfd_restore_wq = alloc_ordered_workqueue("kfd_restore_wq",
>>   							 WQ_FREEZABLE);
>>   
>> -	if (!kfd_process_wq || !kfd_restore_wq) {
>> +	if (!kfd_svm_restore_wq)
>> +		kfd_svm_restore_wq = alloc_workqueue("kfd_svm_restore_wq",
>> +						     WQ_UNBOUND | WQ_HIGHPRI |
>> +						     WQ_FREEZABLE | WQ_SYSFS, 0);
>> +
>> +	if (!kfd_process_wq || !kfd_restore_wq || !kfd_svm_restore_wq) {
>>   		kfd_process_destroy_wq();
>>   		return -ENOMEM;
>>   	}
>> @@ -731,6 +742,10 @@ void kfd_process_destroy_wq(void)
>>   		destroy_workqueue(kfd_restore_wq);
>>   		kfd_restore_wq = NULL;
>>   	}
>> +	if (kfd_svm_restore_wq) {
>> +		destroy_workqueue(kfd_svm_restore_wq);
>> +		kfd_svm_restore_wq = NULL;
>> +	}
>>   }
>>   
>>   static void kfd_process_free_gpuvm(struct kgd_mem *mem,
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>> index e76a60e2ecaa..21d1f73bf5b7 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
>> @@ -2167,7 +2167,7 @@ static void svm_range_restore_work(struct work_struct *work)
>>   	 */
>>   	if (evicted_ranges && r != -ENODEV) {
>>   		pr_debug("reschedule to restore svm range\n");
>> -		queue_delayed_work(system_freezable_wq, &svms->restore_work,
>> +		queue_delayed_work(kfd_svm_restore_wq, &svms->restore_work,
>>   			msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
>>   
>>   		kfd_smi_event_queue_restore_rescheduled(mm);
>> @@ -2250,7 +2250,7 @@ svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
>>   				pr_debug("failed to quiesce KFD\n");
>>   
>>   			pr_debug("schedule to restore svm %p ranges\n", svms);
>> -			queue_delayed_work(system_freezable_wq, &svms->restore_work,
>> +			queue_delayed_work(kfd_svm_restore_wq, &svms->restore_work,
>>   					   msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
>>   		}
>>   		mutex_unlock(&svms->evict_lock);

--------------GQ0rPa6rhupVJlI1dsB0ziXc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-16 07:19, Christian König
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:fa3c600d-2b2e-44d4-9e2e-3f311669c81e@amd.com">
      <pre wrap="" class="moz-quote-pre">On 12/16/26 08:33, Perry Yuan wrote:
</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">With XNACK off, an MMU notifier that invalidates a mapped SVM range
evicts the queues of the process and schedules svm_range_restore_work()
to map the ranges again and restore the queues.

The work is queued on system_freezable_wq, which is a per-CPU workqueue.
It runs with normal priority on the CPU where its timer expires, which
is normally the CPU on which the MMU notifier ran, and competes with the
tasks running there while the queues of the process stay stopped.

Queue it on a dedicated workqueue that is unbound and high priority. The
workqueue is still freezable. It is visible in sysfs, so that its nice
value, CPU mask and affinity scope can be changed while testing.

Tested on one AMD Instinct MI308X with XNACK disabled, using

The benchmark repeatedly migrates GPU-mapped SVM ranges between
two NUMA nodes using move_pages(), while a GPU kernel reads one
DWORD per 4 KiB page.

The migration thread and GPU submission thread are pinned to
CPU 16 and CPU 18, respectively. Gap is the sleep interval after
each migration. Busy indicates an additional CPU-bound thread
running on the migration CPU.
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
We already found that restoring the GPU context in workqueues is a bad idea to begin with, giving it elogated priority is even worse.</pre>
    </blockquote>
    The SVM restore worker currently runs on system_freezable_wq and can
    trigger the “hogged CPU for &gt;10ms” warning in dmesg. Moving it to
    a dedicated unbound workqueue should address this warning.<br>
    <br>
    I suspect that some of the performance improvements come from
    running the restore worker at a higher priority. It would be useful
    to see the performance results with WQ_UNBOUND alone, without
    WQ_HIGHPRI.<br>
    <br>
    KFD already uses workqueues to restore GPU mappings and resume
    queues following VRAM eviction and SVM page migration. Could you
    elaborate on the issues previously encountered with restoring GPU
    contexts in workqueues? Is the concern primarily that the restore
    worker runs independently of the application's scheduling priority
    and CPU resource constraints?<br>
    <br>
    Thanks,<br>
    Philip
    <blockquote type="cite" cite="mid:fa3c600d-2b2e-44d4-9e2e-3f311669c81e@amd.com">
      <pre wrap="" class="moz-quote-pre">

The thread which restores the GPU context needs to be part of the application using it and have the same priority of that.

Absolutely clear NAK to that. The whole approach here is rejected.

Regards,
Christian.

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">
Before: system_freezable_wq
After:  WQ_UNBOUND | WQ_HIGHPRI | WQ_FREEZABLE | WQ_SYSFS

GPU kernel completion rate (kernels/s, higher is better)
     Size    Gap  Busy      Before       After       Gain
   16 MiB   5 ms    no    20266.74    17977.35    -11.30%
   64 MiB   5 ms    no      779.33     1819.86   +133.51%
   64 MiB   5 ms   yes      349.53     2993.98   +756.57%
  256 MiB   5 ms    no       33.10      254.45   +668.70%
   64 MiB  20 ms    no     4223.57     5254.64    +24.41%
   64 MiB    off    no    16420.78    16474.99     +0.33%

NUMA page migration throughput (GiB/s, higher is better)
     Size    Gap  Busy      Before       After       Gain
   16 MiB   5 ms    no       0.967       1.172    +21.25%
   64 MiB   5 ms    no       1.144       1.379    +20.60%
   64 MiB   5 ms   yes       0.682       0.796    +16.83%
  256 MiB   5 ms    no       0.758       1.007    +32.93%
   64 MiB  20 ms    no       1.007       1.051     +4.31%

Queue suspension time (us, lower is better)
     Size    Gap  Busy      Before       After      Saved
   16 MiB   5 ms    no        6647        7907    -18.96%
   64 MiB   5 ms    no       35945       35626     +0.89%
   64 MiB   5 ms   yes       95103       60806    +36.06%
  256 MiB   5 ms    no      388929      229322    +41.04%
   64 MiB  20 ms    no       35975       35684     +0.81%

Dispatch latency is measured from the first workqueue enqueue
to svm_range_restore_work() entry, excluding the delayed-work
timer.

Queue suspension time is measured from kgd2kfd_quiesce_mm()
entry to kgd2kfd_resume_mm() return, including scheduling delays,
mapping validation and retries.

Throughput values are medians of four untraced runs. Latencies
are medians collected from separate ftrace runs.

The dedicated workqueue reduces median restore worker dispatch
latency from 5-9 ms to 4 us. Queue suspension time decreases by
36.06% under CPU contention at 64 MiB and by 41.04% at 256 MiB.

The 16 MiB workload shows an 11.30% reduction in GPU kernel
completion rate. Earlier worker execution also increases restore
retries during ongoing page migration.

Signed-off-by: Perry Yuan <a class="moz-txt-link-rfc2396E" href="mailto:perry.yuan@amd.com">&lt;perry.yuan@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  1 +
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 17 ++++++++++++++++-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c     |  4 ++--
 3 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 10bb14b08824..38d4ab17a10d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1114,6 +1114,7 @@ struct amdkfd_ioctl_desc {
 bool kfd_dev_is_large_bar(struct kfd_node *dev);
 
 struct kfd_process *create_process(const struct task_struct *thread, bool primary);
+extern struct workqueue_struct *kfd_svm_restore_wq;
 int kfd_process_create_wq(void);
 void kfd_process_destroy_wq(void);
 void kfd_cleanup_processes(void);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 7fc09674a3bd..c71f5fc360e0 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -66,6 +66,12 @@ static struct workqueue_struct *kfd_process_wq;
  */
 static struct workqueue_struct *kfd_restore_wq;
 
+/* Restoring evicted SVM ranges takes CPU time while the queues of the
+ * process are stopped. Unbound and high priority, so that it does not
+ * compete for the CPU on which the MMU notifier ran.
+ */
+struct workqueue_struct *kfd_svm_restore_wq;
+
 static struct kfd_process *find_process(const struct task_struct *thread,
 					bool ref);
 static void kfd_process_ref_release(struct kref *ref);
@@ -713,7 +719,12 @@ int kfd_process_create_wq(void)
 		kfd_restore_wq = alloc_ordered_workqueue(&quot;kfd_restore_wq&quot;,
 							 WQ_FREEZABLE);
 
-	if (!kfd_process_wq || !kfd_restore_wq) {
+	if (!kfd_svm_restore_wq)
+		kfd_svm_restore_wq = alloc_workqueue(&quot;kfd_svm_restore_wq&quot;,
+						     WQ_UNBOUND | WQ_HIGHPRI |
+						     WQ_FREEZABLE | WQ_SYSFS, 0);
+
+	if (!kfd_process_wq || !kfd_restore_wq || !kfd_svm_restore_wq) {
 		kfd_process_destroy_wq();
 		return -ENOMEM;
 	}
@@ -731,6 +742,10 @@ void kfd_process_destroy_wq(void)
 		destroy_workqueue(kfd_restore_wq);
 		kfd_restore_wq = NULL;
 	}
+	if (kfd_svm_restore_wq) {
+		destroy_workqueue(kfd_svm_restore_wq);
+		kfd_svm_restore_wq = NULL;
+	}
 }
 
 static void kfd_process_free_gpuvm(struct kgd_mem *mem,
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index e76a60e2ecaa..21d1f73bf5b7 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -2167,7 +2167,7 @@ static void svm_range_restore_work(struct work_struct *work)
 	 */
 	if (evicted_ranges &amp;&amp; r != -ENODEV) {
 		pr_debug(&quot;reschedule to restore svm range\n&quot;);
-		queue_delayed_work(system_freezable_wq, &amp;svms-&gt;restore_work,
+		queue_delayed_work(kfd_svm_restore_wq, &amp;svms-&gt;restore_work,
 			msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
 
 		kfd_smi_event_queue_restore_rescheduled(mm);
@@ -2250,7 +2250,7 @@ svm_range_evict(struct svm_range *prange, struct mm_struct *mm,
 				pr_debug(&quot;failed to quiesce KFD\n&quot;);
 
 			pr_debug(&quot;schedule to restore svm %p ranges\n&quot;, svms);
-			queue_delayed_work(system_freezable_wq, &amp;svms-&gt;restore_work,
+			queue_delayed_work(kfd_svm_restore_wq, &amp;svms-&gt;restore_work,
 					   msecs_to_jiffies(AMDGPU_SVM_RANGE_RESTORE_DELAY_MS));
 		}
 		mutex_unlock(&amp;svms-&gt;evict_lock);
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------GQ0rPa6rhupVJlI1dsB0ziXc--
