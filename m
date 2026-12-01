Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D65606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ECKTK6T7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A6AB10E089;
	Tue,  1 Dec 2026 06:17:07 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010033.outbound.protection.outlook.com [52.101.85.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A7A610E3D1
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 06:17:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZJGbDuGD1LHLbLR09Gv8zVruDg4Ucwie2IrIzyKm5T2+z2SCXCtMNUaoxPTGC/1vELdfsDGFUjWVe0kVRW9dZPktujP3WwLzoNwGgH8VgqvuU47Zgd+TZbhgFpj7SzSlcwHgWtFyHxKdfcSoZ3w2RJchzFUynl2Io0QEdb6WrDUWr4nOgIwEpgglsuxBS2wHJRVYpVLq2nJRi34YNRXATJFbaUoruSrmFfKx3+6Z1KxGe6YCDH9w1CBvxSlJLPr9mye5zBtpN2SzZ/tbKnnhJq1Fr8RzOzHI2D7qMiTjRwa/Rojnccp8/duZ8yJcHCIAld68JDrCJXX2MH/jUkENig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uY6FwSJGJJ4bZUsf/HVBQhP+RAhAtWcE8dWfOKMxEAg=;
 b=gwFKdUgH075HLtX+GPNQTSTByUZ2plG5p1CDLX1JNVDs+MwcIrAsLc6teZgiYmlKvzSUAcQ4n7WJPYQbM+WY0QToWocjsPG2Io0LyA55vviSXQNidF8S5ueUgNQ6jmbJntczXj4cdhupL7zqcSsbRFcM/lCXwjNSSEiAFYxB9IPipv0SwRwIGKhTFo42JFP+Pea5nlhK4u3bI3B5QxTp2ORBM1qhIFXPakl4PCGujnz6pUSJwhJKTlIrMHXHn6DZ/3Mafb4+3NrPSHvPy0jH2ohV36GNlCgGrqxqGc8VYAYjlTi1dEh8AGNenIPPgMaryKtJ1eNoOCylx2TbbxO/NQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uY6FwSJGJJ4bZUsf/HVBQhP+RAhAtWcE8dWfOKMxEAg=;
 b=ECKTK6T7ImcS05kNRrw0eIgEA7O8PLiumfPXw6lN8ZJCs15f31Zjf4ywSzmpx+DbakU3S7a6cCYMHgxzBwtnRw4dH7FKvX3ooAOA1Gyer7eVvaX0xtymoIAR3fSoDM8ix/qroL4NSd6OoV2Z5wgonCE9HYvbT14q9bYMeilGtHo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN6PR12MB8471.namprd12.prod.outlook.com (2603:10b6:208:473::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 06:16:58 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:16:58 +0000
Message-ID: <28cfc0bd-3a5c-47bf-b183-6ccd175ce68d@amd.com>
Date: Tue, 1 Dec 2026 14:16:51 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/9] drm/amdgpu: split amdgpu_vm_update_range v3
To: christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org, natalie.vock@gmx.de,
 Alexander.Deucher@amd.com, Felix.Kuehling@amd.com, Philip.Yang@amd.com,
 timur.kristof@gmail.com, cascardo@igalia.com, tvrtko.ursulin@igalia.com
References: <20260928151041.1857-1-christian.koenig@amd.com>
 <20260928151041.1857-7-christian.koenig@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20260928151041.1857-7-christian.koenig@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0021.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::11) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN6PR12MB8471:EE_
X-MS-Office365-Filtering-Correlation-Id: d2dcc600-5e44-4361-8217-08df4f72b495
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|261022105027099003|261022075727099003|261102123227099003|56012099006|11063799006|10067099003|261026140227099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261021123027099003|261028144727099003|261021121427099003|18002099003|261009223027099003|22082099003|6133799003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: Ra9Zr7gPBwCsvj/omfLOgsVSzXK71FroZg1kgmxPzUBYZ1MZWxEBkHPsFgjti7OuLD1Zqf9NfI4uajU0f4acpJSiI4FXceR4w6JrLiBk2wX39mDpXD7Hi4h2B3K5G/lzaEIKoqAzgNW2EzVzrieIEmf/2xguuJ2B8xsyHsUfYRIotSpAE3FZjEDXZ0Ygu95oOMyMexbTchaRHCRAxNYvbC2sPdCRJT1rt9mt0lHtvHhVEqvQ4TDs4y4D9Ij8ML56XbHtjEOsRNEmM8hYP354G+HEnnzB3V/AJkAKByoz92zRkNef8j/oRm+pbYuhp3kxscyH0b+qQr6kUR9lY/caM+D6I7nMU87T12lyz0JMJlEl49Tusu5MSWBCVPZqIS+euiBpm5MCcin3zMM9kfdWtHaABXj7y3PNa7tnj9VUiFEtv1+/HJhsabzDaQh2i+KuA4FuzAmyLED9geb5NyrFYGdZHyse61Db1CugHobgeKX39DpwX9e3yv1FG0ZNDTXnoHg0wKu/YMHXpBrl67MVnxNLsBJ84sQ6yXTTU0oo0I+N9vFhX3/shq7URqw5j0cuEH6deOdGWIM783KdK4AatyZPO3Mli9hEb9kpQwGsdLj85N2KJGUWNrZjqwdJZnluW4DmPRVV/g5oQcE+HkGcFq99d3H/Y8jCCpXzOkBVPv8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261022105027099003)(261022075727099003)(261102123227099003)(56012099006)(11063799006)(10067099003)(261026140227099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261021123027099003)(261028144727099003)(261021121427099003)(18002099003)(261009223027099003)(22082099003)(6133799003)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VEpzbVZqdzREZUN5V2lvbURRY0VJMFRrK1hQdmVkY1RhNjVsTTA1VWdZdzFH?=
 =?utf-8?B?L3JGeTgrOVJlQ2Z1TzZwcHFER0dXYkNVRmIwRlZ0NGVkakRUeC8rem1pNFVW?=
 =?utf-8?B?QzB1aldod3l4QVArdzRkKzFpNEo2UktEZE1vWVRHZWJUSG5LbmFINXI4bVQ3?=
 =?utf-8?B?a0NEbW5wT2pxYUxIYjFJcytMRW9GMlNIQ0tXU1pqNVRVRHlLeDhaZ3A0aDc4?=
 =?utf-8?B?THpVaC8wNjF0VzJxczdyWDE3MFlUSmVLNlZBK2ZDSC9IdHA2aGhOQnNhejQv?=
 =?utf-8?B?OUo1L0RyeXJqMXBURW9BOC95eWhZdXcyR3Z1bGJOMUxmNS9obmNpeEc4RlBW?=
 =?utf-8?B?aSt0STRsRDVyc3krd2g0UjdJL1BFK3hGZFltbnREc2Z2N21MakhJbTBHYXJZ?=
 =?utf-8?B?UEFJL3dWenpBa1hnckUrNTBPMWRvdlkrT243TklsMkttbzZ4QUQ5UzJjQ1pn?=
 =?utf-8?B?dFJDeWtRTTRQNkxPZEtGaVVHYUxxTEVpUEdCZTVJV0JGME40STNvOUpXbk1Q?=
 =?utf-8?B?U0lub2lVMTRseFR4dnVUekgyMHVJcDU1UU1zK1J1dnNLU1FhMmFCMkwrZmg0?=
 =?utf-8?B?dkd3OE8yaHhKSmVVU01VMWhuZENiaUl4bWNUYldUWS96QTdUVFVsajFRcFRt?=
 =?utf-8?B?K0MxM2ZzWnBCMExlUXQvZVlYNWdJckFiZVIrb2tJRi9xRkFpR2w4VGlLbVZx?=
 =?utf-8?B?b295b1Q1c1BTZEI0V0xWUmlOald4WEtmNWMrMWd0MmZRZ0lmTmpIemdiVVIz?=
 =?utf-8?B?dHNyRWxoSlJFeFFtYjBLRVZTSC9NSzI3QkpPeU5kYk05QnBNWERJOXM0b3Fp?=
 =?utf-8?B?aStoVkcxTFJOQmNDVjNSb3BWaytZSkduQ3pnbkFxeWJWMzZnYm1JQ1Vlb2Jn?=
 =?utf-8?B?Z0hId0JWd1FkZkxNRHNGUjUwZ0ZjeUQxMTlNTVVaS2lHWEZjQXVnVHozVExE?=
 =?utf-8?B?MjlKbGo5UnQyb3VFem9ZU05ldGxGVkhuYmdlSE9lUFk4YXpMS01YS1JBOHg4?=
 =?utf-8?B?TWZhU0FNZkpEM1NrODFMU2tNcVV6RXZqbDlLcTl1b21VK3hQNDdkMnZwODRj?=
 =?utf-8?B?MDkvY0pqQUIxUGtBTldmQldrM3JXMldQNHlNbERjT2IxYUFrSFBTSFRMbkJY?=
 =?utf-8?B?U2NkcVRaa0U0bnE3UW1HQmZybWpoWDhiSTBNZEE4ZmNTbXNvNktzajZ4WTgy?=
 =?utf-8?B?N3drWTBXS3BsT0NIS01zVGU3WlJGYUNwbDVTY1Qvc1puUjZITnhSZ2RUT2xB?=
 =?utf-8?B?WjR1QTNiSWtqalJxdFlPbVg1d0p4RXJxT3prc1dWbDBSdnd6NFV0Q0hPVGgz?=
 =?utf-8?B?K2l5Y1hJcUJ6K1BoTUxEQ1JRNHVrNG5vejBhdW9yc3I4K3BWQUdmOXAweE9Y?=
 =?utf-8?B?UURlbElJT28rUHJxcFo2clNtMUxpRU1BOEtNUE9jNUpzYzZzR3hhaUl1dU1I?=
 =?utf-8?B?aWlMWnFxempNWGtmMTkwcWs4S3ZlQkRlYkUvR1hpTGJQN3J2RzFsVjEzSjZG?=
 =?utf-8?B?TW1qM0YrRlB4S3ducTJUSU80Q3gxNkdHR2trZ2RkWUt2TWdzSktWSWM1QTJJ?=
 =?utf-8?B?TUhiNERxT2l1S1pqOHc0SHd0WVhrZTVHY2pLSUpydmY1K01aMGJBUGpvY2pu?=
 =?utf-8?B?R21NQkoyQ1V6TFVGcEY3MUl5TTRNa3pSVXJES252UzBoOTNSdEhMYUNPVU9M?=
 =?utf-8?B?YVpJdWpNTHhta1ErUUE2WHpDL2xTenZCVmVHelltVHNpd3h5NnhCTDgxV0dT?=
 =?utf-8?B?bXM3bWZiNFlQMTZPSEYzSjB3MlpCQ2F4ZHFRelNTZm1pSFdld2pjdzUvaTFL?=
 =?utf-8?B?UExhK1lma0tRZjIveFh0d2daUE5lcFhKMWNwT0gvd3Z2V05FTk9LSERXSEc3?=
 =?utf-8?B?Y0tyRkk0cm8wN2QwVGZEdnp5Z3E4T3FCTGpGbk1nOHFRRW5KcUZGdDBDS1Zm?=
 =?utf-8?B?WGIzZFZxb0FIcmgvSUlBTEFVazZUUG1IVDllQlo0OWtabmJ0L2Y4ajlMemt0?=
 =?utf-8?B?UGlwcU9Ja1o2ZGVjUFRsWGhDbkZzVXZvVGFPQjNhdVkrek9iUk5UR3RDVWtY?=
 =?utf-8?B?R1RwajNBazk3aFVNZzdaQVpiZWw3QnluZ01iay81eW1tejdEY2ZjNXBaK3RH?=
 =?utf-8?B?MGxwMnZPWlBiUzVldkdIQUJOaERyL1FFRDJYaVVGMjZPUm5EclFmK3RPSGU2?=
 =?utf-8?B?TFdCTURISG5FSHRTQ2lFWGJZdW1xSXlVUmFrZC96R2I2Mk5MdW5XaHZ0dVJx?=
 =?utf-8?B?cFZpa3MweitlRVpJdVN5bUlDQmgxZEFhMnpOb0NpVkJSNCtvVC9DWk1HZ2Nj?=
 =?utf-8?B?QlZ3eHMxczlTbWFEV2t0TkZ1Z09Lc2Fja2tyWnR2bDhyc2wxNkNOZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2dcc600-5e44-4361-8217-08df4f72b495
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:16:58.6485 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mxzoUNrX9Uq7m1hDfr9nH7PDmXrdlUaDoQS8CeqV1Z2LYg2oGTDhPq6ch3cfverlc0qLXjLHfSkgEF0epCafrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8471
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



On 9/28/2026 11:10 PM, Christian König wrote:
> Split amdgpu_vm_update_range into two functions.
> 
> amdgpu_vm_map_range() is for mapping PTEs into a range and updates
> which can be done while holding the VM lock.
> 
> amdgpu_vm_unmap_range() is for unmapping PTEs without holding the VM
> lock in MMU notifiers.
> 
> v2: add unlocked parameter and drop flags
> v3: use correct clear flags
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_job.h       |   3 +-
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c    |  50 ++++----
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        | 117 +++++++++++++++---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h        |  16 ++-
>   .../gpu/drm/amd/amdgpu/amdgpu_vm_internal.h   |   3 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c     |  40 ++----
>   drivers/gpu/drm/amd/amdkfd/kfd_svm.c          |  17 ++-
>   7 files changed, 157 insertions(+), 89 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
> index ae569b4497f6a..d4a4e51f3b1da 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
> @@ -47,7 +47,7 @@ enum amdgpu_ib_pool_type;
>   /* Internal kernel job ids. (decreasing values, starting from U64_MAX). */
>   #define AMDGPU_KERNEL_JOB_ID_VM_UPDATE              (18446744073709551615ULL)
>   #define AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES         (18446744073709551614ULL)
> -#define AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE        (18446744073709551613ULL)
> +#define AMDGPU_KERNEL_JOB_ID_VM_MAP_RANGE           (18446744073709551613ULL)
>   #define AMDGPU_KERNEL_JOB_ID_VM_PT_CLEAR            (18446744073709551612ULL)
>   #define AMDGPU_KERNEL_JOB_ID_TTM_MAP_BUFFER         (18446744073709551611ULL)
>   #define AMDGPU_KERNEL_JOB_ID_TTM_ACCESS_MEMORY_SDMA (18446744073709551610ULL)
> @@ -63,6 +63,7 @@ enum amdgpu_ib_pool_type;
>   #define AMDGPU_KERNEL_JOB_ID_SDMA_RING_TEST         (18446744073709551600ULL)
>   #define AMDGPU_KERNEL_JOB_ID_VPE_RING_TEST          (18446744073709551599ULL)
>   #define AMDGPU_KERNEL_JOB_ID_RUN_SHADER             (18446744073709551598ULL)
> +#define AMDGPU_KERNEL_JOB_ID_VM_UNMAP_RANGE         (18446744073709551597ULL)
>   
>   struct amdgpu_job {
>   	struct drm_sched_job    base;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index 899153716b7ef..b7975c77b1fe2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -2056,9 +2056,9 @@ static int amdgpu_ualink_unmap_npa_addr(struct amdgpu_device *adev,
>   		return r;
>   	}
>   
> -	r = amdgpu_vm_update_range(adev, vm, false, true, false, NULL, npa_addr,
> -				   npa_addr + size - 1, pte_value, 0, 0, NULL,
> -				   NULL, &vm->last_update);
> +	r = amdgpu_vm_map_range(adev, vm, true, false, NULL, npa_addr,
> +				npa_addr + size - 1, pte_value, 0, 0, NULL,
> +				NULL, &vm->last_update);
>   	if (r) {
>   		dev_err(adev->dev,
>   			"Failed to unmap NPA addr (%llx) from NPA VM\n", npa_addr);
> @@ -2108,10 +2108,10 @@ static int amdgpu_ualink_map_npa_addr(struct amdgpu_device *adev, u64 npa_addr,
>   		return r;
>   	}
>   
> -	r = amdgpu_vm_update_range(adev, vm, false, true, false, NULL, npa_addr,
> -				   npa_addr + size - 1, pte_flags, offset,
> -				   adev->vm_manager.vram_base_offset,
> -				   bo->tbo.resource, NULL, &vm->last_update);
> +	r = amdgpu_vm_map_range(adev, vm, true, false, NULL, npa_addr,
> +				npa_addr + size - 1, pte_flags, offset,
> +				adev->vm_manager.vram_base_offset,
> +				bo->tbo.resource, NULL, &vm->last_update);
>   	if (r) {
>   		dev_warn(adev->dev,
>   			"Failed to map NPA addr (%llx) into NPA VM\n", npa_addr);
> @@ -2645,12 +2645,12 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
>   			"RETRY-RPC: setting PTE.X=1 for NPA:%llx remote:%u pte:0x%llx\n",
>   			npa_addr, remote_acc_id, pte_flags);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false, true, false, NULL,
> -					   npa_addr, npa_addr + size - 1,
> -					   pte_flags, 0,
> -					   adev->vm_manager.vram_base_offset,
> -					   bo->tbo.resource, NULL,
> -					   &vm->last_update);
> +		r = amdgpu_vm_map_range(adev, vm, true, false, NULL,
> +					npa_addr, npa_addr + size - 1,
> +					pte_flags, 0,
> +					adev->vm_manager.vram_base_offset,
> +					bo->tbo.resource, NULL,
> +					&vm->last_update);
>   
>   		if (r)
>   			dev_warn(adev->dev,
> @@ -2783,10 +2783,10 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>   			npa_addr, exp_xa_node->handle.handle_hi, exp_xa_node->handle.handle_lo,
>   			remote_acc_id, pte_value);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false, true, false, NULL,
> -					   npa_addr, npa_addr + size - 1,
> -					   pte_value, 0, 0, NULL, NULL,
> -					   &vm->last_update);
> +		r = amdgpu_vm_map_range(adev, vm, true, false, NULL,
> +					npa_addr, npa_addr + size - 1,
> +					pte_value, 0, 0, NULL, NULL,
> +					&vm->last_update);
>   
>   		if (r)
>   			dev_err(adev->dev,
> @@ -4569,10 +4569,10 @@ static int amdgpu_ualink_npa_vm_map_range(struct amdgpu_device *adev, struct amd
>   		offset, size_in_pages << AMDGPU_GPU_PAGE_SHIFT, pte_flags,
>   		npa_in_pages << AMDGPU_GPU_PAGE_SHIFT);
>   
> -	r = amdgpu_vm_update_range(adev, npa_vm, false, true, false, NULL,
> -				   npa_in_pages, npa_in_pages + size_in_pages - 1,
> -				   pte_flags, offset, adev->vm_manager.vram_base_offset,
> -				   bo->tbo.resource, NULL, &npa_vm->last_update);
> +	r = amdgpu_vm_map_range(adev, npa_vm, true, false, NULL,
> +				npa_in_pages, npa_in_pages + size_in_pages - 1,
> +				pte_flags, offset, adev->vm_manager.vram_base_offset,
> +				bo->tbo.resource, NULL, &npa_vm->last_update);
>   	if (r)
>   		dev_dbg(adev->dev, "failed %d to map npa 0x%llx to NPA VM\n", r,
>   			npa_in_pages << AMDGPU_GPU_PAGE_SHIFT);
> @@ -4603,10 +4603,10 @@ static int amdgpu_ualink_npa_vm_unmap_range(struct amdgpu_device *adev, struct a
>   		offset, size_in_pages << AMDGPU_GPU_PAGE_SHIFT, pte_flags,
>   		npa_in_pages << AMDGPU_GPU_PAGE_SHIFT);
>   
> -	r = amdgpu_vm_update_range(adev, npa_vm, false, true, false, NULL,
> -				   npa_in_pages, npa_in_pages + size_in_pages - 1,
> -				   pte_flags, offset, 0, bo->tbo.resource, NULL,
> -				   &npa_vm->last_update);
> +	r = amdgpu_vm_map_range(adev, npa_vm, true, false, NULL,
> +				npa_in_pages, npa_in_pages + size_in_pages - 1,
> +				pte_flags, offset, 0, bo->tbo.resource, NULL,
> +				&npa_vm->last_update);
>   	if (r)
>   		dev_dbg(adev->dev, "failed %d to unmap npa 0x%llx from NPA VM\n", r,
>   			npa_in_pages << AMDGPU_GPU_PAGE_SHIFT);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index cc6c419ff6fa2..77ddb7fa96fb0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1101,11 +1101,10 @@ amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
>   }
>   
>   /**
> - * amdgpu_vm_update_range - update a range in the vm page table
> + * amdgpu_vm_map_range - map something to a range in the vm page tables
>    *
>    * @adev: amdgpu_device pointer to use for commands
>    * @vm: the VM to update the range
> - * @unlocked: unlocked invalidation during MM callback
>    * @flush_tlb: trigger tlb invalidation after update completed
>    * @allow_override: change MTYPE for local NUMA nodes
>    * @sync: fences we need to sync to
> @@ -1118,23 +1117,26 @@ amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
>    * @pages_addr: DMA addresses to use for mapping
>    * @fence: optional resulting fence
>    *
> - * Fill in the page table entries between @start and @last.
> + * Fill in the page table entries between @start and @last. Allocate and free
> + * new page tables as needed. Can only be called while holding the VM lock.
>    *
>    * Returns:
>    * 0 for success, negative erro code for failure.
>    */
> -int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> -			   bool unlocked, bool flush_tlb, bool allow_override,
> -			   struct amdgpu_sync *sync, uint64_t start,
> -			   uint64_t last, uint64_t flags, uint64_t offset,
> -			   uint64_t vram_base, struct ttm_resource *res,
> -			   dma_addr_t *pages_addr, struct dma_fence **fence)
> +int amdgpu_vm_map_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> +			bool flush_tlb, bool allow_override,
> +			struct amdgpu_sync *sync, uint64_t start,
> +			uint64_t last, uint64_t flags, uint64_t offset,
> +			uint64_t vram_base, struct ttm_resource *res,
> +			dma_addr_t *pages_addr, struct dma_fence **fence)
>   {
>   	struct amdgpu_vm_tlb_seq_struct *tlb_cb;
>   	struct amdgpu_vm_update_params params;
>   	struct amdgpu_res_cursor cursor;
>   	int r, idx;
>   
> +	amdgpu_vm_assert_locked(vm);
> +
>   	if (!drm_dev_enter(adev_to_drm(adev), &idx))
>   		return -ENODEV;
>   
> @@ -1159,7 +1161,6 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	params.adev = adev;
>   	params.vm = vm;
>   	params.pages_addr = pages_addr;
> -	params.unlocked = unlocked;
>   	params.needs_flush = flush_tlb;
>   	params.override_pte = allow_override && adev->gmc.override_pte;
>   	INIT_LIST_HEAD(&params.tlb_flush_waitlist);
> @@ -1168,7 +1169,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	if (r)
>   		goto error_free;
>   
> -	if (!unlocked && !dma_fence_is_signaled(vm->last_unlocked)) {
> +	if (!dma_fence_is_signaled(vm->last_unlocked)) {
>   		struct dma_fence *tmp = dma_fence_get_stub();
>   
>   		amdgpu_bo_fence(vm->root.bo, vm->last_unlocked, true);
> @@ -1177,7 +1178,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	}
>   
>   	r = vm->update_funcs->prepare(&params, sync,
> -				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_RANGE);
> +				      AMDGPU_KERNEL_JOB_ID_VM_MAP_RANGE);
>   	if (r)
>   		goto error_free;
>   
> @@ -1255,6 +1256,82 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	return r;
>   }
>   
> +/**
> + * amdgpu_vm_unmap_range - clear leave PTEs to unmap something
> + *
> + * @adev: amdgpu_device pointer to use for commands
> + * @vm: the VM to update the range
> + * @unlocked: unlocked invalidation during MM callback
> + * @sync: fences we need to sync to
> + * @start: start of unmapped range
> + * @last: last unmapped entry
> + * @fence: optional resulting fence
> + *
> + * Fill in the page table entries between @start and @last with a fixed flags
> + * value without allocating or freeing page tables. Can be used without locking
> + * the VM.
> + *
> + * Returns:
> + * 0 for success, negative erro code for failure.
> + */
> +int amdgpu_vm_unmap_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> +			  bool unlocked, struct amdgpu_sync *sync,
> +			  uint64_t start, uint64_t last,
> +			  struct dma_fence **fence)
> +{
> +	struct amdgpu_vm_manager *vm_mgr = &adev->vm_manager;
> +	struct amdgpu_vm_tlb_seq_struct *tlb_cb;
> +	struct amdgpu_vm_update_params params;
> +	uint64_t flags[AMDGPU_VM_MAX_LEVEL];
> +	int r, idx;
> +
> +	if (!drm_dev_enter(adev_to_drm(adev), &idx))
> +		return -ENODEV;
> +
> +	tlb_cb = kmalloc(sizeof(*tlb_cb), GFP_KERNEL);
> +	if (!tlb_cb) {
> +		drm_dev_exit(idx);
> +		return -ENOMEM;
> +	}
> +
> +	memset(&params, 0, sizeof(params));
> +	params.adev = adev;
> +	params.vm = vm;
> +	params.needs_flush = true;
> +	params.unlocked = unlocked;
> +	INIT_LIST_HEAD(&params.tlb_flush_waitlist);
> +
> +	r = amdgpu_vm_begin_critical(&params);
> +	if (r)
> +		goto error_end_critical;
> +
> +	r = vm->update_funcs->prepare(&params, sync,
> +				      AMDGPU_KERNEL_JOB_ID_VM_UNMAP_RANGE);
> +	if (r)
> +		goto error_free;
> +
> +	for (int level = AMDGPU_VM_PTB; level != vm_mgr->root_level; level--)
> +		flags[level] = amdgpu_vm_pt_clear_flags(adev, vm, level);
> +
> +	amdgpu_vm_pt_leaves(&params, start, last + 1, NULL, flags);
> +
> +	r = vm->update_funcs->commit(&params, fence);
> +	if (r)
> +		goto error_free;
> +
> +	amdgpu_vm_tlb_flush(&params, fence, tlb_cb);
> +	amdgpu_vm_pt_free_list(adev, &params);
> +	tlb_cb = NULL;
> +
> +error_free:
> +	kfree(tlb_cb);
> +
> +error_end_critical:
> +	amdgpu_vm_end_critical(&params);
> +	drm_dev_exit(idx);
> +	return r;
> +}
> +
>   void amdgpu_vm_get_memory(struct amdgpu_vm *vm,
>   			  struct amdgpu_mem_stats stats[__AMDGPU_PL_NUM])
>   {
> @@ -1383,11 +1460,11 @@ int amdgpu_vm_bo_update(struct amdgpu_device *adev, struct amdgpu_bo_va *bo_va,
>   
>   		trace_amdgpu_vm_bo_update(mapping);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false, flush_tlb,
> -					   !uncached, &sync, mapping->start,
> -					   mapping->last, update_flags,
> -					   mapping->offset, vram_base, mem,
> -					   pages_addr, last_update);
> +		r = amdgpu_vm_map_range(adev, vm, flush_tlb, !uncached, &sync,
> +					mapping->start, mapping->last,
> +					update_flags, mapping->offset,
> +					vram_base, mem, pages_addr,
> +					last_update);
>   		if (r)
>   			goto error_free;
>   	}
> @@ -1594,9 +1671,9 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
>   			struct amdgpu_bo_va_mapping, list);
>   		list_del(&mapping->list);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false, true, false,
> -					   &sync, mapping->start, mapping->last,
> -					   0, 0, 0, NULL, NULL, &f);
> +		r = amdgpu_vm_map_range(adev, vm, true, false,
> +					&sync, mapping->start, mapping->last,
> +					0, 0, 0, NULL, NULL, &f);
>   		amdgpu_vm_free_mapping(adev, vm, mapping, f);
>   		if (r) {
>   			dma_fence_put(f);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> index a3556cf6dd525..a6f6541758609 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> @@ -464,12 +464,16 @@ int amdgpu_vm_flush_compute_tlb(struct amdgpu_device *adev,
>   				uint32_t xcc_mask);
>   void amdgpu_vm_bo_base_init(struct amdgpu_vm_bo_base *base,
>   			    struct amdgpu_vm *vm, struct amdgpu_bo *bo);
> -int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> -			   bool unlocked, bool flush_tlb, bool allow_override,
> -			   struct amdgpu_sync *sync, uint64_t start,
> -			   uint64_t last, uint64_t flags, uint64_t offset,
> -			   uint64_t vram_base, struct ttm_resource *res,
> -			   dma_addr_t *pages_addr, struct dma_fence **fence);
> +int amdgpu_vm_map_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> +			bool flush_tlb, bool allow_override,
> +			struct amdgpu_sync *sync, uint64_t start,
> +			uint64_t last, uint64_t flags, uint64_t offset,
> +			uint64_t vram_base, struct ttm_resource *res,
> +			dma_addr_t *pages_addr, struct dma_fence **fence);
> +int amdgpu_vm_unmap_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> +			  bool unlocked, struct amdgpu_sync *sync,
> +			  uint64_t start, uint64_t last,
> +			  struct dma_fence **fence);
>   int amdgpu_vm_bo_update(struct amdgpu_device *adev,
>   			struct amdgpu_bo_va *bo_va,
>   			bool clear);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> index 89fdeff0575ef..db748e8b3bf38 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> @@ -115,6 +115,9 @@ struct amdgpu_vm_update_funcs {
>   		      struct dma_fence **fence);
>   };
>   
> +uint64_t amdgpu_vm_pt_clear_flags(struct amdgpu_device *adev,
> +				  struct amdgpu_vm *vm,
> +				  unsigned int level);
>   int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   		       struct amdgpu_bo_vm *vmbo);
>   int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index 50c41e39e2a2b..dea80796f1393 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -347,9 +347,9 @@ static void amdgpu_vm_pt_next_dfs(struct amdgpu_device *adev,
>   	     (entry) = (cursor).entry, amdgpu_vm_pt_next_dfs((adev), &(cursor)))
>   
>   /* Return the flags used for cleared PDEs/PTES */
> -static uint64_t amdgpu_vm_pt_clear_flags(struct amdgpu_device *adev,
> -					struct amdgpu_vm *vm,
> -					unsigned int level)
> +uint64_t amdgpu_vm_pt_clear_flags(struct amdgpu_device *adev,
> +				  struct amdgpu_vm *vm,
> +				  unsigned int level)
>   {
>   	uint64_t flags;
>   
> @@ -590,7 +590,6 @@ void amdgpu_vm_pt_free_list(struct amdgpu_device *adev,
>   			    struct amdgpu_vm_update_params *params)
>   {
>   	struct amdgpu_vm_bo_base *entry, *next;
> -	bool unlocked = params->unlocked;
>   
>   	if (list_empty(&params->tlb_flush_waitlist))
>   		return;
> @@ -598,7 +597,7 @@ void amdgpu_vm_pt_free_list(struct amdgpu_device *adev,
>   	/*
>   	 * unlocked unmap clear page table leaves, warning to free the page entry.
>   	 */
> -	WARN_ON(unlocked);
> +	WARN_ON(params->unlocked);
>   
>   	list_for_each_entry_safe(entry, next, &params->tlb_flush_waitlist, vm_status)
>   		amdgpu_vm_pt_free(entry);
> @@ -830,23 +829,17 @@ int amdgpu_vm_ptes_update(struct amdgpu_vm_update_params *params,
>   		uint64_t incr, entry_end, pe_start;
>   		struct amdgpu_bo *pt;
>   
> -		if (!params->unlocked) {
> -			/* make sure that the page tables covering the
> -			 * address range are actually allocated
> -			 */
> -			r = amdgpu_vm_pt_alloc(params, &cursor);
> -			if (r)
> -				return r;
> -		}
> +		/* make sure that the page tables covering the
> +		 * address range are actually allocated
> +		 */
> +		r = amdgpu_vm_pt_alloc(params, &cursor);
> +		if (r)
> +			return r;
>   
>   		shift = amdgpu_vm_pt_level_shift(adev, cursor.level);
>   		parent_shift = amdgpu_vm_pt_level_shift(adev, cursor.level - 1);
> -		if (params->unlocked) {
> -			/* Unlocked updates are only allowed on the leaves */
> -			if (amdgpu_vm_pt_descendant(adev, &cursor))
> -				continue;
> -		} else if (adev->asic_type < CHIP_VEGA10 &&
> -			   (flags & AMDGPU_PTE_VALID)) {
> +		if (adev->asic_type < CHIP_VEGA10 &&
> +		    (flags & AMDGPU_PTE_VALID)) {
>   			/* No huge page support before GMC v9 */
>   			if (cursor.level != AMDGPU_VM_PTB) {
>   				if (!amdgpu_vm_pt_descendant(adev, &cursor))
> @@ -892,14 +885,7 @@ int amdgpu_vm_ptes_update(struct amdgpu_vm_update_params *params,
>   		mask = amdgpu_vm_pt_entries_mask(adev, cursor.level);
>   		pe_start = ((cursor.pfn >> shift) & mask) * 8;
>   
> -		if (cursor.level < AMDGPU_VM_PTB && params->unlocked)
> -			/*
> -			 * MMU notifier callback unlocked unmap huge page, leave is PDE entry,
> -			 * only clear one entry. Next entry search again for PDE or PTE leave.
> -			 */
> -			entry_end = 1ULL << shift;
> -		else
> -			entry_end = ((uint64_t)mask + 1) << shift;
> +		entry_end = ((uint64_t)mask + 1) << shift;
>   		entry_end += cursor.pfn & ~(entry_end - 1);
>   		entry_end = min(entry_end, end);
>   
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> index af8d2ede183a1..263e68d29360d 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> @@ -1396,7 +1396,6 @@ svm_range_unmap_from_gpu(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   			 uint64_t start, uint64_t last,
>   			 struct dma_fence **fence)
>   {
> -	uint64_t init_pte_value = adev->gmc.init_pte_flags;
>   	uint64_t gpu_start, gpu_end;
>   
>   	/* Convert CPU page range to GPU page range */
> @@ -1411,9 +1410,8 @@ svm_range_unmap_from_gpu(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   		return -EINVAL;
>   	}
>   
> -	return amdgpu_vm_update_range(adev, vm, true, true, false, NULL, gpu_start,
> -				      gpu_end, init_pte_value, 0, 0, NULL, NULL,
> -				      fence);
> +	return amdgpu_vm_unmap_range(adev, vm, true, NULL, gpu_start, gpu_end,
> +				     fence);
>   }
>   
>   static int
> @@ -1523,12 +1521,11 @@ svm_range_map_to_gpu(struct kfd_process_device *pdd, struct svm_range *prange,
>   			 (last_domain == SVM_RANGE_VRAM_DOMAIN) ? 1 : 0,
>   			 pte_flags);
>   
> -		r = amdgpu_vm_update_range(adev, vm, false, flush_tlb, true,
> -					   NULL, gpu_start, gpu_end,
> -					   pte_flags,
> -					   (last_start - prange->start) << PAGE_SHIFT,
> -					   bo_adev ? bo_adev->vm_manager.vram_base_offset : 0,
> -					   NULL, dma_addr, &vm->last_update);
> +		r = amdgpu_vm_map_range(adev, vm, flush_tlb, true, NULL,
> +					gpu_start, gpu_end, pte_flags,
> +					(last_start - prange->start) << PAGE_SHIFT,
> +					bo_adev ? bo_adev->vm_manager.vram_base_offset : 0,
> +					NULL, dma_addr, &vm->last_update);
>   
>   		for (j = last_start - prange->start; j <= i; j++)
>   			dma_addr[j] |= last_domain;

Tested-by: Honglei Huang <honghuan@amd.com>


