Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C8E606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 17:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qQGRp37h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D84A210E106;
	Tue, 15 Dec 2026 17:37:10 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012066.outbound.protection.outlook.com [40.107.209.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A98F10E090
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 17:37:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HQc4uPT53n7cv5tACIEVBLNBo8keHk3xjbJ7NKQCgi7K/hK6nffHuAvSx4n+ZFx2+9LMASR2Ly/s0gptDiFQCh+J+i+TwSPisgFrkLrLTxsqm13vtYVY6BAj4B+iTZGDQEeyBSexN07PAydZfDZri+VLNb2vOXladQxGdLUWSZQr/enMTw7+LPSbrrh+mo5l4xjmNT7xP/KzJTaa//nfGQhPj3o16DsXPGFbe+3K8f9ijvix94laOhrfkMspGvl0t1br0/xVg2IUhvBk6ilKIDpr9hKBuQj9swZV47VuEXKB3X/hFkWpc4zzsEOuuWtC3OF036H1nn/fJlGeGNCwIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6+eTdTWmjhpLHpCIljkiMXz2D2NwVHhPCccqIcTGFbs=;
 b=adqtzD5tszEoUYZ2bNCJF44gQqVhOS3m88u+dJ0N85uhtyPcJ0FRiGX4bFh2FUYE6b2zzprf34Pj5ZxY97+CTTBirWeAWWJd0R3WlFBk8OEVlvhhPj5x5D1Mh6oCEI67wtkd3d7CVD0gHArUAcS3v4GfQe73Q/R0FGm+gL5M1L47ci+476FuGIhhQiqtjD1hv3rn0hE6Lfp05nQzj3Ga3Zozv4n4cKnPpIQvoWjS8uEdeLgUmdd9F5SR6EPG17sWGUPUDBsWpwRPLd3Ch+li1IEkjn+WRRqEBXumgLEFloj/9xWJZqNEXmV+1JDR5/GOaeTZc5tYrzCSTqYHTYef3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6+eTdTWmjhpLHpCIljkiMXz2D2NwVHhPCccqIcTGFbs=;
 b=qQGRp37hc+dj9mq449w9zzzFWllJ9JhFfqfPpgwutmbrRqSiFF7i/riIe/P3+DcQt3fExQPclKf6pXPSW4cgUIjuer9bJxH7rAbLJWvtbosMKT3dpq2HboogIBRCpNth0R6OzsZu7XyOeg60hJEckAw2tlGJ2wE76OdX7VRAjTw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by IA1PR12MB8222.namprd12.prod.outlook.com (2603:10b6:208:3f2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 17:36:52 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 17:36:52 +0000
Content-Type: multipart/alternative;
 boundary="------------VB5irL5lkmfPLVpQQLWOpZtr"
Message-ID: <bb4ee8de-0bb8-4821-915c-19f842b54105@amd.com>
Date: Tue, 15 Dec 2026 12:36:50 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/4] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after
 system resume
To: James Zhu <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, philip.yang@amd.com,
 Harish.Kasiviswanathan@amd.com, vladimir.indic@amd.com, Heng.Zhou@amd.com,
 Felix.Kuehling@amd.com, jamesz@amd.com
References: <20261214185027.390012-1-James.Zhu@amd.com>
 <20261214185027.390012-2-James.Zhu@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261214185027.390012-2-James.Zhu@amd.com>
X-ClientProxiedBy: YT4PR01CA0198.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::22) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|IA1PR12MB8222:EE_
X-MS-Office365-Filtering-Correlation-Id: 03b58e60-30e8-4f9d-c61c-08df5ad200d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003|261022105027099003|261026130827099003|261022075727099003|261022115727099003|261026140227099003|261028144727099003|261022113327099003|261026135527099003|6133799003|11063799006|56012099006|5023799004|4143699003|8096899003;
X-Microsoft-Antispam-Message-Info: TppVjfGKEd6B0iNmUTam3gaRSK69DMJLH52MLx5Texxob18W3ozD4uEd3BtgAzewTjGJScVMlaoXDWgCTfwwCiqo4GyFPwmpc51XKloXcMQCNkRP9c2Mqv/WmPBtv7rM4NjMk1DMUTZ7mgf13uRCfTSSBgW5fqtdWrPl3nCivigrzkJ4Adp06E/EyQfwjLhntai3UU0dCnAs5IU3hJ5qZKhMK6a1neU5uwmjnLXoCQT4OQLSheMxZcRYBL7PMxAZubM1bNkfAEUEfWONQVa4vTT56+ELjEmemz3rB9oExteF7+zpWvoLUyzuDB7RjGWOmcMV8uGhIKht3pGpH6M0yjtXATRHs1t5lwYlSK/OcNJiZXw6WkYUHuUJuNqjpGnXWMimo9l7DVOKj036EqtWQW2ErXEqnXQKncvl74/c64N1UIrWsVQMkkIOrCP4q7CLKy2NK/mVJZYTtLs530RoA9jd7HNXmg5bn0gtLVOG0m5Wiqn9SvbsrFX01LcQUs3Fx5Ligsmbaz/J8mRxDyEPqDNqPwNi3sUTMkHm/wTdVat6hNT/BthKXytvIMnUPl5psthnnMMljLtHOmDFFOW0fguT2a+rPS4mOqLBHgcbdczr5as6nJtg02hyKBTnpeb1OChagAHaIffEdkm5r0xnMYI+KL2ggZM82pY95EWmpmc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026130827099003)(261022075727099003)(261022115727099003)(261026140227099003)(261028144727099003)(261022113327099003)(261026135527099003)(6133799003)(11063799006)(56012099006)(5023799004)(4143699003)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFN1NzhpWkh0blRNeVlFVkNYRmUwZXFoSnVUVTVFWGNSL0g1aGt6OWt0VkRX?=
 =?utf-8?B?VkRaNjFPWkRMVGNlaW1MT1NWY29lT3dvaU9SQWpPVEFKODByaDU4dVRkSExr?=
 =?utf-8?B?bmFSWTI1VmxFdTZ4WFcvL3JvVXN4c3JLMVd1U2tMRlgwRGlhaFZ3Tmc0Z2ht?=
 =?utf-8?B?Q3dUeGV2UjRuai9uWWZaOS9oS0xTcnVJaEV3YngraHZ5VVNJTzhxU29Mcmd4?=
 =?utf-8?B?UTVQdWNhWjlIOXZ0VmNrMDBWeEpycG81cVZ6cHdTV3k0K1VncXZDQjRIZmox?=
 =?utf-8?B?bjd3STNXUHREUStyaG1ENmxDZndyZjMyM3dXdG05Mi9JK3B5M0dQMFRybHMz?=
 =?utf-8?B?Z2pFdmVNMWxmRmdEcHRqSjh3OGYyYURoN29YRnVEWW5EbUd0cXdCUVZ6NW1s?=
 =?utf-8?B?bTQxRjU1ODlOQWNEdk83Q0tNUVdVRUVwQnNjZFZzbWt3b2pJcUs2eFFtZ1BN?=
 =?utf-8?B?NnJJcjIxdEd5YldKa1pVRlZBSjlKYVYzcS9mSlJvR3VCdS9YcGd3Y0FPZm1N?=
 =?utf-8?B?VExMQ04vUEZ4cW05VlBDUjY2akNXbFJldDJRRllwZ1o4RjdDRkxyMGFlSitk?=
 =?utf-8?B?NW5WV1NQTitVVzFUVHdpcFRRYmxWcC84c244NWprVDRyQlRneVNhbUN3aWZm?=
 =?utf-8?B?S3BsWmdva2dnaW5xZ3BHcGlaUlkrQ3ZDTnpKdXpmQ3NjRHFTbTZHZ3FWTUxz?=
 =?utf-8?B?M2dTenV1SnkvN004bUd1REg2NlJ5MU5nOU5CMUNSais1dUtYaVNUWmdPOUNa?=
 =?utf-8?B?c2hyUFFDbDZzUXFwRDM5Q0NTZlVaV2lNc0p1YlpYb1NBdURiSGpLVFgxS29q?=
 =?utf-8?B?M2ord2hQdjJnY3NJbjNpeHo5Smtjck9PdDJXL2dRdDhhakVnTG8yQ3hESXV5?=
 =?utf-8?B?L1JUTTZITWFzSngxL0ptTHloNEFTV3FRbWI4U3ZmczhuQXFlWmRXL2pDZW9D?=
 =?utf-8?B?d0U3T1pQT3JLN3FUUGIySTljY2h2cDgwQ3AyNVpHczE0M29FYjdrU1BLemNu?=
 =?utf-8?B?amFjaVMyR2pseWkwUGVvL3Rsc1FMU09HRTlOUTdYSGFSM2prblU4c3FBMXdn?=
 =?utf-8?B?RkthT3R3Q0pxaEE5SnQxNU5MeFgyS3BOOGtMTmFldnFPOTlsVHNtK2FiQzl2?=
 =?utf-8?B?ejByUUJrQkZxTGViZTRFNjducy94MzdVZXhYZmFQSXhVeS9PNGhZb0Q3Tkoy?=
 =?utf-8?B?Rzl6K0hvVXdKNldYb3Y2SDcvdEFhQ2gzWnBpTzIwRDk1VnRTcVBTK3hhQkFx?=
 =?utf-8?B?MmZ1bkRGanlVektGa1diZG5nS0laOTN4WDNqN1pPVnFUYzZtSFI1bWMxVkxT?=
 =?utf-8?B?RTgwK01mWUxTZ1hLa1BUOGhYbWpXQS9xdmpVY2R5VEZYeitBWGRDVXFNbVdu?=
 =?utf-8?B?aVB5TVpPWVVld1E5T0t4N0U3b2pQMEVNS3FGV1AzVG5tMWx1MjRGS1VwVUJh?=
 =?utf-8?B?R3UzRzhJb3V2QU5pcnIxWE9VN2ZrL1hnYXpBUENEdWEySWtWT2FQQ2xDMUhK?=
 =?utf-8?B?dlNIRXo2MDRUQ3pVMVh5KzNua3M1Z0RNYVVuVG85UjlEaVRXc3FkU3NlZzIr?=
 =?utf-8?B?SmRoYjFMcHByVFNub0w0Mzd4bTMxeUNTTVVNVktNYWlsc1ZETSszclcvUlJw?=
 =?utf-8?B?RTFUU0tVU05HKzBuZFZab1VzVU8xaE9HMjJvREdjN0lseUJFelNsREhRVVBB?=
 =?utf-8?B?NzFqTGd2bTZ2NHF4N0dSNkRlUFhFV2poTU1TekdvZHdVSWdNMitVOWVEL3lP?=
 =?utf-8?B?dGhaM0ZzOGE0NHpqZ2lIcGpOU0Ivb1AxSmtwenZvZERvZjVWc1dGSTlmb285?=
 =?utf-8?B?aVZKYmpnLzRVSy9sdENrNjg2TTNudlNwMWpzb2FvNWtGTFZDTCtSVndVK2po?=
 =?utf-8?B?bUMwbDJiRmFWMFRsYnNVZ25BaHVHQVpNbndlNG1nT01BNldVSEdwQ0JEaG5y?=
 =?utf-8?B?YTRTU1ZIZThDUEl5WEZYVDJYenlYQTk0UU8yYU5PZFU4R3p1TDZVckwzcU9F?=
 =?utf-8?B?dHh5RUo5L1BqOThUUXJMcHVUa29IdmVEL1htYVpiZENHU2M4WldTbmt0UjBk?=
 =?utf-8?B?aldnQXZiSmliYXVlYkFXRmlqVE05ci9VUjFSVWEwRERjUEZuWUdWOFJIUnYv?=
 =?utf-8?B?ak1pc0NQSjhOV2x1ZVVBLzlLcmZzbTJKVGEvTHVzTEZjYXFIck1OSFRid0lr?=
 =?utf-8?B?eXM0OWdLZUQxRjV6cVArTmU2U3pQclV6QXdteWVlTkFBYzJoMGd3V0UvTDM0?=
 =?utf-8?B?ODErNTlyekdiYjFDd3REWGtqeWU0Ujh0b1VCcFJqRURIaXhQei91ZU9TeGVx?=
 =?utf-8?Q?GD1S3+o6Oyz3+BHsTP?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03b58e60-30e8-4f9d-c61c-08df5ad200d4
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:36:51.7401 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k3kPbROORWXrLR/r/JucOOqDlCzfttHKyqzpHOw6G7nlSIuz5PjWK2NyPVELudW5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8222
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------VB5irL5lkmfPLVpQQLWOpZtr
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026-12-14 13:50, James Zhu wrote:
> The CWSR TBA/TMA buffer is pinned, so it is not evicted on suspend. When
> it lives in VRAM its contents are lost once the GPU loses power, and
> nothing writes them again on resume. The first context switch after
> resume then runs a garbage trap handler and hangs the GPU.
>
> Only the kernel writes this buffer: the CWSR trap handler, the
> second-level TBA/TMA addresses and the debug trap flag. Keep a copy of
> the three TMA values and rebuild the whole buffer from kgd2kfd_resume()
> on system resume, before the queue manager is started, and flush HDP
> so that the GPU sees it.
>
> This is done once per kfd_dev, for the pdds of all its nodes. No lock is
> taken against the ioctls that write the buffer: user space is frozen on
> system resume.
>
> Runtime suspend would lose the contents the same way, so hold a runtime
> PM reference from the time a CWSR buffer is placed in VRAM until the
> pdd is destroyed, instead of rebuilding there.
>
> The writes at allocation and from the set trap handler and debug trap
> ioctls did not flush HDP either. Do it for a buffer in VRAM.
>
> v2: flush HDP after the existing writes as well (sashiko-bot)
> v3: skip the HDP flush while a GPU reset is running, walk the process
>      table with hash_for_each() under kfd_processes_mutex (sashiko-bot)
> v4: remove cwsr_lock, rename tba2_addr and tma2_addr to user_tba_addr and
>      user_tma_addr (Philip Yang)
>
> Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
> Co-developed-by: Heng Zhou<Heng.Zhou@amd.com>
> Signed-off-by: Heng Zhou<Heng.Zhou@amd.com>
> Signed-off-by: James Zhu<James.Zhu@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_device.c  | 10 +++
>   drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  8 ++
>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 97 ++++++++++++++++++++++--
>   3 files changed, 109 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> index 22bc4643c8fe..b4a704bf0ca3 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> @@ -1134,6 +1134,16 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
>   	if (!kfd->init_complete)
>   		return 0;
>   
> +	/*
> +	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
> +	 * it before any queue can be mapped. This also runs in the unwind of a
> +	 * failed suspend, where it is merely redundant. Runtime resume is
> +	 * skipped: a pdd with such a buffer holds a runtime PM reference, so
> +	 * the device was never runtime suspended.
> +	 */
> +	if (kfd->adev->in_suspend && !kfd->adev->in_runpm)
> +		kfd_process_restore_cwsr(kfd);

On second thought, I think we should preserve the existing runtime PM behavior and restore CWSR on both system and runtime resume, for the reasons explained below.

if (kfd->adev->in_suspend)
	kfd_process_restore_cwsr(kfd);

> +
>   	for (i = 0; i < kfd->num_nodes; i++) {
>   		ret = kfd_resume(kfd->nodes[i]);
>   		if (ret)
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> index 10bb14b08824..ec20c7bbd410 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> @@ -734,6 +734,13 @@ struct qcm_process_device {
>   	uint64_t cwsr_base;
>   	uint64_t tba_addr;
>   	uint64_t tma_addr;
> +	/*
> +	 * What the kernel wrote into the first-level TMA, to rebuild it: the
> +	 * second-level trap handler set by user space, and the debug trap flag.
> +	 */
> +	uint64_t user_tba_addr;
> +	uint64_t user_tma_addr;
> +	bool trap_debug_flag;
>   
>   	/* IB memory */
>   	struct kgd_mem *ib_mem;
> @@ -1142,6 +1149,7 @@ int kfd_process_restore_queues(struct kfd_process *p);
>   void kfd_suspend_all_processes(void);
>   void kfd_process_wait_gpu_reset_complete(struct kfd_process *p);
>   int kfd_resume_all_processes(void);
> +void kfd_process_restore_cwsr(struct kfd_dev *kfd);
>   
>   struct kfd_process_device *kfd_process_device_data_by_id(struct kfd_process *process,
>   							 uint32_t gpu_id);
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> index 7fc09674a3bd..2ffe247b0d72 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1586,6 +1586,74 @@ void kfd_cleanup_processes(void)
>   	mmu_notifier_synchronize();
>   }
>   
> +/*
> + * Make the GPU see CPU writes to a CWSR buffer in VRAM. A GPU reset flushes
> + * HDP anyway, so skip the flush while one is running.
> + */
> +static void kfd_process_flush_cwsr(struct amdgpu_device *adev)
> +{
> +	if (!down_read_trylock(&adev->reset_domain->sem))
> +		return;
> +
> +	amdgpu_device_flush_hdp(adev, NULL);
> +	up_read(&adev->reset_domain->sem);
> +}
> +
> +/*
> + * Write the CWSR trap handler and the TMA fields. Only the kernel writes this
> + * buffer, so this also rebuilds it after VRAM lost its contents. For a buffer
> + * in VRAM the caller flushes HDP.
> + */
> +static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
> +{
> +	struct qcm_process_device *qpd = &pdd->qpd;
> +	struct kfd_dev *kfd = pdd->dev->kfd;
> +
> +	iosys_map_memset(&qpd->cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
> +	iosys_map_memcpy_to(&qpd->cwsr_map, 0, kfd->cwsr_isa,
> +			    kfd->cwsr_isa_size);
> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
> +		     uint64_t, qpd->user_tba_addr);
> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
> +		     uint64_t, qpd->user_tma_addr);
> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
> +		     uint64_t, qpd->trap_debug_flag);
> +}
> +
> +/*
> + * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
> + * VRAM. This runs on system resume, when user space is frozen, so nothing
> + * else writes the buffers. kfd_processes_mutex keeps the processes in the
> + * table from being torn down.
> + */
> +void kfd_process_restore_cwsr(struct kfd_dev *kfd)
> +{
> +	struct kfd_process *p;
> +	bool rebuilt = false;
> +	unsigned int temp;
> +	int i;
> +
> +	mutex_lock(&kfd_processes_mutex);
> +	hash_for_each(kfd_processes_table, temp, p, kfd_processes) {
> +		for (i = 0; i < p->n_pdds; i++) {
> +			struct kfd_process_device *pdd = p->pdds[i];
> +
> +			if (pdd->dev->kfd != kfd)
> +				continue;
> +
> +			if (pdd->qpd.cwsr_map.is_iomem) {
> +				kfd_process_device_fill_cwsr(pdd);
> +				rebuilt = true;
> +			}
> +		}
> +	}
> +	mutex_unlock(&kfd_processes_mutex);
> +
> +	/* The GPU must see the CPU writes to VRAM before queues are mapped */
> +	if (rebuilt)
> +		kfd_process_flush_cwsr(kfd->adev);
> +}
> +
>   static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>   {
>   	struct kfd_node *dev = pdd->dev;
> @@ -1609,6 +1677,17 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>   	else
>   		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
>   
> +	/*
> +	 * The buffer is pinned, so it is not evicted and its contents are lost
> +	 * when VRAM loses power. Keep the device out of runtime suspend from
> +	 * here until the pdd is destroyed; system resume rebuilds the buffer.
> +	 */
> +	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
> +		ret = kfd_process_device_runtime_get(pdd);
> +		if (ret)
> +			return ret;
> +	}
> +
The Thunk acquires VMs for all accessible GPUs during initialization, 
regardless of whether the application actually uses them. Taking a 
runtime PM reference here would prevent all GPUs with VRAM-backed CWSR 
buffers from entering runtime suspend for the lifetime of the KFD 
process, potentially increasing idle power consumption.

Currently, kfd_bind_process_to_device() takes a runtime PM reference 
when the process binds to a device, for example, during queue creation 
or GPU memory allocation. I think we should preserve this behavior 
rather than acquiring the reference earlier during VM initialization. 
Please remove this.

Regards,
Philip
>   	/* Allocate CWSR TBA/TMA buffers */
>   	ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>   				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);
> @@ -1623,14 +1702,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
>   	else
>   		iosys_map_set_vaddr(&qpd->cwsr_map, kaddr);
>   
> -	qpd->tba_addr = qpd->cwsr_base;
> +	qpd->trap_debug_flag = pdd->process->debug_trap_enabled;
> +	kfd_process_device_fill_cwsr(pdd);
>   
> -	/* Copy CWSR ISA to buffer using appropriate accessor */
> -	iosys_map_memcpy_to(&qpd->cwsr_map, 0, dev->kfd->cwsr_isa,
> -			    dev->kfd->cwsr_isa_size);
> +	if (qpd->cwsr_map.is_iomem)
> +		kfd_process_flush_cwsr(dev->adev);
>   
> -	kfd_process_set_trap_debug_flag(&pdd->qpd,
> -					pdd->process->debug_trap_enabled);
> +	qpd->tba_addr = qpd->cwsr_base;
>   
>   	qpd->tma_addr = qpd->tba_addr + KFD_CWSR_TMA_OFFSET;
>   	pr_debug("set tba :0x%llx, tma:0x%llx, cwsr_map:%s at %p for pqm.\n",
> @@ -1661,10 +1739,14 @@ void kfd_process_set_trap_handler(struct qcm_process_device *qpd,
>   		/* KFD trap handler is bound, record as second-level TBA/TMA
>   		 * in first-level TMA. First-level trap will jump to second.
>   		 */
> +		qpd->user_tba_addr = tba_addr;
> +		qpd->user_tma_addr = tma_addr;
>   		iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
>   			     uint64_t, tba_addr);
>   		iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
>   			     uint64_t, tma_addr);
> +		if (qpd->cwsr_map.is_iomem)
> +			kfd_process_flush_cwsr(qpd->dqm->dev->adev);
>   	} else {
>   		/* No trap handler bound, bind as first-level TBA/TMA. */
>   		qpd->tba_addr = tba_addr;
> @@ -1731,9 +1813,12 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
>   				     bool enabled)
>   {
>   	if (!iosys_map_is_null(&qpd->cwsr_map)) {
> +		qpd->trap_debug_flag = enabled;
>   		iosys_map_wr(&qpd->cwsr_map,
>   			     KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
>   			     uint64_t, enabled);
> +		if (qpd->cwsr_map.is_iomem)
> +			kfd_process_flush_cwsr(qpd->dqm->dev->adev);
>   	}
>   }
>   

--------------VB5irL5lkmfPLVpQQLWOpZtr
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-14 13:50, James Zhu wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261214185027.390012-2-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">The CWSR TBA/TMA buffer is pinned, so it is not evicted on suspend. When
it lives in VRAM its contents are lost once the GPU loses power, and
nothing writes them again on resume. The first context switch after
resume then runs a garbage trap handler and hangs the GPU.

Only the kernel writes this buffer: the CWSR trap handler, the
second-level TBA/TMA addresses and the debug trap flag. Keep a copy of
the three TMA values and rebuild the whole buffer from kgd2kfd_resume()
on system resume, before the queue manager is started, and flush HDP
so that the GPU sees it.

This is done once per kfd_dev, for the pdds of all its nodes. No lock is
taken against the ioctls that write the buffer: user space is frozen on
system resume.

Runtime suspend would lose the contents the same way, so hold a runtime
PM reference from the time a CWSR buffer is placed in VRAM until the
pdd is destroyed, instead of rebuilding there.

The writes at allocation and from the set trap handler and debug trap
ioctls did not flush HDP either. Do it for a buffer in VRAM.

v2: flush HDP after the existing writes as well (sashiko-bot)
v3: skip the HDP flush while a GPU reset is running, walk the process
    table with hash_for_each() under kfd_processes_mutex (sashiko-bot)
v4: remove cwsr_lock, rename tba2_addr and tma2_addr to user_tba_addr and
    user_tma_addr (Philip Yang)

Fixes: fe5966d4fdcb (&quot;drm/amdkfd: move TBA/TMA from system to device memory&quot;)
Co-developed-by: Heng Zhou <a class="moz-txt-link-rfc2396E" href="mailto:Heng.Zhou@amd.com">&lt;Heng.Zhou@amd.com&gt;</a>
Signed-off-by: Heng Zhou <a class="moz-txt-link-rfc2396E" href="mailto:Heng.Zhou@amd.com">&lt;Heng.Zhou@amd.com&gt;</a>
Signed-off-by: James Zhu <a class="moz-txt-link-rfc2396E" href="mailto:James.Zhu@amd.com">&lt;James.Zhu@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c  | 10 +++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  8 ++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 97 ++++++++++++++++++++++--
 3 files changed, 109 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 22bc4643c8fe..b4a704bf0ca3 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -1134,6 +1134,16 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resume_proc)
 	if (!kfd-&gt;init_complete)
 		return 0;
 
+	/*
+	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
+	 * it before any queue can be mapped. This also runs in the unwind of a
+	 * failed suspend, where it is merely redundant. Runtime resume is
+	 * skipped: a pdd with such a buffer holds a runtime PM reference, so
+	 * the device was never runtime suspended.
+	 */
+	if (kfd-&gt;adev-&gt;in_suspend &amp;&amp; !kfd-&gt;adev-&gt;in_runpm)
+		kfd_process_restore_cwsr(kfd);</pre>
    </blockquote>
    <pre wrap="" class="moz-quote-pre">
On second thought, I think we should preserve the existing runtime PM behavior and restore CWSR on both system and runtime resume, for the reasons explained below.

if (kfd-&gt;adev-&gt;in_suspend)
	kfd_process_restore_cwsr(kfd);

</pre>
    <blockquote type="cite" cite="mid:20261214185027.390012-2-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">
+
 	for (i = 0; i &lt; kfd-&gt;num_nodes; i++) {
 		ret = kfd_resume(kfd-&gt;nodes[i]);
 		if (ret)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 10bb14b08824..ec20c7bbd410 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -734,6 +734,13 @@ struct qcm_process_device {
 	uint64_t cwsr_base;
 	uint64_t tba_addr;
 	uint64_t tma_addr;
+	/*
+	 * What the kernel wrote into the first-level TMA, to rebuild it: the
+	 * second-level trap handler set by user space, and the debug trap flag.
+	 */
+	uint64_t user_tba_addr;
+	uint64_t user_tma_addr;
+	bool trap_debug_flag;
 
 	/* IB memory */
 	struct kgd_mem *ib_mem;
@@ -1142,6 +1149,7 @@ int kfd_process_restore_queues(struct kfd_process *p);
 void kfd_suspend_all_processes(void);
 void kfd_process_wait_gpu_reset_complete(struct kfd_process *p);
 int kfd_resume_all_processes(void);
+void kfd_process_restore_cwsr(struct kfd_dev *kfd);
 
 struct kfd_process_device *kfd_process_device_data_by_id(struct kfd_process *process,
 							 uint32_t gpu_id);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 7fc09674a3bd..2ffe247b0d72 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1586,6 +1586,74 @@ void kfd_cleanup_processes(void)
 	mmu_notifier_synchronize();
 }
 
+/*
+ * Make the GPU see CPU writes to a CWSR buffer in VRAM. A GPU reset flushes
+ * HDP anyway, so skip the flush while one is running.
+ */
+static void kfd_process_flush_cwsr(struct amdgpu_device *adev)
+{
+	if (!down_read_trylock(&amp;adev-&gt;reset_domain-&gt;sem))
+		return;
+
+	amdgpu_device_flush_hdp(adev, NULL);
+	up_read(&amp;adev-&gt;reset_domain-&gt;sem);
+}
+
+/*
+ * Write the CWSR trap handler and the TMA fields. Only the kernel writes this
+ * buffer, so this also rebuilds it after VRAM lost its contents. For a buffer
+ * in VRAM the caller flushes HDP.
+ */
+static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
+{
+	struct qcm_process_device *qpd = &amp;pdd-&gt;qpd;
+	struct kfd_dev *kfd = pdd-&gt;dev-&gt;kfd;
+
+	iosys_map_memset(&amp;qpd-&gt;cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
+	iosys_map_memcpy_to(&amp;qpd-&gt;cwsr_map, 0, kfd-&gt;cwsr_isa,
+			    kfd-&gt;cwsr_isa_size);
+	iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET,
+		     uint64_t, qpd-&gt;user_tba_addr);
+	iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
+		     uint64_t, qpd-&gt;user_tma_addr);
+	iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
+		     uint64_t, qpd-&gt;trap_debug_flag);
+}
+
+/*
+ * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
+ * VRAM. This runs on system resume, when user space is frozen, so nothing
+ * else writes the buffers. kfd_processes_mutex keeps the processes in the
+ * table from being torn down.
+ */
+void kfd_process_restore_cwsr(struct kfd_dev *kfd)
+{
+	struct kfd_process *p;
+	bool rebuilt = false;
+	unsigned int temp;
+	int i;
+
+	mutex_lock(&amp;kfd_processes_mutex);
+	hash_for_each(kfd_processes_table, temp, p, kfd_processes) {
+		for (i = 0; i &lt; p-&gt;n_pdds; i++) {
+			struct kfd_process_device *pdd = p-&gt;pdds[i];
+
+			if (pdd-&gt;dev-&gt;kfd != kfd)
+				continue;
+
+			if (pdd-&gt;qpd.cwsr_map.is_iomem) {
+				kfd_process_device_fill_cwsr(pdd);
+				rebuilt = true;
+			}
+		}
+	}
+	mutex_unlock(&amp;kfd_processes_mutex);
+
+	/* The GPU must see the CPU writes to VRAM before queues are mapped */
+	if (rebuilt)
+		kfd_process_flush_cwsr(kfd-&gt;adev);
+}
+
 static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 {
 	struct kfd_node *dev = pdd-&gt;dev;
@@ -1609,6 +1677,17 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
 
+	/*
+	 * The buffer is pinned, so it is not evicted and its contents are lost
+	 * when VRAM loses power. Keep the device out of runtime suspend from
+	 * here until the pdd is destroyed; system resume rebuilds the buffer.
+	 */
+	if (flags &amp; KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
+		ret = kfd_process_device_runtime_get(pdd);
+		if (ret)
+			return ret;
+	}
+</pre>
    </blockquote>
    The Thunk acquires VMs for all accessible GPUs during
    initialization, regardless of whether the application actually uses
    them. Taking a runtime PM reference here would prevent all GPUs with
    VRAM-backed CWSR buffers from entering runtime suspend for the
    lifetime of the KFD process, potentially increasing idle power
    consumption.<br>
    <br>
    Currently, kfd_bind_process_to_device() takes a runtime PM reference
    when the process binds to a device, for example, during queue
    creation or GPU memory allocation. I think we should preserve this
    behavior rather than acquiring the reference earlier during VM
    initialization. Please remove this.<br>
    <br>
    Regards,<br>
    Philip
    <blockquote type="cite" cite="mid:20261214185027.390012-2-James.Zhu@amd.com">
      <pre wrap="" class="moz-quote-pre">
 	/* Allocate CWSR TBA/TMA buffers */
 	ret = kfd_process_alloc_gpuvm(pdd, qpd-&gt;cwsr_base,
 				      KFD_CWSR_TBA_TMA_SIZE, flags, &amp;mem, &amp;kaddr);
@@ -1623,14 +1702,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	else
 		iosys_map_set_vaddr(&amp;qpd-&gt;cwsr_map, kaddr);
 
-	qpd-&gt;tba_addr = qpd-&gt;cwsr_base;
+	qpd-&gt;trap_debug_flag = pdd-&gt;process-&gt;debug_trap_enabled;
+	kfd_process_device_fill_cwsr(pdd);
 
-	/* Copy CWSR ISA to buffer using appropriate accessor */
-	iosys_map_memcpy_to(&amp;qpd-&gt;cwsr_map, 0, dev-&gt;kfd-&gt;cwsr_isa,
-			    dev-&gt;kfd-&gt;cwsr_isa_size);
+	if (qpd-&gt;cwsr_map.is_iomem)
+		kfd_process_flush_cwsr(dev-&gt;adev);
 
-	kfd_process_set_trap_debug_flag(&amp;pdd-&gt;qpd,
-					pdd-&gt;process-&gt;debug_trap_enabled);
+	qpd-&gt;tba_addr = qpd-&gt;cwsr_base;
 
 	qpd-&gt;tma_addr = qpd-&gt;tba_addr + KFD_CWSR_TMA_OFFSET;
 	pr_debug(&quot;set tba :0x%llx, tma:0x%llx, cwsr_map:%s at %p for pqm.\n&quot;,
@@ -1661,10 +1739,14 @@ void kfd_process_set_trap_handler(struct qcm_process_device *qpd,
 		/* KFD trap handler is bound, record as second-level TBA/TMA
 		 * in first-level TMA. First-level trap will jump to second.
 		 */
+		qpd-&gt;user_tba_addr = tba_addr;
+		qpd-&gt;user_tma_addr = tma_addr;
 		iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET,
 			     uint64_t, tba_addr);
 		iosys_map_wr(&amp;qpd-&gt;cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
 			     uint64_t, tma_addr);
+		if (qpd-&gt;cwsr_map.is_iomem)
+			kfd_process_flush_cwsr(qpd-&gt;dqm-&gt;dev-&gt;adev);
 	} else {
 		/* No trap handler bound, bind as first-level TBA/TMA. */
 		qpd-&gt;tba_addr = tba_addr;
@@ -1731,9 +1813,12 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
 				     bool enabled)
 {
 	if (!iosys_map_is_null(&amp;qpd-&gt;cwsr_map)) {
+		qpd-&gt;trap_debug_flag = enabled;
 		iosys_map_wr(&amp;qpd-&gt;cwsr_map,
 			     KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
 			     uint64_t, enabled);
+		if (qpd-&gt;cwsr_map.is_iomem)
+			kfd_process_flush_cwsr(qpd-&gt;dqm-&gt;dev-&gt;adev);
 	}
 }
 
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------VB5irL5lkmfPLVpQQLWOpZtr--
