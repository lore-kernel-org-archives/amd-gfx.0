Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF322606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SvY/waSp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66D8110F0F4;
	Thu, 17 Dec 2026 22:35:29 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011039.outbound.protection.outlook.com
 [40.93.194.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E37B110F0F4
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:35:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D6UtxrlfAo/ZXL1Rp+NbLNygrpwEinUUVxgkDVvhoU6SSeLvCfI+AemybHmm1MRFMFNex4FBKYmRp+zULBn8cYX9IrU+jwEFYstdDdkHzsiVX4bOnlgeAB5gGhTIarr0MTFzznEFJ+WRd9Otd22NbjRJEG7COAwyQGKGOFDO9KIR5yTkksMKp1etPqkSYLhd3Nt2vc/CiQAbCGuqTtmzjBQaCtWrdDHbPQbILFU2nmJZEw8BNrrAtiTTcu8aKby3Yh79BgpBt9Kzw2DZX/jU5NyR0EhUBayGfFaTZaGhSXjEZZm5A1YV4tWUEt5mlSdXb+cp8bjusecynuQ5g1YU/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WIYVWzQwWlkHgAF/N2rNcJjdSR9Lnz0VZqIJbdZu0EQ=;
 b=Ybc/Ig9/EjNHAL58tVQPHz4gXh2vyIoTj+IjGRJ0BgE2wjEc8UdxIE7BU1EFHfrwEB+cuQyuthRqBnHarqapNAL4hAszNRs2WyJHI/3R3CdxHFGu7xwp67UtbjXXTAfzPqnaoeeqNC9lO74LrpOZEZEh13+Ufb8qp7KlBTetNfAd5cXV9gbGd25U4dWnDFXQFBaA4nsoBq7HA8Knr74zBgxm39Q/zWRn3W5y7hYCJfaWS3Vk5bGfdOirZeu7MmRqhCK5YAKNLsJEGLlo50XNseyAM5QopuwcskCFnZw9kTxDpth7B1JsUiLModL2/YbbcyR0rGXmrGqE3pytm4nP/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WIYVWzQwWlkHgAF/N2rNcJjdSR9Lnz0VZqIJbdZu0EQ=;
 b=SvY/waSp/DEINK6Ssmimz4zkCplDlZzaNoTUvXvxaAgdfsgFIlZ/qWOj2elKLWX2E9vpG+U/azWhV8pwmBpc5J9DmVG5GpdM3TtVaAJAwdG3ONDuhuIqXOJhGp8aR8OB2lU6NVB/Trmp+IAOk4uLvoeol3/drK7WsoVe5tX6ck4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB8558.namprd12.prod.outlook.com (2603:10b6:8:187::22)
 by DM6PR12MB4235.namprd12.prod.outlook.com (2603:10b6:5:220::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 22:35:21 +0000
Received: from DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422]) by DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:35:21 +0000
Message-ID: <b9164f10-64aa-494e-8bb8-0aa50012d693@amd.com>
Date: Thu, 17 Dec 2026 17:35:19 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/3] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after
 resume
To: Philip Yang <yangp@amd.com>, sashiko-reviews@lists.linux.dev,
 James Zhu <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261216152906.417388-1-James.Zhu@amd.com>
 <20261216152906.417388-2-James.Zhu@amd.com>
 <sashiko-outbox-273369@kernel.org>
 <ea6f6186-5b7b-4c5f-92bb-fd826278b130@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <ea6f6186-5b7b-4c5f-92bb-fd826278b130@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0243.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10f::28) To DM4PR12MB8558.namprd12.prod.outlook.com
 (2603:10b6:8:187::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB8558:EE_|DM6PR12MB4235:EE_
X-MS-Office365-Filtering-Correlation-Id: 59fdbaa6-76f0-48b1-7e09-08df5c8e0882
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|56012099006|4143699003|11063799006|5023799004|6133799003|18002099003|22082099003|261026130827099003|261028144727099003|261009223027099003|261021135927099003|261022115727099003|261026121527099003|261022075727099003|261021123027099003|261022113327099003|261026140227099003|261022105027099003|261021121427099003|261021133027099003|261021130227099003|261102123227099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7CAW/hS4oLp5QJiazJZ6/abaPbw4+qRNfMa3PzvbnGLZOE+nOAd4qHf7D+BuLeccpK2nuYyRShQjGIZCCfoBILxAfvK+gh38nP1/q2LYrmdwQ5XJvBFQXC+3URMNCsUkJSoZz0zvmhIyYXd4HzAWLTQgKWMgUlL/2ivrj6Qld0/fJ63r7HeBx9UlurVxmveH3vGIx6oE5/x64PNnZFZuzEPd646kvMJAvenbkcIU2p8ahwCrzN8+fmVpMVk8IX8mpmO1WtumXfuz4VBGaEpZvwckqHljJg/DuG/oq6cPzhSBHQhTA41BRj/75/1rzZHXLFkezSc5gu6uIb3Qt5nWW3fc7TGKlnRjcROW5/YER5Z84me86Grj8LVgOhcQKc/hYPfBmvJkQlAtRP5fGlhhSkzVPsjskneAXcK8GF2QQovrNBoAt/vqySCQIc6lo/JcI/m1U+zTo8E2O8ucoCOHy9JhIhdMrM7eL79ylLgTLYOhKhmX3w9DUyTebJ3fY+HAZ+X6hCpKucqvapi7+xBqGa5tXX67CcUS8+J+Mgu6vrm5j4pOLiQcuV1nih5s9aHcsnM+7IOperTvmj5Mrjfw4lqCDo3ain1qnNRIm69+/SN1yYGU5SCjaYEkFCudDUENIEFCh1MPZKPOFNC3DiR+E/ZD4hBn3onPpdk30lkGYh0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB8558.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261026130827099003)(261028144727099003)(261009223027099003)(261021135927099003)(261022115727099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022113327099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021133027099003)(261021130227099003)(261102123227099003)(261026135527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SXg4SDhLb3E4bkJiMXE0ckN4OU1BMEdDWGhsSXhuMUNZZ1crTFA3bTUzL1pL?=
 =?utf-8?B?VHNKa2lXbmhPYStOUnYvRUZscXFkdXNmK2d6a2dCK3JCWS80Unc0L294QUhn?=
 =?utf-8?B?a0ZjaFhPRHEvaGIrYWltckFVa3p4YWRXSWg3blY1VlIwWHFVMmhOUXpVNzRK?=
 =?utf-8?B?MlB6NkVDNzB6RE1sTW1yK2x4c3NPa2dCQmZaSDk2U3pRQnc3blAwUnZKWTlG?=
 =?utf-8?B?NHZUMU5tRTJKczc0cjJ6dDhDbS8zS3kvTXQrL29wN0swYUs2WlpVSHM4OWQ5?=
 =?utf-8?B?bk01RFZlWWhBUXZ3Nm9TNXhFL2dlRmxKK1NNTHROSC9qMnhpWjl5YjI2a0xP?=
 =?utf-8?B?Y1RaeThYYkdBZ3hLSlIybWxzV25aQVh2RVhxS28xclM4R0V5aEZncVpPNlFm?=
 =?utf-8?B?UDNJT2o2bE5sT05pd3NXWUZkNE1TWnNmdW15UzQ4TkN1ZXFzaXFEWVVoc1pO?=
 =?utf-8?B?Tnl3aWdmZ0xweUxkYzlBY2F2cGpPbUozNi9VMXJsR0VDdFVtaDZETlJXWEpN?=
 =?utf-8?B?TEVqQVJRSEJNdmwxK2pqaTdDWXdzV0pKLzFCVlZ5Z0RzM3djMUlRK2ovbDJh?=
 =?utf-8?B?bnJDZFhlNzBMZ0JDZXhOcW9Xc000RG9BaE9zMEJjdUsvV0cvWU9EazZENmsz?=
 =?utf-8?B?MU16RG9xNW5lR1h2d0hzam9LUnUvaWNsV3hleG0wMU9CUmpyMWNyZGQ5YWFL?=
 =?utf-8?B?cVVrNWN5WEpWMWk4bFhsMG1ha3oyeTZBc3VwaXNiVkxMeWhXbWVJZndaWkpM?=
 =?utf-8?B?MWxoU0s4NGp2TGlGaytEVDJFeGgxUjZJa282bDFQNmVxTncwQlZwelN6blhO?=
 =?utf-8?B?N3R6d0NpYmZ6ZTFYR2c0K1RJa0ZXSFl2dm1qMnBMTXVlRXdZaDNOV1FmV1JI?=
 =?utf-8?B?VXJTYzFFbTVHalNMKzJ3UENTYmxEeVhuNWlENVQ1RFUrOXBnUVhCUWtnQ1BD?=
 =?utf-8?B?Mzk0bXl3UUdQYSsvN1Z1Wm5KSWRpWmluaWRSK21hNEJoWm54VGJUM1g3VEJS?=
 =?utf-8?B?N0FaQ05VbjFQZldSWnFUbjNHdFhmbjBpU2NDNWN6azk2V3F5VzBZR25jZ3Ar?=
 =?utf-8?B?T2xPZ0wrTHB4QjFqS0NaSU5IYVlFQXJNalJ4bVdLajdhdUhtdUZPa3ZueXE0?=
 =?utf-8?B?NDVkMUEyREx5M2NaZm9NUnQzcjNrK0dyc0FOekN1WERreGIwRytXelVIbExn?=
 =?utf-8?B?UGNCZEh0K0FqdnovR2FoNFBjTC8zcTZmWk5MbmlHL25aVHdnZjRGczM1YWwr?=
 =?utf-8?B?ZVBRWEc1S1FvZ3lCSjJNWkhSWFZTQXEwY0NML3NBR2ZNeU1YZ3pRMi96UlhP?=
 =?utf-8?B?RjFYOFdXWVdSb3IyY1VuUTZ0L1g4Nml5UllDUmdEYVlYVmNyVktLZFRKSUcr?=
 =?utf-8?B?NHYvb1NRRXltc2xBNENjSXVQZ29CRWN0eWhjSTYvQWVTUXdzWlNaY05HLzVY?=
 =?utf-8?B?VVdqR1VtNnN5c1YvcnZ0OFNvZVRaVEI4UlBuVTBPR0R2SkFwbDhjOC81Mnlu?=
 =?utf-8?B?YkdUL3FRenExWGRNWFFKQ0xLaHMxaFhPV2t0N016UmVWbmJtYlQxbFRPRGtM?=
 =?utf-8?B?ZEhjazNIeEhKb28xNmJRcXAzVXlsd0l1YVlNQU02VXpjNDFhK2wxVkp4ZXhs?=
 =?utf-8?B?OEtieUNXd3Byc3puOEhkZnhOTHBNQ2psbTFQOTcrTzdnSUxIckJTTjN6OGx1?=
 =?utf-8?B?azVSZXpqVDhsZkM4amxkbmNNNi9DaXVMRGFncDVKdEZqVmlJNHJRMVpaR2ts?=
 =?utf-8?B?a3F5K1doaDVUdGdVYTM3YTNWT0dVNnVmeGRIZXlkbm5lbUZoZkdnMEJsNWwx?=
 =?utf-8?B?N0lWeVIyaHZkTjIxWHBiaHNSZnRBTUJTeVBQRTE4OVMzQmFuclZxcExZM0NF?=
 =?utf-8?B?VDBycWFuLzhtcElDRGQ3M3BqbFlpL3FUcGhpK0tTOENKTXQ5M3BvTEhmYzdl?=
 =?utf-8?B?NmpWMXZRaE5veHNHRnYzZ25MaVdXTTJDTDV3UktSTXhMY3BBYU9GWXp4U3RE?=
 =?utf-8?B?aEVVUS9uS0dhOWxiaHJNUGVNRFRRSEVScm5GRlV6NUhJaUlvbllFQy9VQUVk?=
 =?utf-8?B?YVNZaVNraFpQM3FrZ1VMT1MwVDNiZmFKRnlzRFZiRFJqanZVZ251SkNoQUhL?=
 =?utf-8?B?N1JjSGlTYmtjL3hvZXhldVhBWGtkOVJ5QVM1Uklpbklacnp5NE9mTHgrM09B?=
 =?utf-8?B?NkthVW9CaUJHOUlFMVo5WFQrcXUzWGFsK3lxMmJUaDZrUmlsUnhFdzJTZEc0?=
 =?utf-8?B?TGhScWl4YlFHUWFNNWFrQkJvRmEyTFh0dDBQc1hEY2hkbG93Q01xZHlJUHVV?=
 =?utf-8?Q?DP+yBNeMZqgd0P5a6L?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59fdbaa6-76f0-48b1-7e09-08df5c8e0882
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB8558.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:35:20.9680 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vt5tk87RF6+BIPqvWyFAmHUxQNMBmB2qPYBPBNKrk3uJ7HO2b3Q6gxu2WzGRqWzK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4235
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks!

James

On 2026-12-17 11:43, Philip Yang wrote:
>
>
> On 2026-12-16 10:52, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 5 potential
>> issues to consider:
>> - [High] drm/amdkfd: AB-BA deadlock from kfd_processes_mutex on runtime
>>    resume
>> - [High] drm/amdkfd: use-after-unmap and NULL deref in
>>    kfd_process_restore_cwsr()
>> - [High] drm/amdkfd: VRAM CWSR writes and HDP flush without runtime PM
>>    ref
>> - [Medium] drm/amdkfd: data race in kfd_process_restore_cwsr() clobbers
>>    TMA/CWSR
>> - [Medium] drm/amdkfd: kfd_process_flush_cwsr() skips HDP flush under
>>    reset_domain->sem
>> --
>>
>> commit 8a9f187d2775f05f7f28544d113eacbec9971a11
>> Author: James Zhu<James.Zhu@amd.com>
>>
>> drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after resume
>>
>> This commit saves the first-level TMA fields and rebuilds pinned VRAM CWSR
>> buffers in kgd2kfd_resume() on system and runtime resume, and flushes HDP
>> after CPU writes to VRAM-resident CWSR buffers.
>>
>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
>>> index 2200f5c7c38d6..282b2ae0afb4b 100644
>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
>>> @@ -1134,6 +1134,15 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
>>>   	if (!kfd->init_complete)
>>>   		return 0;
>>>   
>>> +	/*
>>> +	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
>>> +	 * it before any queue can be mapped. This runs on system and runtime
>>> +	 * resume, and in the unwind of a failed suspend, where it is merely
>>> +	 * redundant.
>>> +	 */if
>>> +	 (kfd->adev->in_suspend)
>>> +		kfd_process_restore_cwsr(kfd);
>>> +
> We could limit CWSR restoration to system resume and avoid rebuilding 
> it during runtime resume, assuming VRAM contents are preserved across 
> runtime suspend.
>
> This would avoid acquiring kfd_processes_mutex during runtime resume 
> and address several of the locking and concurrency concerns raised by 
> Sashiko.
>
> if (kfd->adev->in_suspend && !kfd->adev->in_runpm)
>     kfd_process_restore_cwsr(kfd);
>
> With this change, this patch is
>
> Reviewed-by: Philip Yang <philip.yang@amd.com>
>
>> [Severity: High]
>> Can calling kfd_process_restore_cwsr() on runtime resume cause an ABBA
>> deadlock on kfd_processes_mutex?
>>
>> Before this patch, amdgpu_device_resume() passed resume_proc = false on
>> runtime resume (adev->in_runpm), so kgd2kfd_resume() never acquired
>> kfd_processes_mutex.  Because adev->in_suspend is still true during
>> runtime resume, pm_runtime_get_sync() now takes kfd_processes_mutex while
>> callers such as svm_range_set_attr() hold process_info->lock and VM/BO
>> dma_resv locks:
>>
>> CPU0                              CPU1
>> ----                              ----
>> lock(&process_info->lock)
>>                                    lock(&kfd_processes_mutex)
>> lock(&kfd_processes_mutex)
>>                                    lock(&process_info->lock)
>>
>>   *** DEADLOCK ***
>>
>> CPU0: svm_range_set_attr() -> svm_range_map_to_gpus() ->
>>        kfd_bind_process_to_device() -> pm_runtime_get_sync() ->
>>        kgd2kfd_resume() -> kfd_process_restore_cwsr()
>> CPU1: kgd2kfd_resume_process() -> kfd_resume_all_processes() ->
>>        amdgpu_amdkfd_gpuvm_restore_process_bos()
>>
>> This also inverts kfd_processes_mutex against mm->mmap_lock, because
>> kfd_create_process() holds kfd_processes_mutex across mmu_notifier_get()
>> (mmap_write_lock), whereas svm_range_set_attr() and
>> svm_range_restore_pages() hold mm->mmap_lock across pm_runtime_get_sync().
>>
>> [ ... ]
>>
>>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>>> index a5ec822077b61..485b24b30526f 100644
>>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>>> @@ -1582,6 +1582,74 @@ void kfd_cleanup_processes(void)
>>>   	mmu_notifier_synchronize();
>>>   }
>>>   
>>> +/*
>>> + * Make the GPU see CPU writes to a CWSR buffer in VRAM. A GPU reset flushes
>>> + * HDP anyway, so skip the flush while one is running.
>>> + */
>>> +static void kfd_process_flush_cwsr(struct amdgpu_device *adev)
>>> +{
>>> +	if (!down_read_trylock(&adev->reset_domain->sem))
>>> +		return;
>>> +
>>> +	amdgpu_device_flush_hdp(adev, NULL);
>>> +	up_read(&adev->reset_domain->sem);
>>> +}
>> [Severity: Medium]
>> Can kfd_process_flush_cwsr() silently drop the HDP flush when no later GPU
>> reset or HDP flush will run?
>>
>> amdgpu_device_gpu_recover() keeps reset_domain->sem write-locked across
>> amdgpu_device_gpu_resume() (and amdgpu_device_reset_sriov() on SR-IOV)
>> after amdgpu_amdkfd_post_reset() restarts KFD, and also skips the hardware
>> reset when the guilty job has already signaled.  A KFD process writing
>> CWSR/TMA in VRAM during that window skips the HDP flush, leaving writes
>> unseen by the GPU and risking a hang or missed trap on context switch.
>>
>> amdgpu_debugfs_test_ib_show() also write-locks reset_domain->sem while KFD
>> queues remain active and unlocks without resetting the GPU or flushing HDP.
>>
>>> +
>>> +/*
>>> + * Write the CWSR trap handler and the TMA fields. Only the kernel writes this
>>> + * buffer, so this also rebuilds it after VRAM lost its contents. For a buffer
>>> + * in VRAM the caller flushes HDP.
>>> + */
>>> +static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
>>> +{
>>> +	struct qcm_process_device *qpd = &pdd->qpd;
>>> +	struct kfd_dev *kfd = pdd->dev->kfd;
>>> +
>>> +	iosys_map_memset(&qpd->cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
>>> +	iosys_map_memcpy_to(&qpd->cwsr_map, 0, kfd->cwsr_isa,
>>> +			    kfd->cwsr_isa_size);
>>> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
>>> +		     uint64_t, qpd->user_tba_addr);
>>> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
>>> +		     uint64_t, qpd->user_tma_addr);
>>> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
>>> +		     uint64_t, qpd->trap_debug_flag);
>>> +}
>> [Severity: Medium]
>> Can kfd_process_device_fill_cwsr() race with
>> kfd_process_set_trap_debug_flag() and clobber the TMA debug flag in VRAM?
>>
>> kfd_process_restore_cwsr() holds only kfd_processes_mutex, while
>> kfd_dbg_trap_activate() holds only target->mutex and takes no runtime PM
>> reference on unbound pdds.  Because kfd_ioctl_acquire_vm() leaves
>> pdd->runtime_inuse false, runtime resume can overlap the debug trap
>> update (and debugger teardown via mmput_async() ->
>> kfd_process_notifier_release_internal() can even overlap system resume):
>>
>> CPU0                              CPU1
>> kfd_process_restore_cwsr()        kfd_dbg_trap_activate()
>>    lock(&kfd_processes_mutex)        lock(&target->mutex)
>>    kfd_process_device_fill_cwsr()
>>      read trap_debug_flag (false)
>>                                      kfd_process_set_trap_debug_flag()
>>                                        qpd->trap_debug_flag = true
>>                                        iosys_map_wr(..., true)
>>                                        kfd_process_flush_cwsr()
>>      iosys_map_wr(..., false)  <-- clobbers TMA debug flag
>>      kfd_process_flush_cwsr()
>>
>> In addition, kfd_process_device_init_cwsr_dgpu() publishes qpd->cwsr_map
>> before setting qpd->trap_debug_flag and calling
>> kfd_process_device_fill_cwsr(), so a concurrent restore can interleave its
>> iosys_map_memset(0) with the initial ISA copy and leave a partially zeroed
>> trap handler in VRAM.
>>
>>> +
>>> +/*
>>> + * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
>>> + * VRAM. kfd_processes_mutex keeps the processes in the table from being torn
>>> + * down. Nothing serializes this with the ioctls that write the buffers, user
>>> + * space is not frozen on runtime resume.
>>> + */
>>> +void kfd_process_restore_cwsr(struct kfd_dev *kfd)
>>> +{
>>> +	struct kfd_process *p;
>>> +	bool rebuilt = false;
>>> +	unsigned int temp;
>>> +	int i;
>>> +
>>> +	mutex_lock(&kfd_processes_mutex);
>>> +	hash_for_each(kfd_processes_table, temp, p, kfd_processes) {
>>> +		for (i = 0; i < p->n_pdds; i++) {
>>> +			struct kfd_process_device *pdd = p->pdds[i];
>>> +
>>> +			if (pdd->dev->kfd != kfd)
>>> +				continue;
>>> +
>>> +			if (pdd->qpd.cwsr_map.is_iomem) {
>>> +				kfd_process_device_fill_cwsr(pdd);
>>> +				rebuilt = true;
>>> +			}
>>> +		}
>>> +	}
>>> +	mutex_unlock(&kfd_processes_mutex);
>>> +
>>> +	/* The GPU must see the CPU writes to VRAM before queues are mapped */
>>> +	if (rebuilt)
>>> +		kfd_process_flush_cwsr(kfd->adev);
>>> +}
>> [Severity: High]
>> Can kfd_process_restore_cwsr() write through an unmapped or freed
>> qpd->cwsr_map, or dereference a NULL vaddr_iomem?
>>
>> kfd_ioctl_acquire_vm() holds only p->mutex without kfd_processes_mutex or
>> a runtime PM reference.  Because amdgpu_driver_open_kms() leaves
>> vm.pasid = 0 when PASID allocation is exhausted, kfd_process_device_init_vm()
>> can hit err_get_pasid and tear down cwsr_map while p is live in
>> kfd_processes_table.  kfd_process_free_gpuvm_map() unmaps and unpins the
>> BO before clearing cwsr_map:
>>
>> CPU0                              CPU1
>> kfd_ioctl_acquire_vm()            kgd2kfd_resume()
>>    lock(&p->mutex)                   kfd_process_restore_cwsr()
>>    kfd_process_device_init_vm()        lock(&kfd_processes_mutex)
>>      ...init_cwsr_dgpu()
>>        cwsr_map.is_iomem = true
>>      !avm->pasid -> err_get_pasid      if (pdd->qpd.cwsr_map.is_iomem)
>>      kfd_process_free_gpuvm_map()
>>        unmap_bo_from_kernel(mem)
>>        iosys_map_clear(map)
>>        free BO
>>                                          kfd_process_device_fill_cwsr()
>>                                            iosys_map_memset()
>>                                              <-- use-after-free
>>
>> The 8 KiB write either faults on an unmapped ioremap or corrupts
>> reallocated VRAM pages through the persistent adev->mman.aper_base_kaddr
>> mapping.  In addition, iosys_map_set_vaddr_iomem() stores vaddr_iomem and
>> is_iomem without ordering or a shared lock, so kfd_process_restore_cwsr()
>> can observe is_iomem == true with vaddr_iomem == NULL and panic in
>> memset_io().
>>
>> Because ioctls hold p->mutex across pm_runtime_get_sync(),
>> kfd_process_restore_cwsr() cannot take p->mutex; a leaf lock nested below
>> both locks is needed to serialize cwsr_map setup, teardown, and writes.
>>
>> [ ... ]
>>
>>> @@ -1619,14 +1687,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>>>   	else
>>>   		iosys_map_set_vaddr(&qpd->cwsr_map, kaddr);
>>>   
>>> -	qpd->tba_addr = qpd->cwsr_base;
>>> +	qpd->trap_debug_flag = pdd->process->debug_trap_enabled;
>>> +	kfd_process_device_fill_cwsr(pdd);
>>>   
>>> -	/* Copy CWSR ISA to buffer using appropriate accessor */
>>> -	iosys_map_memcpy_to(&qpd->cwsr_map, 0, dev->kfd->cwsr_isa,
>>> -			    dev->kfd->cwsr_isa_size);
>>> +	if (qpd->cwsr_map.is_iomem)
>>> +		kfd_process_flush_cwsr(dev->adev);
>>>   
>>> -	kfd_process_set_trap_debug_flag(&pdd->qpd,
>>> -					pdd->process->debug_trap_enabled);
>>> +	qpd->tba_addr = qpd->cwsr_base;
>> [Severity: High]
>> Can kfd_process_device_init_cwsr_dgpu() and
>> kfd_process_set_trap_debug_flag() write to VRAM and flush HDP while the
>> GPU is runtime-suspended?
>>
>> Neither kfd_ioctl_acquire_vm() nor criu_restore_devices() (which calls
>> kfd_process_device_init_vm() before kfd_bind_process_to_device()) holds a
>> runtime PM reference, and amdgpu_driver_open_kms() drops its reference
>> before returning.  If the GPU has autosuspended,
>> kfd_process_device_fill_cwsr() writes to the VRAM BAR and
>> kfd_process_flush_cwsr() issues an HDP flush against a powered-down
>> device, which can trigger PCIe bus timeouts, AER errors, or dropped writes.
>>
>> Even when the GPU is awake during acquire, pdd->runtime_inuse remains
>> false until bind, so kfd_dbg_trap_activate() and kfd_dbg_trap_deactivate()
>> can later call kfd_process_set_trap_debug_flag() and flush HDP on a
>> runtime-suspended GPU.
>>
>
