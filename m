Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7369606A32F
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 09:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QHH1jVmw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B271112E6A;
	Fri,  4 Dec 2026 09:53:06 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012068.outbound.protection.outlook.com [52.101.48.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAA26112E34;
 Fri,  4 Dec 2026 09:52:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ayAhPFxRVvQHcyidMAfNVY/sB6HPP1JQi2hyCgIXOsis/S/Bzb3KGK65lG6BcUOO9x26+0uyM2MxM/76vmYB4kjn8vPNDuWM1blTV3yD/gKc599RivEH+UbTVuabpfQPKhn5tQi6/phd6ZO7QoBta8/3JN4kV7fDpHg4rHlpwC59GdDw9CpTp5a2gNa6wHJRkIreEB6EFPTrW57kRU9r9lKpsaJxUYHaZTLp4XIiI2oy6X7zyXdVNk7SLG7DnkYadCd13zHCOHFATeGorrgcRT+A3MXOzREaG11j4NpzfTUW89f2sIDYEJPLUhS5tGKksQTwE9yLKa1X2abh1n0mFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sru2dn0mf1xHIyJkDKu7WJl7AdWvj3z6XyzIsxH5PXU=;
 b=vzOXGdt9q0Z1TTcTNBZxowDiJFL8Ykr7gfiQIFTMV3OojBwvE/fhym+IyE0sTRFjZMZ8xAnJsXLwz3X3mejzPtPapAoQV9xeIhID+Wl5R+f9JLIhOGmAGv8U2Ig1bdG4ZsAOSTnvqfI40f+smEJVIPECK87zGrlMFqGM68AEr2vnpMC4RgytMrXx/C74Oi9s/CaHtwue5gqR9Ip2raWj+43JEJcX1e4hFg0cKn6sjgt6rD05iz5FY3c+rLe1O57KcOnS47ZvOkJ5mbFjDnAnGOlzctUZ7xQjXG0YgBOXUXtCgSng5SlHIXAa4CC2ZA7LCCeI5bOJeF/ypW7PhgNxgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sru2dn0mf1xHIyJkDKu7WJl7AdWvj3z6XyzIsxH5PXU=;
 b=QHH1jVmwnlvi9A4Xml1yRmqm9WSYx4dW6nCZMeenhsgRhl8i8bg29ZBQOGS7OTF6FyuHChT1VXpxhJ6ZnaO0nLi1wLVNsFNj8AktquNIbiJysnJi96i5Xz7i7O3PjO724JHBKmI0aulgkgWmfsDyDOsvsBb3gIy5vd0ZgSpPwe0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ1PR12MB6364.namprd12.prod.outlook.com (2603:10b6:a03:452::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:52:53 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:52:53 +0000
Message-ID: <c965af38-e5db-407e-8fbb-c55fa9f0898d@amd.com>
Date: Fri, 4 Dec 2026 10:52:48 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/amdgpu: make amdgpu_vm_update_funcs commit return
 void
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal <sumit.semwal@linaro.org>,
 Zihao Mu <zmu@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 kernel-dev@igalia.com
References: <20261203-amdgpu_vm_update_funcs_cleanup-v1-0-bc9e80055e41@igalia.com>
 <20261203-amdgpu_vm_update_funcs_cleanup-v1-1-bc9e80055e41@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261203-amdgpu_vm_update_funcs_cleanup-v1-1-bc9e80055e41@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0058.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:111::8) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ1PR12MB6364:EE_
X-MS-Office365-Filtering-Correlation-Id: 78beaa4a-f821-4944-bdea-08df51ec5d4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: MgKYT+Zmy1fXyEBObKxqHq8U5KVTJl64KASAmxV445NM51+RydlQT61vizOZIVGhgxOjN8MnqxWpDylDVnldifEsbiYVV4rvM8YgUvPaGpV9vq/ZxHcScXBoWsqlpSvbuqhAYynEAojlcaeCvThqIJ8lAdr0LtDGPKUe6hhtFvMKSYN2TpYMGdyoZ5OiBEjB1i+AUNIUSjVbZ4veGSv3B+in+oqASz78/DhzFziNIAxrOBSpaohV2fvQ2zgG47ZzGjjrhd/rS7SKXjg3WtxUTQJppYaV6IUxwBTYwW46i6RP5eV135fl+PTDnHNgTkss2C/jpwbF0tI6Jn+MzU7outqVgET4Jldo/2Ua4Gg33JAoAUG2gfLAPA9EflbglU3es6AqW1cYUpIf+LBQmKw+wyyfN8YqMqbKpuyq/WigH3D6P4JHYjCKS1sXdqZbieN91U8kHbJ43BlEnMFHDXCNQ+KyAHyFiaPyraVBBUkPqoLEhLITwO83OSloNjRgEvLDo26nUHzMx1RPrPszoRJ32Wqi80supcIBmRUzbGiw6GybiLCRZwCtQunrT87bfrpIbwr8LK4zeGq9L4m+VmbN6BFztoFPr9fGYMiF4CeD04mmLXMJYd1kiddpZiCpsYyxqPcm3irTydhNlvcO+Iql5XojRaqPAofGTuFgmEMK2E0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZFZtSWlJUDRiN2ljdDZGamtIUjJ5NWgxMk9HaitWMjR5MHFpZTlwdlBid0Ir?=
 =?utf-8?B?UXk3RXFkOGtnOFczTlg5WGxaUjByWHI3UHh1TVBoWG1GeGRLR3NLZGNZR2w3?=
 =?utf-8?B?NExsd1pPSFRXMDY5NUNGbWRDMEQ5aU8yeVY3dTJqVWtFaUpsL0ZxNzJsT2lP?=
 =?utf-8?B?R2NyLytZVUdEcXJRN0cyaHdNVlFCMkpQSUxsM01DUzllMUIxMGFETFZKbzEx?=
 =?utf-8?B?b2NsZDdPbFplTEd3YjFZWDNvTzNYVm1hR0pJd3ZWd3pWMzh6K0E0ckNzdk53?=
 =?utf-8?B?MzcwWUV3Z2N4bkJpcmJ6NTA4aGo4YmxNR3Z0Q0daQ2pjYW1yVFlvMXpTQzlx?=
 =?utf-8?B?YUtucVZLd1MvVEl6WWpkZEhvMmhGWDFLekpqU3NjVzVKZGVvZzE2RDd3a09u?=
 =?utf-8?B?OWJLWlJ5clFKOGZTWGEwQm8wUm5VcTRGR2EwSTg3bjc2SW1LSjdUYmlhVlRF?=
 =?utf-8?B?eW5CbWpSdUdaQUdoSUVQa3crWHd1YUd2M2FaWVladzZKeXZFU05hNUIwT3ZB?=
 =?utf-8?B?OU9wSExBbXM3dDB0R014UzNkVTVrdDhLZzdTMStiMWNCamcreTc4ak9TSWFj?=
 =?utf-8?B?SzkyeGMvSUE4R1NIem42LzJKM1VMSzhzZXhLRHA2R09ybTNmMEtqWG1VcEQx?=
 =?utf-8?B?elBmWFdrazlxVFlHZC91NURpRDd4dW1tZ3RxYk5iV2w0VWtyME9OaFdKSDdl?=
 =?utf-8?B?dFE1TVhxZE1sQklmdUJKVDYzY1RtRm5XMzArOTgrVTg2SmdONEZ6VkxzZTgr?=
 =?utf-8?B?SHh5VE5LeUxQcURKcS8vUU1NZHl5WUZUVWZjUGF4MjZFdDBhUXZHWWNKd2xl?=
 =?utf-8?B?MldoSk4zY1JKd0pQTjZ5TkE3ekZiaTNoYXRhdTQzYzNFZ1FQOHpDdjY4OXp3?=
 =?utf-8?B?Nmx2ZW5VR3Nwb2dJZGprUTNERHF5WFZXZEZKLzBjMm84aGJ0MmJKRzh1YzhE?=
 =?utf-8?B?bWZzVElaVzBRTEQ5U3ZneDJldnpIalFZZUhmc2cvRGNhaDlSZ2FlbTNWL3My?=
 =?utf-8?B?Q0dURVhmc2krd2xlazFiNWxzQnFoMnd0YjlqMVFSZE8xZTlVbFk1bkw2ZVB5?=
 =?utf-8?B?aVJpMWVaZURERjh4aVlpMyttVzB3VXV5NFV0dXEzeVZjNHNHRjNPOG9IRWdY?=
 =?utf-8?B?SDNJR1pJcmE4dTdESzZGS2dWdFpEd0x5d2RucHZoMFd2Ryt5YW5wMlZVdWlq?=
 =?utf-8?B?NGhtWkZucEdNZkFOTXJpZ1lPbFBZNldnMGlNM0piYmtJRWNZakNxRmxTaEVu?=
 =?utf-8?B?L2hoWjdzOTh6Vy9sOXRJKzZtQnhiZEpldWpMek14OUNCUlpRU0xxV1ZzLzRY?=
 =?utf-8?B?a2lmVTB4VVRpY1JxaHU1bkZmRzhub2V0UDRjbVRpZ3FpblpMcForejJxVExJ?=
 =?utf-8?B?SktZbXpnNm9CRnNyemRQZjRjUndhNENCTFNBRHBLNDRrczZ0NzYvNFE5SzVa?=
 =?utf-8?B?aHVaUE5GblF0ekUwOWl0QndWbmphM0xQZy9EMmxyd2ZDK2RiT0hNVUJoWjJi?=
 =?utf-8?B?c3VCNnJlVjd4dloxeEtmL2xRTUxKZXBRMnhWSDhFd0VMNEFpK3VWM2czR3Bv?=
 =?utf-8?B?dHhraUs3Wm1OZWFCSEVHVk5LdkFBVlovUHZjeEpkQ0FGODVNV3BJUEo2QkE4?=
 =?utf-8?B?UUpIbU5tUnkzVmhSb1hkc1hRM3ppQ1FmTjh5ejlBNUNIRUhDdDU2Z2RDN0pY?=
 =?utf-8?B?WjB4TFFmNTRIR0YxUTFEL3kxSmthOFlWSlNwUzMrM1pyUTdTRHVCUkpYanF3?=
 =?utf-8?B?SnAzdXdhWTdBUGtOemp6V0tWUG4zYUZOWEk4NFgvai82Zm9WOE1mOFlnOW5T?=
 =?utf-8?B?a2puNU9HdW9JRHB4ZWcwTW83RDdGR3d3ODh1SUE0eHhqOTZQenIyRTRnRkNO?=
 =?utf-8?B?aDBRSThmY3BZcVBKSnE5TzlpU05ZQndsVTdOdEhlZ0RvV1paeExJNWIvS2xx?=
 =?utf-8?B?dnhqZm1STHZ0TmtyWUtvU2xrVDlEaDFiTXkrTGowOUNTaGNKRVRMdDZha2JC?=
 =?utf-8?B?d2JqKzNiazhsSEJkWFJVK0FjeGNmaHZoN1I5S1lyMU5rV2JBSC9ZK3VhQnFz?=
 =?utf-8?B?NGJVMG83aGtnell4NDZQNUI0ZXVWelpZVktRL2F3YXRLajl0QmF2TkZzSmJB?=
 =?utf-8?B?aG9leVYwMmhqU2pzMXprR2xFTjB6ZEJ6RTFRVE56YU4rclpxb1VuMVp5TXRn?=
 =?utf-8?B?M1Z6WnFWSW1MMVk2SzZrL1pURWF3TXpwYzkvOFZJUGFiZmQzekZjR1hFN1NF?=
 =?utf-8?B?SDRFTTdxQUVQdjRhWDA4WmZ0a2xjRmxGdUFnazJ1d1QxY1dCZUhmcXJ2U2hq?=
 =?utf-8?B?ZGpacjhnVXFlcnNrUzVlMEZPRTF0TUtncjd3eVY4VE5BcFlYWG5yQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78beaa4a-f821-4944-bdea-08df51ec5d4b
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:52:53.1449 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8rXBPZ9yz9ULLoQj87kBRqTplv/jmmkx/8oaomSti/vdKsgkP5C8mkd7rc9bDoDR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6364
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 22:41, Thadeu Lima de Souza Cascardo wrote:
> As both SDMA and CPU implementations always return 0, they can as well
> just return void.
> 
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c          |  8 ++------
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c      |  8 +++-----
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h |  4 ++--
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c       |  2 +-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c     | 11 +++--------
>  5 files changed, 11 insertions(+), 22 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 19177ff37ac8..f8f28cd99e15 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1073,9 +1073,7 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *adev,
>  			goto error;
>  	}
>  
> -	r = vm->update_funcs->commit(&params, &vm->last_update);
> -	if (r)
> -		goto error;
> +	vm->update_funcs->commit(&params, &vm->last_update);
>  
>  	if (flush_tlb_needed)
>  		atomic64_inc(&vm->tlb_seq);
> @@ -1286,9 +1284,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  		start = tmp;
>  	}
>  
> -	r = vm->update_funcs->commit(&params, fence);
> -	if (r)
> -		goto error_free;
> +	vm->update_funcs->commit(&params, fence);
>  
>  	if (params.needs_flush) {
>  		amdgpu_vm_tlb_flush(&params, *fence, tlb_cb);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> index d03b9bbe20c7..ec715bcaa0f2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> @@ -117,8 +117,8 @@ static int amdgpu_vm_cpu_update(struct amdgpu_vm_update_params *p,
>   *
>   * Make sure that the hardware sees the page table updates.
>   */
> -static int amdgpu_vm_cpu_commit(struct amdgpu_vm_update_params *p,
> -				struct dma_fence **fence)
> +static void amdgpu_vm_cpu_commit(struct amdgpu_vm_update_params *p,
> +				 struct dma_fence **fence)
>  {
>  	struct amdgpu_device *adev = p->adev;
>  
> @@ -128,12 +128,10 @@ static int amdgpu_vm_cpu_commit(struct amdgpu_vm_update_params *p,
>  	mb();
>  	/* A reset flushed the HDP anyway, so that here can be skipped when a reset is ongoing */
>  	if (!down_read_trylock(&adev->reset_domain->sem))
> -		return 0;
> +		return;
>  
>  	amdgpu_device_flush_hdp(adev, NULL);
>  	up_read(&adev->reset_domain->sem);
> -
> -	return 0;
>  }
>  
>  const struct amdgpu_vm_update_funcs amdgpu_vm_cpu_funcs = {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> index 8ebb0b033291..0b7cc3a1701e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> @@ -111,8 +111,8 @@ struct amdgpu_vm_update_funcs {
>  	int (*update)(struct amdgpu_vm_update_params *p,
>  		      struct amdgpu_bo_vm *bo, uint64_t pe, uint64_t addr,
>  		      unsigned count, uint32_t incr, uint64_t flags);
> -	int (*commit)(struct amdgpu_vm_update_params *p,
> -		      struct dma_fence **fence);
> +	void (*commit)(struct amdgpu_vm_update_params *p,
> +		       struct dma_fence **fence);
>  };
>  
>  int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index 8f1e0bc7d65a..0eed53863604 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -431,7 +431,7 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>  	if (r)
>  		goto exit;
>  
> -	r = vm->update_funcs->commit(&params, &vm->last_update);
> +	vm->update_funcs->commit(&params, &vm->last_update);
>  exit:
>  	drm_dev_exit(idx);
>  	return r;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> index d3a5e8487419..9b417bf3ea88 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> @@ -101,11 +101,9 @@ static int amdgpu_vm_sdma_prepare(struct amdgpu_vm_update_params *p,
>   * @p: see amdgpu_vm_update_params definition
>   * @fence: resulting fence
>   *
> - * Returns:
> - * Negativ errno, 0 for success.
>   */
> -static int amdgpu_vm_sdma_commit(struct amdgpu_vm_update_params *p,
> -				 struct dma_fence **fence)
> +static void amdgpu_vm_sdma_commit(struct amdgpu_vm_update_params *p,
> +				  struct dma_fence **fence)
>  {
>  	struct amdgpu_ib *ib = p->job->ibs;
>  	struct amdgpu_ring *ring;
> @@ -143,7 +141,6 @@ static int amdgpu_vm_sdma_commit(struct amdgpu_vm_update_params *p,
>  		swap(*fence, f);
>  	}
>  	dma_fence_put(f);
> -	return 0;
>  }
>  
>  /**
> @@ -246,9 +243,7 @@ static int amdgpu_vm_sdma_update(struct amdgpu_vm_update_params *p,
>  		ndw -= p->job->ibs->length_dw;
>  
>  		if (ndw < 32) {
> -			r = amdgpu_vm_sdma_commit(p, NULL);
> -			if (r)
> -				return r;
> +			amdgpu_vm_sdma_commit(p, NULL);
>  
>  			r = amdgpu_vm_sdma_alloc_job(p, count,
>  						     AMDGPU_KERNEL_JOB_ID_VM_UPDATE);
> 

