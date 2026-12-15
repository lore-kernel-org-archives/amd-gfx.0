Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455F0606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 13:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fgONLN8d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D594D10E4D4;
	Tue, 15 Dec 2026 13:53:03 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013026.outbound.protection.outlook.com
 [40.93.196.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B36F10E4D4
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 13:52:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M30nqZYKUdt+Fvx+UNC9TB5QJgCtI7eDuzGBWbw0+ocC9kIICJKXqSRRBpzDhHqt6+Kl44kgA4TxOT3Z5p67n5pJxOukd6Kg9v04am8CuLMNFJ/J/MV5oOV2sfJ4cUYZdNY0OJuQjsvwlxCvqse0qSSuUFB4bbq6K6V3D3ObwrIDiGOkO0e5JMCpONmY80e7BJYfw1bgAVFkbZw26zca1DkokAgGIXG5QAbTn4ApsviePbx+qew6nDyg054yf+15mwhlvfljhsoOVklGX26f4R9/3+NjB7CBtZLHxZzmszBJFvY5G1w3UHMmr5LI+7CT31UHBsYvdlqeqy3F9WZiAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FIcsCNAXCY0Usiw8OQ6bF79vkNznel/+0LOyDYiE06k=;
 b=B2lGkCkH9xAZ+r8VJrm47wV3roe4iHBnbr8jgCJ5yYECSw9gnXUUvAuUyqRJXbL/UObwXNbYqCO5zfIgnkfGGdISp14I3fIG5sWubS5JxCQ5gfioatOEyY8cBOpU0J+LFwzhqZN71uINuw0IyZSivgMDpoWtwEeakUdNkSYjYYIpuTThSoYQhKF9OnQELs40OoHQGfOzHh7p1TBY0iJhY85WCijNUgUyuD4y4LWWgB97ovzmF9OueOzF2YoIwfrj27bdJVv4l+3q4qVHRdU9GTg/vy4rJub/3mB84wJ59ijdEzo0witIN+o9NZhrM4CzBRygl3qjrKcC+pAwT356nA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FIcsCNAXCY0Usiw8OQ6bF79vkNznel/+0LOyDYiE06k=;
 b=fgONLN8dpfR8nKr7ToMMV1AqXVBZdM8V8pE9xNuOB6Bic+FenuJbMBhhXbn+GXvPCPa+QAu5Ps62RjXzDYTqW0zZcRGfFqJP/ifRzs7SHgfZrStsyePMM1fd1peWkSXhEHV4RpNvGDC3WKTNNtmLC8Al6xJ7/LpzSg1JZDvQjgk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DM6PR12MB4282.namprd12.prod.outlook.com (2603:10b6:5:223::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 13:52:53 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 13:52:53 +0000
Message-ID: <80282e11-8695-4860-9d75-ff8b29b455f4@amd.com>
Date: Tue, 15 Dec 2026 14:52:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
To: "Lazar, Lijo" <lijo.lazar@amd.com>,
 Dusica Milinkovic <Dusica.Milinkovic@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Jesse Zhang <jesse.zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
 <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
 <b371ad4a-6a15-4390-b016-3fb7bed3f799@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <b371ad4a-6a15-4390-b016-3fb7bed3f799@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL1PR13CA0007.namprd13.prod.outlook.com
 (2603:10b6:208:256::12) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DM6PR12MB4282:EE_
X-MS-Office365-Filtering-Correlation-Id: 78342d7d-9b35-45bd-5159-08df5ab2b70e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|261022105027099003|261009221227099003|261009223027099003|261026121527099003|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: gTS/D+FMTViFLVLywEttgL9HzMGtpPQi6po2OtDF9vAhYrdS9J4nvYHlDbzpgOzSk3LPrriC7N8/9Cy5Bos9aXtNhY/kww1GNktJRmuuxaOL45kLGnYGdl7hGTUb4flUX3QMj94Wopgr8T9++Ugw+CrF1tUuOVWgw2Yg0+L6ZXSJBavAQGyhjBoyswKqKjPaE+g0iMtQHpjQGsDTLbEPCOu3wVrNtEa3Np4mPe2J5/uMwOZdHgx9cURsfv78pxoc6sO7GukNKUK9vlyHIDDC6/T3cVqaA+XgAE6aNDxNftPY57MCtxAev9RtbNFcMQbewaQJ9Spi/1q+7sNun4IushT+HCH1l80ePTH76ZpqJOngsu+Sk0PTN5pL4Ij3YQIUyONPAf7T/tQFWTuIOqtib/2UPimNIN4L+bi4Z87kkQ6eehBebG9Ck8q3aah58OxG/tyoApbsJXF3tI0dc5YPArvO94ubLdUE3FG1hzrZfMFeCl/NjNcur2tCaVB/6coZx1QVFG8qZsrcTaZ6x5A1SVh7VBE9LOBwLznnaal5uJ1lpSpRpgBQb3EzJpZNoPFZn33JPIWPfQNGPJ3KAxw3hWzWkpkPRyEyd5LAgI0u3fpeh0+mabevgPZJNbRDFx1nTVdyZJh1+BAMnxKFAq/KEYBI+vmhmPLCiOs2NQv7XFg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(261022105027099003)(261009221227099003)(261009223027099003)(261026121527099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y3ZFenNheGk2QWxsMy90RER4Ry9tcUdXVTg2SnhCMndnRTVyL2E5MitsemRn?=
 =?utf-8?B?Q09ZYWdBQUhzV0I5VDFTM0s3NDZkaGZBbzEyZ1lpVG1MdFlOZ0hHTXRBU0pP?=
 =?utf-8?B?bnBrMUxLOENoVlRpTlZpY3M0dGUzRTlKL1BzdjdFaU9ZSyt1aVRicmIza0Z0?=
 =?utf-8?B?WndDRGtKdDhrMnZRSkoyU1d1Z2NzNGRtQWhXL2hxWFdHQTZhbVdoTFhicy95?=
 =?utf-8?B?VDBJUEt6K3pHcVFxcEx4KyttT3NyZUo4NHFDckRTZUJrRGhyYW9oaDczVnBu?=
 =?utf-8?B?UFhiWjdnNnFhOElZUTkzNzNmS00wbTM2RXVXdHMwTkpXOERZV1B4bkJYU3Ir?=
 =?utf-8?B?TEtEWHNOcUZsTHFtZ3pjdkpoSzlxWEFBekRtVmoralRVYUVLdjdTVkIrVmUx?=
 =?utf-8?B?ZnJhMU03WGRKaEtzVGpROVJRN2pWc0VEMWNvWWQyNU5SK05JbW1vKzZFSHow?=
 =?utf-8?B?cnVMUnZKSDJRZ0NrSS95MEhkUzNGOWk1UVByaDZVOVV5UU1wVjh1a0ZtS2RW?=
 =?utf-8?B?dUYwVWxJVTgzL1ZMb01xWmZseEN2SGhLeGkvY2NBNFBSZlhvOWN6cjlTYWpT?=
 =?utf-8?B?bm5KU05OVXJKZ3pKaW55L0UvSTk1aWlCbERaSmJvTGlrWndpYzI1NXg0RHBB?=
 =?utf-8?B?dk9hcHVnSElKWFBxR2ovajNWNTdwMWNEVUhvT2xEc1RONWNYZ2J4STlGbUlD?=
 =?utf-8?B?bXJqK3RNdkJUUmpWYlJpckphMndwMTM1U3pVbnZnN1ZPUUNOVDhDVUsxL1J1?=
 =?utf-8?B?eDlOUmZ4bXFsTXZpay9qalBCdWVxN0V0YXZUZURjbWgvRlhoZStLakRWTWJG?=
 =?utf-8?B?WUNkUVU5NURzTXp3SDcwdkZpc2I4dEhESFBTSTVjckZjeTJ0SU9EVmRDRFc1?=
 =?utf-8?B?QWlqY3BqY0dPaWoweFkvZDJZQitqalkvQ0dOMTNTOE9MLytKckg3TWhpTEky?=
 =?utf-8?B?c2V4cmtaUzY5Mll3TFNlU1ZEZGNDdHlXWUJDbjhBVXE3d3VqTHVZU21yRWFr?=
 =?utf-8?B?c0wyL2JvTktuSFBQWGZ4V2tpdTVLeldzZDUwV1pPa0pxUHgva21nckNZY014?=
 =?utf-8?B?MFNqRmtZU1BrZVZOUkxVWlc2QmdhSmxSZzZBL2pYNitrd1dUY1lxS210aTFN?=
 =?utf-8?B?MitDQUVDUWZadnM1b1NBT2RLeDVwUUREblgxWTA1ZjZ1d0dHMnBRMWZROHVx?=
 =?utf-8?B?OWFScERhOWNVL2Z4dUR3bmloWXhiZXJjb0NzenN1V0RURTJ6S2Z2TXJwaTEx?=
 =?utf-8?B?UFE2Rno2QWp0Tk1ZQU9CQXVtZUIvNjQ4RTQxRVpHeVVnSVB0N2F1YzZQWU1K?=
 =?utf-8?B?WG1JMGlDZXY1dzZjRFhTcnk2WDl3YnVKYjM1SGo2ZHN0alZ1MWgrYm9TUTU2?=
 =?utf-8?B?N3pVSjdIL0VzNTU4YzBzQk5mRkxjcVRSU2NWSXdnTGY5Y2p6dWFTZHJQdktE?=
 =?utf-8?B?WlRlWTFPaFh1SWdOdFZUcjhGSzJjamUzQkk5RHdzb2dWY1FyVWtSQUY1cHZl?=
 =?utf-8?B?bUs3REZaVVVGd3dSTFI3Yko2Q1lHN0NGejgwbDdkS0pITjRoZXN4S0xhYTAz?=
 =?utf-8?B?Z2FqUzBvbExQTWxQSjJ0VTRQbEx1TUVsUithbTdzV3FLL0RVL1pnUjhXQS9m?=
 =?utf-8?B?VTgrdlh3b2pGcVBob0pQVmJoVjRrTHRuVUpLaWlqNi84VnkxUkptZTBqWjdR?=
 =?utf-8?B?N1BOeGN6K0diSVduODZub1hBN3Rla3lWTzFiSElnYUdpTElYY3JERUpZSE5r?=
 =?utf-8?B?MmtQOTRvVU4wb2RXN1NmUWl1MWVkYmtzZUI5bmtYYk1hRENWUTFCa3o0OW9z?=
 =?utf-8?B?eDJSTjRWQzZGcVFJN24xeE5oWGNIZ0U5eEJEbFVmQ1JKakR0OFN6WmM1TGJC?=
 =?utf-8?B?TjNHSWtyN25aOVdWT0ZzcDZtM0NyNDY1Q0YxS25jRTBDemdOZUszeUpJbVV5?=
 =?utf-8?B?ekdBcjdhQ05NK0JOdDBxM2EraWFIOWtqMjg4NjFXRVdqbzA3VGp4dG9iUVZL?=
 =?utf-8?B?NVg2L0xtalRJOVk3WDVqOGd5bmhaVmtYam5ZcGUrY1E5dDIyQ1hQSVBMSWxx?=
 =?utf-8?B?MXRnSDVyZTViWXFzelJCTXlDZjRQUnZ4SVg1MDlxdmJQNFBFSFhnTmV5WURz?=
 =?utf-8?B?WnA4UGNDdFJqZkZLNTZuMDRDT1VXOEtCaU9VM1pwZ3RyOFI5QzIvdFdXWFlF?=
 =?utf-8?B?cm1ZV3lpSXRJQ09GWWV2bzZhclVydWo2L2M1RUFUcmVZcTZDZmhmY3JlbXVM?=
 =?utf-8?B?MnBxcU0xVDdnbTZ1d1UwTW1POTRnN0dGRnJ5bDNXMVBmaG1wK2x3cXJNamI2?=
 =?utf-8?Q?wixvq3jOQ6c/GNesbj?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78342d7d-9b35-45bd-5159-08df5ab2b70e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:52:53.4693 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sp8MR/aekj6BsTwTSA2ggYEbS80gXLd12GgCsWHESR9JLjbFT4TgSS1ZekirYGAQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4282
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

On 12/15/26 12:52, Lazar, Lijo wrote:
> On 14-Dec-26 7:04 PM, Dusica Milinkovic wrote:
>> [why]
>> amdgpu_device_pre_asic_reset() force completes all HW fences before the
>> engines are stopped. Engines which were not hung keep executing until
>> the ASIC reset (bare metal) or until the FLR done by the host (SR-IOV).
>> This has two consequences:
>>
>> - the fences are signaled while the engines can still access the memory of
>>    those jobs, so it can be freed or reused while the GPU still uses it.
>> - the still running engines write an older seq over the force completed
>>    one. After the reset the first submission emits a pipeline sync waiting
>>    for sync_seq, which never arrives, the IB test times out and the reset
>>    fails.
>>
>> The second one is seen on an SR-IOV VF where a compute ring hangs while
>> a gfx workload is running: the IB test after the VF FLR fails with
>> -ETIMEDOUT, accel_working stays false and the reset only succeeds on the
>> retry.
>>
>> [how]
>> Move the force completion into amdgpu_device_force_complete_fences() and
>> call it only once the engines are stopped and before anything is
>> reinitialized:
>>
>> - bare metal, reset handler: in amdgpu_reset_perform_reset() between
>>    perform_reset and restore_hwcontext, since prepare_hwcontext doesn't
>>    stop all engines.
>> - bare metal, default method: in amdgpu_do_asic_reset() after the ASIC
>>    reset and before amdgpu_device_reinit_after_reset().
>> - SR-IOV: in amdgpu_device_reset_sriov(), right after the FLR.
>>
>> Stopping the engines clears sched.ready of some rings (KIQ, MES, VPE), so
>> the rings are selected by fence_drv.initialized like
>> amdgpu_fence_driver_hw_fini() does. That single loop over adev->rings also
>> covers the MES and KIQ rings, so their separate loops are dropped.
>>
>> The UVD fence is in VRAM, which can't be accessed after a full ASIC reset
>> until the ASIC is posted again. Skip it after a full reset in
>> amdgpu_do_asic_reset(), amdgpu_uvd_resume() force completes it during the
>> resume.
>>
>> amdgpu_dpm_compute_clocks() waits for the fences of all rings. It's called
>> from the display and SI UVD/VCE suspend, which now runs before the fences
>> are force completed, so skip that wait during a reset. It never waited for
>> anything during a reset before, since all fences were already signaled.
>>
>> If the reset gives up (SR-IOV RMA, no FLR after the retries, or a failed
>> bare metal reset) the fences are still force completed so that the
>> waiters are released.
>>
>> v2: on bare metal force complete after the actual ASIC reset instead of
>>      at the end of amdgpu_device_pre_asic_reset(). The mode2
>>      prepare_hwcontext handlers don't stop all engines and a failed
>>      amdgpu_device_ip_suspend() leaves them running.
>> v3: don't touch the UVD fence in VRAM before the ASIC is posted again,
>>      don't wait for the fences in amdgpu_dpm_compute_clocks() during a
>>      reset.
>>
>> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
>> ---
>> Testing:
>> - SR-IOV VF: compute queue hang while gfx workload is running. Without the
>>    patch the IB test after the VF FLR fails with -ETIMEDOUT and the reset
>>    only succeeds on the retry. With the patch the first reset succeeds
>>    and FurMark can be started again.
>> - Bare metal: mode2 reset (amdgpu.reset_method=3) triggered through
>>    amdgpu_gpu_recover in debugfs while FurMark is running. Without the
>>    patch the IB test after the reset fails, with the patch the reset
>>    succeeds.
>> - The v3 changes only affect ASICs with UVD or with legacy DPM/powerplay,
>>    they are not tested.
>>
>> XGMI (Sashiko): when a hive node fails the ASIC reset, the flush loop in
>> amdgpu_do_asic_reset() stops at that node and the fences of the other
>> nodes are force completed while their reset work may still run. That's
>> the "reset gave up" case, before this patch the fences were signaled even
>> earlier, before anything was stopped. Flushing all reset works there
>> isn't safe either: with BACO a node failing amdgpu_device_baco_enter()
>> never reaches task_barrier_exit(), so the other workers never finish.
>>
>> UVD on SR-IOV (Sashiko): the UVD fence is still force completed right
>> after the FLR in amdgpu_device_reset_sriov(). The VF reinit calls hw_init
>> and not resume for UVD, so amdgpu_uvd_resume() doesn't run and skipping
>> it there would leave the UVD fences unsignaled. The memory controller of
>> a VF is owned by the host, which has already reinitialized it when the
>> FLR completes, so VRAM should be accessible at that point. I haven't
>> verified that, UVD with SR-IOV only exists on Vega10 VFs.
>>
> 
> Given that processes are not expected to continue or use stale buffers after the device reset, why not just resync the seq value (ex: with amdgpu_fence_write) after a reset?

That's exactly what I suggested years ago but didn't worked for some reason.

As far as I know nobody ever had time to look into why exactly that didn't worked but I still think that this would be the cleaner approach.

Regards,
Christian.

> 
> Thanks,
> Lijo
> 
> 
>>   drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 118 ++++++++++++---------
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
>>   drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |  15 ++-
>>   4 files changed, 93 insertions(+), 54 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>> index 455505cf7762..3bc5df440b64 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>> @@ -1044,6 +1044,10 @@ void amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
>>   int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>>                    struct amdgpu_reset_context *reset_context);
>>   +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
>> +                     struct amdgpu_reset_context *reset_context,
>> +                     bool skip_vram_fences);
>> +
>>   int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>>                struct amdgpu_reset_context *reset_context);
>>   diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> index 20245502ccfa..413f00add950 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> @@ -4971,6 +4971,53 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
>>       return 0;
>>   }
>>   +/**
>> + * amdgpu_device_force_complete_fences - force complete all HW fences for a reset
>> + *
>> + * @adev: amdgpu_device pointer
>> + * @reset_context: amdgpu reset context pointer
>> + * @skip_vram_fences: skip the rings with the fence in VRAM (UVD)
>> + *
>> + * Must only be called once the engines are stopped. Signaling a fence while
>> + * the engine is still executing lets the memory it uses be freed or reused,
>> + * and the engine can still write an older seq over the force completed one.
>> + *
>> + * Stopping the engines clears sched.ready of some rings (KIQ, MES, VPE...), so
>> + * select them by fence driver like amdgpu_fence_driver_hw_fini() does. This
>> + * also covers the MES and KIQ rings, which have no drm scheduler but use the
>> + * fence for polling.
>> + *
>> + * After a full ASIC reset VRAM can't be accessed before the ASIC is posted
>> + * again, so @skip_vram_fences must be set there. amdgpu_uvd_resume() then
>> + * force completes the UVD fence once VRAM is accessible.
>> + */
>> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
>> +                     struct amdgpu_reset_context *reset_context,
>> +                     bool skip_vram_fences)
>> +{
>> +    struct dma_fence *fence = NULL;
>> +    int i;
>> +
>> +    if (reset_context->reset_req_dev == adev && reset_context->job)
>> +        fence = &reset_context->job->hw_fence->base;
>> +
>> +    amdgpu_fence_driver_isr_toggle(adev, true);
>> +
>> +    for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
>> +        struct amdgpu_ring *ring = adev->rings[i];
>> +
>> +        if (!ring || !ring->fence_drv.initialized)
>> +            continue;
>> +
>> +        if (skip_vram_fences && ring->funcs->type == AMDGPU_RING_TYPE_UVD)
>> +            continue;
>> +
>> +        amdgpu_fence_driver_force_completion(ring, fence);
>> +    }
>> +
>> +    amdgpu_fence_driver_isr_toggle(adev, false);
>> +}
>> +
>>   /**
>>    * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
>>    *
>> @@ -4998,6 +5045,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_device *adev,
>>       if (r)
>>           return r;
>>   +    /* the VF engines only stop with the FLR done by the host */
>> +    amdgpu_device_force_complete_fences(adev, reset_context, false);
>> +
>>       amdgpu_ras_clear_err_state(adev);
>>       amdgpu_irq_gpu_reset_resume_helper(adev);
>>   @@ -5254,62 +5304,14 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
>>   int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>>                    struct amdgpu_reset_context *reset_context)
>>   {
>> -    struct amdgpu_job *job = NULL;
>> -    struct dma_fence *fence = NULL;
>>       struct amdgpu_device *tmp_adev = reset_context->reset_req_dev;
>>       bool need_full_reset =
>>           test_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
>>       int i, r;
>>   -    if (reset_context->reset_req_dev == adev)
>> -        job = reset_context->job;
>> -
>>       if (amdgpu_sriov_vf(adev))
>>           amdgpu_virt_pre_reset(adev);
>>   -    amdgpu_fence_driver_isr_toggle(adev, true);
>> -
>> -    if (job)
>> -        fence = &job->hw_fence->base;
>> -
>> -    /* block all schedulers and reset given job's ring */
>> -    for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
>> -        struct amdgpu_ring *ring = adev->rings[i];
>> -
>> -        if (!amdgpu_ring_sched_ready(ring))
>> -            continue;
>> -
>> -        /* after all hw jobs are reset, hw fence is meaningless, so force_completion */
>> -        amdgpu_fence_driver_force_completion(ring, fence);
>> -    }
>> -
>> -    /*
>> -     * MES scheduler rings have no drm scheduler, so they are missed by the
>> -     * loop above. Realign their polling fence too (one per XCC), otherwise the
>> -     * first post-reset submission polls forever on a stale seq. sched.ready is
>> -     * only set while the driver owns the ring.
>> -     */
>> -    for (i = 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
>> -        struct amdgpu_ring *mes_ring = &adev->mes.ring[i];
>> -
>> -        if (mes_ring->fence_drv.initialized && mes_ring->sched.ready)
>> -            amdgpu_fence_driver_force_completion(mes_ring, fence);
>> -    }
>> -
>> -    /*
>> -     * KIQ rings are polling-fence/no_scheduler like MES, so realign their
>> -     * fence too (one ring per XCC), otherwise the first post-reset KIQ
>> -     * submission polls forever on a stale seq.
>> -     */
>> -    for (i = 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
>> -        struct amdgpu_ring *kiq_ring = &adev->gfx.kiq[i].ring;
>> -
>> -        if (kiq_ring->fence_drv.initialized && kiq_ring->sched.ready)
>> -            amdgpu_fence_driver_force_completion(kiq_ring, fence);
>> -    }
>> -
>> -    amdgpu_fence_driver_isr_toggle(adev, false);
>> -
>>       r = amdgpu_reset_prepare_hwcontext(adev, reset_context);
>>       /* If reset handler not implemented, continue; otherwise return */
>>       if (r == -EOPNOTSUPP)
>> @@ -5547,6 +5549,10 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>>           }
>>       }
>>   +    list_for_each_entry(tmp_adev, device_list_handle, reset_list)
>> +        amdgpu_device_force_complete_fences(tmp_adev, reset_context,
>> +                            need_full_reset);
>> +
>>       if (!r && amdgpu_ras_intr_triggered()) {
>>           list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
>>               amdgpu_ras_reset_error_count(tmp_adev,
>> @@ -5820,8 +5826,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
>>       if (amdgpu_sriov_vf(adev)) {
>>             /* Bail out of reset early */
>> -        if (amdgpu_ras_is_rma(adev))
>> +        if (amdgpu_ras_is_rma(adev)) {
>> +            amdgpu_device_force_complete_fences(adev, reset_context, false);
>>               return -ENODEV;
>> +        }
>>             if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
>>               dev_dbg(adev->dev, "Detected RAS error, wait for FLR completion\n");
>> @@ -5834,12 +5842,22 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
>>               amdgpu_virt_release_full_gpu(adev, true);
>>               goto retry;
>>           }
>> -        if (r)
>> +        if (r) {
>> +            /* the FLR may have never happened, still release the waiters */
>> +            amdgpu_device_force_complete_fences(adev, reset_context, false);
>>               adev->asic_reset_res = r;
>> +        }
>>       } else {
>>           r = amdgpu_do_asic_reset(device_list, reset_context);
>>           if (r && r == -EAGAIN)
>>               goto retry;
>> +        if (r) {
>> +            /* the ASIC may have never been reset, still release the waiters */
>> +            list_for_each_entry(tmp_adev, device_list, reset_list)
>> +                amdgpu_device_force_complete_fences(tmp_adev,
>> +                                    reset_context,
>> +                                    false);
>> +        }
>>       }
>>         list_for_each_entry(tmp_adev, device_list, reset_list) {
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>> index 8b8cd8f905e1..85960b49abc1 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
>> @@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
>>   {
>>       int ret;
>>       struct amdgpu_reset_handler *reset_handler = NULL;
>> +    struct amdgpu_device *tmp_adev;
>>         if (adev->reset_cntl)
>>           reset_handler = adev->reset_cntl->get_reset_handler(
>> @@ -270,6 +271,15 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
>>       if (ret)
>>           return ret;
>>   +    /* prepare_hwcontext doesn't stop all engines, only the reset does */
>> +    if (reset_context->method != AMD_RESET_METHOD_ON_INIT &&
>> +        reset_context->reset_device_list) {
>> +        list_for_each_entry(tmp_adev, reset_context->reset_device_list,
>> +                    reset_list)
>> +            amdgpu_device_force_complete_fences(tmp_adev, reset_context,
>> +                                false);
>> +    }
>> +
>>       return reset_handler->restore_hwcontext(adev->reset_cntl,
>>                           reset_context);
>>   }
>> diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>> index 50ab2b690e7d..a563f88566bf 100644
>> --- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>> +++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
>> @@ -589,10 +589,17 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
>>       if (adev->mode_info.num_crtc)
>>           amdgpu_display_bandwidth_update(adev);
>>   -    for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
>> -        struct amdgpu_ring *ring = adev->rings[i];
>> -        if (ring && ring->sched.ready)
>> -            amdgpu_fence_wait_empty(ring);
>> +    /*
>> +     * During a reset the fences of a hung ring are only force completed
>> +     * after the ASIC reset, waiting for them here would never return.
>> +     */
>> +    if (!amdgpu_in_reset(adev)) {
>> +        for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
>> +            struct amdgpu_ring *ring = adev->rings[i];
>> +
>> +            if (ring && ring->sched.ready)
>> +                amdgpu_fence_wait_empty(ring);
>> +        }
>>       }
>>         mutex_lock(&adev->pm.mutex);
> 

