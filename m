Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183FD606A329
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 11:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=H8mQdBQU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA92110FE05;
	Tue, 15 Dec 2026 11:52:57 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F213E10FE0C
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 11:52:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ME0NzDencEAkgexeayX/FHn/25UrcqpvIjomnUC7e9woXGlVRHHx70UmALXmMsUYw5qz14scGfnrgYua7vhh21RXLaXE2pUcNsrSnXdbm+POQUr4LRHYkNtVlDLxJ8KurxTU8/VhqYU6/ZM/uPcHdEj1yNNfxP0kwKHX6lAfGkH31EiJ0nm2+sODE86+duG1iXD+LO/nioMYscZmtwdzWDB/lWEh2UZIHLhiXNiUHY1Y7O8bcBJAMMgW6V42puREgyUXyaZDHkdDwbqFuTSo1NEsnr13qbNdacVpTK7vVy4t3da0rqRKF0MaV4q8pkTwAnPcorWYLz83po22+tTeqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DSnt8yXWI/PgAayyDsxm9tX2hM/9OwfcI1FB0qVbE30=;
 b=N6Jk9PVpYzVx9cNs0Dbof7lBFsw9YtiVzjU/NYRP2wk657CqY+pHuL4wisTV4rbNh8ZWRVhU/+uad8fiuvWAW5exyKGKqV9TsowUCdNyF/3R7WTOsC5DiSk2kFa9f1n63AWrnYsV2KZX7g6IJBv+wlmjbtXSGbKJ12Y5LzQg/cnenQDzYe3ZI/QFomq/1Mcv0Uee1PiFXq2R968v4DOS0jmNKBx2ebq/3iJ7M9PA//cUw3WFrd9JOk4vLdkqCIClnOugQqaaxHFHzKnoQ1Y751vNFwFVvNf2Dx5Qe3GNBoJSsf0uUDns/uq/Og72KMLO3ncNRR20FGuKE0n2rBU/Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DSnt8yXWI/PgAayyDsxm9tX2hM/9OwfcI1FB0qVbE30=;
 b=H8mQdBQUy2L6LWqM1dktE0p+LbA+jCtXOFZCXjbrK/5r9Z1UGvZCuOTOG3e5DJYdDcONXhH83lVCezM8wOS8dsCjioFzVnZE3YnhiCoW0q1974JsT+VPWttOQOG7zKph+IflOL8R0k3Q31McZZwHG+A4U9taKTovG4lbPCedKwI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by DM4PR12MB6448.namprd12.prod.outlook.com (2603:10b6:8:8a::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 11:52:46 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 11:52:46 +0000
Message-ID: <b371ad4a-6a15-4390-b016-3fb7bed3f799@amd.com>
Date: Tue, 15 Dec 2026 17:22:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
To: Dusica Milinkovic <Dusica.Milinkovic@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Jesse Zhang <jesse.zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0258.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::6) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|DM4PR12MB6448:EE_
X-MS-Office365-Filtering-Correlation-Id: 7efa56dc-1a9f-4582-929d-08df5aa1ef3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261009221227099003|261022075727099003|261021123027099003|261026121527099003|261021121427099003|6133799003|261026140227099003|4143699003|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info: aubQ+ID3C8akonq5zQoEp3xjJImiOH+4AF7s51fLanQFXw4Z5sVFngc0APZFwx0oWtucYtlv1IMO2B1uJNnefm/OxvWuPnwYR+6/SWgsoMHd/A6hxp6unh8quQxG5z8xul/cKiAqfVDp1yGZFKwWEYjCBtFZ2E8YTO1aJnw9HytBHhI38sSTePMpknvPfBe412qeyQwDAOxFtPVovXh4vEG8zq6HmQyMGNkRt0ucUdy77JTsTGyen7YdFR9v+VBTC+sKELKrASiUPFBuGPBfvt5OoY5C2xBJFy14iykdvZRQZoJHjdDxXzDbDvRqt/R407YtfbGXES2g+3XxSP8gbkjkL9usM+A3OvnsCoSZsq8AAaoo2UJ7krT4cWHOAjRfkinbmp4GpP464mQdt+sN+wEsBi4og8H4d6ftRW9omEm/NkQ2t/0XwfCxGSdwOIMnehWM/Dc/rmJpfsyeYPNhfVlpLaRJY3aAXtTfLM/il946EyHJMbRTcR2IELlFoi+mJz8JEjqyn+UZ7pkRyP9KFNdTLq/TlbkQu10YNRnB8ykjgPnKNsyPb93dbnMkUYG6TwTW9+G6qJ7+9tigvTXJg54vd5OKa2YnE5baXbvWCtMApCHbuTMEIrCUMrS4QY0R0u4zxMH30Zky6YUev05q1FIvcaDSttSJ9D7KOO0bbl4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261009221227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261021121427099003)(6133799003)(261026140227099003)(4143699003)(11063799006)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TFUvTWtyRUsvY0x5aWFvbTNQWUFncmVrRGE0a1Q5YlpRWktPc3FwVXBBOTJo?=
 =?utf-8?B?ZGtYUE1xOTg0VEczV1h1WVNOZVZrbEx1WEhETi9qN2VxUlMwaWJtSHFXYlFy?=
 =?utf-8?B?VVV2VVFEdmZqT3pNbW9oeWdSVnp2M1JMK0FZMldYSmptdTZrcXVCY2R2QlNX?=
 =?utf-8?B?M212WWs4RDVNMEtZellibUJiWndQZnVsenk4TnRSNklpcVVsUGZybTZRcDl1?=
 =?utf-8?B?M2h4ZThxY3gvd1BLWGRqYkNVZGU3cE4wejgzNGVSelFESS9UOUJNUExWdVdG?=
 =?utf-8?B?aE5UckR6RUpWT2R2UXcvYi9wMktVV29waS9SQkFwWFYzMjZyTkh4Qm1QMGFp?=
 =?utf-8?B?UXhXM1hEbGRuUkIrdkZmeEVKQmxFTHlLUURqTzdMREJHZmlqU1gxTkNRZmZ1?=
 =?utf-8?B?N2J0QlBqTGRCcGVKZHNxRDFsT28zb3czNFRkWTFHWHMvOG9YZnBpNGo4Z2Na?=
 =?utf-8?B?alQzdTBBNGpBcnV3Ymk4RVJ2Zm1zSFNPMXlSeDhtN2xsTTZnQjlJeDlIbUhm?=
 =?utf-8?B?eFZCdUY1cFBuSzJ1ODFPTlU5ZWNBN0hxa2ZodE5FK1MwSXBBTjI5UjFzT1Yv?=
 =?utf-8?B?clVwTTIvb3NQaHBUK01hcjI5Snl4a2Y1eXdweWg1OWdBQTNMc2VFWWdQaTZ5?=
 =?utf-8?B?ZkVLclJIdlNOK0pKVTVmbWdObm5aMmUyaUpiYi8zdGlrTDhuT2NvUGhDRlRH?=
 =?utf-8?B?OXlsd1JER2c5OXpIcFN3b3dvTVNwV0dZV05tNjY2RTE4Vk10VHhTNHhiZ0dy?=
 =?utf-8?B?em5LeDQrZFVIOEg0emg5enZ1UHZZUmJyZWk5VmFndDVGSGxCeC9HTWRZc0No?=
 =?utf-8?B?aytRTVZtY01ONTVrTythRWYveHM2T3l6d0RienQvSENJV2grK2JySm9Tb0Vv?=
 =?utf-8?B?MDVNV3BqandyQ1V1dkppaWE0aXcvUEoyWVNMZXlYcCtWcWFveTh5NlJhUTYx?=
 =?utf-8?B?dmtJY3d4aTF4dUZlZENlakpWRXQvbWFmVG0zN0o4OG9zTWVqTklPQTU5T21k?=
 =?utf-8?B?Q3YrendCSkdFZXZQWG84dzVER0dNRmRJcVFsdnlVZXJJU1hDK205OTQ0RVBl?=
 =?utf-8?B?bHRPYXdkalViSXhGeFdVaXFiM1hjKzVmdWxPSmNESHFXOG9ZR08zRkUyZHpR?=
 =?utf-8?B?R3pacnBMRGVwRGNGVk1iSkw0dkROaDJkelAxb1JDMlRUTC9DUHg4bzU1WTRQ?=
 =?utf-8?B?TFJ4SHhzcyt4MTBxOHZCVWdsQTloS0FSd0tONWppamVjM01qdVpwbGlaUVVj?=
 =?utf-8?B?ZzZrZTlsalpnMm5Qalhzb25kV2ZBT2NVd015VEVET29xakRBSlFzSk1EWDZ2?=
 =?utf-8?B?ZzJlWUYwQUkwQ0V0WEdMaUNySStwa25QdUU4R25vQkdFL0gzM3p0eG5JMTYr?=
 =?utf-8?B?UGRxWXJWaWsrbE4rWHhkQ2s5YXF1SkdNSWVycUE4UW5Ha3E1bkdkL1huUmJj?=
 =?utf-8?B?Y1NjVUIydVlqcmNhSENHd2dqbDhzZHZHK2x5U1hYRUxzblJ1RWIrQlcyVVl0?=
 =?utf-8?B?cHRNU1RlZEM4Q1ZMZnlIWnE2WjRLbEtqSHB4c2M2OXhwbnJuSzBMWmhOeU5q?=
 =?utf-8?B?NzlBMVJ2dnZJbmFhT09PVTh3NHFlc3hBcnRYNnZYZjlVOVJVYWpKbGt5QTRY?=
 =?utf-8?B?RG13YTFYMU96UFZFM2piQU82TFY0b0hCSVpVZ0NWVjloeXRFMkZhb0dRRHRW?=
 =?utf-8?B?clVrZjU1VFlZWjVLQnJscjd4TE96OEl6Yys3eVpGeExFYzlCWUVYdjJTbXpH?=
 =?utf-8?B?N2IwcmVhQ01JaENzaWNybzY3VTVzTFdYTEt5VU4zaFB3UVU3aG0wNHMyd251?=
 =?utf-8?B?cjZqTmpXZlcrNUZEeGE2YUtaUTlGZnFPRExNMHA3dlZudGFFYTFIZzFyMmhh?=
 =?utf-8?B?VWlRVHdWbzFLNzc3ejlaVVZWVkdYY0hKaEszYlFkYlJ1TkQzaDlBNTdSRko3?=
 =?utf-8?B?OUY0SXNreC9ta2dFMWd4cXRQaTJVQWZvbkZodWF4ZmxlL2ozeStueE1tRGww?=
 =?utf-8?B?QlEweXNsM1NXV25Fb0ZTUW45V3lvWFF3V0w4UmRjY3lKWllzYlJyMU40ZnZD?=
 =?utf-8?B?eGxlcS9SZmdSRmg2ZHM2UnVWc2VXblN4Y0w5ZG1iamNHQlpYckxoUEdhdGox?=
 =?utf-8?B?VVV5V1JacmFldk1qUldqZ2NSbnJhTlVubnRoMUNBWmY2NmRTbUJlVDlkaC90?=
 =?utf-8?B?bHJqWnpoRGo2Rjlucm5jaC96WmVpd05tMUZZdDczQ3hIVmQ3dHVndVlYMlRF?=
 =?utf-8?B?Z3VsSGZxWFNESUJhK3lBMndZcWlGYWpGMDFianhEVGZiemM3NnIraVZTM0Jx?=
 =?utf-8?Q?JTed2lC65A6Vqd+CKC?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7efa56dc-1a9f-4582-929d-08df5aa1ef3e
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:52:46.3679 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1D2MKRDmo9KYOVCvX3xyZQtRZw/EUxBSZN08IUwvvrDnNJrQ6XFbGZ8f5rplun6q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6448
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14-Dec-26 7:04 PM, Dusica Milinkovic wrote:
> [why]
> amdgpu_device_pre_asic_reset() force completes all HW fences before the
> engines are stopped. Engines which were not hung keep executing until
> the ASIC reset (bare metal) or until the FLR done by the host (SR-IOV).
> This has two consequences:
> 
> - the fences are signaled while the engines can still access the memory of
>    those jobs, so it can be freed or reused while the GPU still uses it.
> - the still running engines write an older seq over the force completed
>    one. After the reset the first submission emits a pipeline sync waiting
>    for sync_seq, which never arrives, the IB test times out and the reset
>    fails.
> 
> The second one is seen on an SR-IOV VF where a compute ring hangs while
> a gfx workload is running: the IB test after the VF FLR fails with
> -ETIMEDOUT, accel_working stays false and the reset only succeeds on the
> retry.
> 
> [how]
> Move the force completion into amdgpu_device_force_complete_fences() and
> call it only once the engines are stopped and before anything is
> reinitialized:
> 
> - bare metal, reset handler: in amdgpu_reset_perform_reset() between
>    perform_reset and restore_hwcontext, since prepare_hwcontext doesn't
>    stop all engines.
> - bare metal, default method: in amdgpu_do_asic_reset() after the ASIC
>    reset and before amdgpu_device_reinit_after_reset().
> - SR-IOV: in amdgpu_device_reset_sriov(), right after the FLR.
> 
> Stopping the engines clears sched.ready of some rings (KIQ, MES, VPE), so
> the rings are selected by fence_drv.initialized like
> amdgpu_fence_driver_hw_fini() does. That single loop over adev->rings also
> covers the MES and KIQ rings, so their separate loops are dropped.
> 
> The UVD fence is in VRAM, which can't be accessed after a full ASIC reset
> until the ASIC is posted again. Skip it after a full reset in
> amdgpu_do_asic_reset(), amdgpu_uvd_resume() force completes it during the
> resume.
> 
> amdgpu_dpm_compute_clocks() waits for the fences of all rings. It's called
> from the display and SI UVD/VCE suspend, which now runs before the fences
> are force completed, so skip that wait during a reset. It never waited for
> anything during a reset before, since all fences were already signaled.
> 
> If the reset gives up (SR-IOV RMA, no FLR after the retries, or a failed
> bare metal reset) the fences are still force completed so that the
> waiters are released.
> 
> v2: on bare metal force complete after the actual ASIC reset instead of
>      at the end of amdgpu_device_pre_asic_reset(). The mode2
>      prepare_hwcontext handlers don't stop all engines and a failed
>      amdgpu_device_ip_suspend() leaves them running.
> v3: don't touch the UVD fence in VRAM before the ASIC is posted again,
>      don't wait for the fences in amdgpu_dpm_compute_clocks() during a
>      reset.
> 
> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
> ---
> Testing:
> - SR-IOV VF: compute queue hang while gfx workload is running. Without the
>    patch the IB test after the VF FLR fails with -ETIMEDOUT and the reset
>    only succeeds on the retry. With the patch the first reset succeeds
>    and FurMark can be started again.
> - Bare metal: mode2 reset (amdgpu.reset_method=3) triggered through
>    amdgpu_gpu_recover in debugfs while FurMark is running. Without the
>    patch the IB test after the reset fails, with the patch the reset
>    succeeds.
> - The v3 changes only affect ASICs with UVD or with legacy DPM/powerplay,
>    they are not tested.
> 
> XGMI (Sashiko): when a hive node fails the ASIC reset, the flush loop in
> amdgpu_do_asic_reset() stops at that node and the fences of the other
> nodes are force completed while their reset work may still run. That's
> the "reset gave up" case, before this patch the fences were signaled even
> earlier, before anything was stopped. Flushing all reset works there
> isn't safe either: with BACO a node failing amdgpu_device_baco_enter()
> never reaches task_barrier_exit(), so the other workers never finish.
> 
> UVD on SR-IOV (Sashiko): the UVD fence is still force completed right
> after the FLR in amdgpu_device_reset_sriov(). The VF reinit calls hw_init
> and not resume for UVD, so amdgpu_uvd_resume() doesn't run and skipping
> it there would leave the UVD fences unsignaled. The memory controller of
> a VF is owned by the host, which has already reinitialized it when the
> FLR completes, so VRAM should be accessible at that point. I haven't
> verified that, UVD with SR-IOV only exists on Vega10 VFs.
> 

Given that processes are not expected to continue or use stale buffers 
after the device reset, why not just resync the seq value (ex: with 
amdgpu_fence_write) after a reset?

Thanks,
Lijo


>   drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 118 ++++++++++++---------
>   drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
>   drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |  15 ++-
>   4 files changed, 93 insertions(+), 54 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> index 455505cf7762..3bc5df440b64 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> @@ -1044,6 +1044,10 @@ void amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
>   int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>   				 struct amdgpu_reset_context *reset_context);
>   
> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
> +					 struct amdgpu_reset_context *reset_context,
> +					 bool skip_vram_fences);
> +
>   int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>   			 struct amdgpu_reset_context *reset_context);
>   
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> index 20245502ccfa..413f00add950 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -4971,6 +4971,53 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
>   	return 0;
>   }
>   
> +/**
> + * amdgpu_device_force_complete_fences - force complete all HW fences for a reset
> + *
> + * @adev: amdgpu_device pointer
> + * @reset_context: amdgpu reset context pointer
> + * @skip_vram_fences: skip the rings with the fence in VRAM (UVD)
> + *
> + * Must only be called once the engines are stopped. Signaling a fence while
> + * the engine is still executing lets the memory it uses be freed or reused,
> + * and the engine can still write an older seq over the force completed one.
> + *
> + * Stopping the engines clears sched.ready of some rings (KIQ, MES, VPE...), so
> + * select them by fence driver like amdgpu_fence_driver_hw_fini() does. This
> + * also covers the MES and KIQ rings, which have no drm scheduler but use the
> + * fence for polling.
> + *
> + * After a full ASIC reset VRAM can't be accessed before the ASIC is posted
> + * again, so @skip_vram_fences must be set there. amdgpu_uvd_resume() then
> + * force completes the UVD fence once VRAM is accessible.
> + */
> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
> +					 struct amdgpu_reset_context *reset_context,
> +					 bool skip_vram_fences)
> +{
> +	struct dma_fence *fence = NULL;
> +	int i;
> +
> +	if (reset_context->reset_req_dev == adev && reset_context->job)
> +		fence = &reset_context->job->hw_fence->base;
> +
> +	amdgpu_fence_driver_isr_toggle(adev, true);
> +
> +	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
> +		struct amdgpu_ring *ring = adev->rings[i];
> +
> +		if (!ring || !ring->fence_drv.initialized)
> +			continue;
> +
> +		if (skip_vram_fences && ring->funcs->type == AMDGPU_RING_TYPE_UVD)
> +			continue;
> +
> +		amdgpu_fence_driver_force_completion(ring, fence);
> +	}
> +
> +	amdgpu_fence_driver_isr_toggle(adev, false);
> +}
> +
>   /**
>    * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
>    *
> @@ -4998,6 +5045,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_device *adev,
>   	if (r)
>   		return r;
>   
> +	/* the VF engines only stop with the FLR done by the host */
> +	amdgpu_device_force_complete_fences(adev, reset_context, false);
> +
>   	amdgpu_ras_clear_err_state(adev);
>   	amdgpu_irq_gpu_reset_resume_helper(adev);
>   
> @@ -5254,62 +5304,14 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
>   int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>   				 struct amdgpu_reset_context *reset_context)
>   {
> -	struct amdgpu_job *job = NULL;
> -	struct dma_fence *fence = NULL;
>   	struct amdgpu_device *tmp_adev = reset_context->reset_req_dev;
>   	bool need_full_reset =
>   		test_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
>   	int i, r;
>   
> -	if (reset_context->reset_req_dev == adev)
> -		job = reset_context->job;
> -
>   	if (amdgpu_sriov_vf(adev))
>   		amdgpu_virt_pre_reset(adev);
>   
> -	amdgpu_fence_driver_isr_toggle(adev, true);
> -
> -	if (job)
> -		fence = &job->hw_fence->base;
> -
> -	/* block all schedulers and reset given job's ring */
> -	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
> -		struct amdgpu_ring *ring = adev->rings[i];
> -
> -		if (!amdgpu_ring_sched_ready(ring))
> -			continue;
> -
> -		/* after all hw jobs are reset, hw fence is meaningless, so force_completion */
> -		amdgpu_fence_driver_force_completion(ring, fence);
> -	}
> -
> -	/*
> -	 * MES scheduler rings have no drm scheduler, so they are missed by the
> -	 * loop above. Realign their polling fence too (one per XCC), otherwise the
> -	 * first post-reset submission polls forever on a stale seq. sched.ready is
> -	 * only set while the driver owns the ring.
> -	 */
> -	for (i = 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
> -		struct amdgpu_ring *mes_ring = &adev->mes.ring[i];
> -
> -		if (mes_ring->fence_drv.initialized && mes_ring->sched.ready)
> -			amdgpu_fence_driver_force_completion(mes_ring, fence);
> -	}
> -
> -	/*
> -	 * KIQ rings are polling-fence/no_scheduler like MES, so realign their
> -	 * fence too (one ring per XCC), otherwise the first post-reset KIQ
> -	 * submission polls forever on a stale seq.
> -	 */
> -	for (i = 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
> -		struct amdgpu_ring *kiq_ring = &adev->gfx.kiq[i].ring;
> -
> -		if (kiq_ring->fence_drv.initialized && kiq_ring->sched.ready)
> -			amdgpu_fence_driver_force_completion(kiq_ring, fence);
> -	}
> -
> -	amdgpu_fence_driver_isr_toggle(adev, false);
> -
>   	r = amdgpu_reset_prepare_hwcontext(adev, reset_context);
>   	/* If reset handler not implemented, continue; otherwise return */
>   	if (r == -EOPNOTSUPP)
> @@ -5547,6 +5549,10 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>   		}
>   	}
>   
> +	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
> +		amdgpu_device_force_complete_fences(tmp_adev, reset_context,
> +						    need_full_reset);
> +
>   	if (!r && amdgpu_ras_intr_triggered()) {
>   		list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
>   			amdgpu_ras_reset_error_count(tmp_adev,
> @@ -5820,8 +5826,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
>   	if (amdgpu_sriov_vf(adev)) {
>   
>   		/* Bail out of reset early */
> -		if (amdgpu_ras_is_rma(adev))
> +		if (amdgpu_ras_is_rma(adev)) {
> +			amdgpu_device_force_complete_fences(adev, reset_context, false);
>   			return -ENODEV;
> +		}
>   
>   		if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
>   			dev_dbg(adev->dev, "Detected RAS error, wait for FLR completion\n");
> @@ -5834,12 +5842,22 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
>   			amdgpu_virt_release_full_gpu(adev, true);
>   			goto retry;
>   		}
> -		if (r)
> +		if (r) {
> +			/* the FLR may have never happened, still release the waiters */
> +			amdgpu_device_force_complete_fences(adev, reset_context, false);
>   			adev->asic_reset_res = r;
> +		}
>   	} else {
>   		r = amdgpu_do_asic_reset(device_list, reset_context);
>   		if (r && r == -EAGAIN)
>   			goto retry;
> +		if (r) {
> +			/* the ASIC may have never been reset, still release the waiters */
> +			list_for_each_entry(tmp_adev, device_list, reset_list)
> +				amdgpu_device_force_complete_fences(tmp_adev,
> +								    reset_context,
> +								    false);
> +		}
>   	}
>   
>   	list_for_each_entry(tmp_adev, device_list, reset_list) {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> index 8b8cd8f905e1..85960b49abc1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> @@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
>   {
>   	int ret;
>   	struct amdgpu_reset_handler *reset_handler = NULL;
> +	struct amdgpu_device *tmp_adev;
>   
>   	if (adev->reset_cntl)
>   		reset_handler = adev->reset_cntl->get_reset_handler(
> @@ -270,6 +271,15 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
>   	if (ret)
>   		return ret;
>   
> +	/* prepare_hwcontext doesn't stop all engines, only the reset does */
> +	if (reset_context->method != AMD_RESET_METHOD_ON_INIT &&
> +	    reset_context->reset_device_list) {
> +		list_for_each_entry(tmp_adev, reset_context->reset_device_list,
> +				    reset_list)
> +			amdgpu_device_force_complete_fences(tmp_adev, reset_context,
> +							    false);
> +	}
> +
>   	return reset_handler->restore_hwcontext(adev->reset_cntl,
>   						reset_context);
>   }
> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> index 50ab2b690e7d..a563f88566bf 100644
> --- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> +++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
> @@ -589,10 +589,17 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
>   	if (adev->mode_info.num_crtc)
>   		amdgpu_display_bandwidth_update(adev);
>   
> -	for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
> -		struct amdgpu_ring *ring = adev->rings[i];
> -		if (ring && ring->sched.ready)
> -			amdgpu_fence_wait_empty(ring);
> +	/*
> +	 * During a reset the fences of a hung ring are only force completed
> +	 * after the ASIC reset, waiting for them here would never return.
> +	 */
> +	if (!amdgpu_in_reset(adev)) {
> +		for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
> +			struct amdgpu_ring *ring = adev->rings[i];
> +
> +			if (ring && ring->sched.ready)
> +				amdgpu_fence_wait_empty(ring);
> +		}
>   	}
>   
>   	mutex_lock(&adev->pm.mutex);

