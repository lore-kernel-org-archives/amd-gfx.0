Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B662606A32A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FNoN1HKu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BB4910E846;
	Tue,  1 Dec 2026 06:15:25 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013015.outbound.protection.outlook.com
 [40.93.196.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADE7110E846
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 06:15:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UauNL7oUqNvDOp6tzLB30aGWynJOM6IZzJN0bFaDWKBwRABhAYpdHwUSUxOD+xB7h/YZmf8CdURwSke1puCPvozed08/becvrq9N0VS+WrSY1oNbCEphWRQN9PqkI1wpAfQ+tgZoMGLIAughjEvlGSvnaVzni3f7pmQhDv+1NDWsGFFpMz8So1jI5Pac6i+C6VRyNm5TgN9oYEz0/5ja+dW3ewlbYXojsLSeogAh8CRtEYjVQViph4UzKtf/szP8Pn2ppkcGajpxlAl6co1j5CkQMKY8l1POfz7cjjzIXljWGnCUYFNXQRIfi6HkwzgLqc1tbYiE6FzeqlUDNlkF9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t7Pk9p/hhrvOY7neYRws3VP18dVaCIt+xlbKASwPxuU=;
 b=QWP24dap/WCzO9B0UgC47IKMh/JQEpW3skA41A2B+9UwsQY1oCa5rXPxTdaT1e3ddqcuFXWq7111czG0OredSkPf+0ilkY/7UENChVncpJuOD3uV9vdtHTcmvDQuK1dvmK88lwG96qSIYg/g6nTUti/+n+JrBE5MWq242939zSBJL+G1fe4ilcjY6k2gMyQvnK73IHEbxdbxdGt/YRdwtoA9+7pQJS3cwp1kHytHv0B4VhPWLJZoVMlYNx2t2NeS/zkHampfRqRVZcahtIAzNB20srh5NVElV26Rbp2qjMD38bjmOYemiBk8+N49SFpbTnasX4NxjLXkFH2ImVMgAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t7Pk9p/hhrvOY7neYRws3VP18dVaCIt+xlbKASwPxuU=;
 b=FNoN1HKuXjX4QlVGzvsL1XA8lXjUxzY5l2cEsxgCmQ6UnrPZOCq0hzBXuc+/onOB3l3qymQ8yBO7aJwp2lS+l+V7Tvpg9Xe0VCpE3Zit/1QU11a8o3tezPAEBU+5jO0qnpAyrhO2RB7ze5OCXjtDo3PdcIGeNKmZRTndizN0xEU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN6PR12MB8471.namprd12.prod.outlook.com (2603:10b6:208:473::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 06:15:14 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:15:13 +0000
Message-ID: <12571ff5-f74c-4b83-b7f8-b587200d7861@amd.com>
Date: Tue, 1 Dec 2026 14:15:05 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/9] drm/amdgpu: rework eviction lock handling into
 critical section v3
To: christian.koenig@amd.com
Cc: Huang Rui <Ray.Huang@amd.com>, amd-gfx@lists.freedesktop.org,
 natalie.vock@gmx.de, Alexander.Deucher@amd.com, Felix.Kuehling@amd.com,
 Philip.Yang@amd.com, timur.kristof@gmail.com, cascardo@igalia.com,
 tvrtko.ursulin@igalia.com
References: <20260928151041.1857-1-christian.koenig@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20260928151041.1857-1-christian.koenig@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0037.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::16) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN6PR12MB8471:EE_
X-MS-Office365-Filtering-Correlation-Id: a976e618-a62c-427c-2a2c-08df4f7275f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|261022105027099003|261022075727099003|261102123227099003|56012099006|11063799006|10067099003|261026140227099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261021123027099003|261028144727099003|261021121427099003|18002099003|261009223027099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: wwLqdcbZVGgV/AlCib5QA28N57Egfi5YPUy4dMc6cLRhCooLpcZRFfAsayGTslisj0aRF/zeFInZXe8UhORWwCTXAseRxlfy2nZGZKf5IWOl++yuRAxx4uCZkUb4E5AMXEmGAsK533yga+SfC7x3P1+gt7zN+8g3p2NMg+9yLQSWYYMIHb/XwP7KcCE9QiqDzx03WEzF5VhQ5Efh8/AUNXNMXWe7UOdI9M93dmeJgkHvWrrBwdSZslo03gMaWDP8FqRYDq36cEaCHQh+RO10ONBOIZjwA13IdWqa9eKK+mXDZ2FygszBLopcrkqqbf21bkKr1lDV35ZhbmRCqqjVdvrgKcNih3myShGyxbVlajNzcWWOyurRdXgr/6venueSAiC2daFfu3fjcY+ehY5VyiwmEbGrTq7dNpiJkOcae86gpf7GiX7KwlHYOdkXRh6El55+JpahZF3lzua6FLj2o7hcroC44jkumiULXGE0jhXaWwL704CkJPJUx0jSCEvMbE211zIfJozI2oD+GWVKJmPrxakDuoxkHn1BGQsU3IHem6bB34q1MaN74frrANTHBsjcI2WfZL73Y+eluCMV+5uGxcVw/KnEQh1QfCNLrhZZqrTOFqji+tMfPysGTq+jqNfrQd/LxN37PcPdt2BCoA9T1mzM8GCWifn4nefHnEw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261022105027099003)(261022075727099003)(261102123227099003)(56012099006)(11063799006)(10067099003)(261026140227099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261021123027099003)(261028144727099003)(261021121427099003)(18002099003)(261009223027099003)(22082099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RS9uR3pjbEVnZFFwWkhvMGt5R2h5enNodnF0WFhmUCtzbGxPN042dTlGdS9L?=
 =?utf-8?B?OCswbFh2b0tFcHpmd2lacW5ZZmUrUmRJWXZxb2RmbzRnMlpVL3BrK0dCMVRr?=
 =?utf-8?B?Y0tJcEhoUnJlTGJMR01BU1lWcjNDWmZZUm5vb1o4aWk1U2d2SEdEdzYvUEgw?=
 =?utf-8?B?b0FSemxmdnRreDlIMEg2VGxFYjJVYUM2OGFuekg5NmRsRitEb09IM3drYU5u?=
 =?utf-8?B?b3RkOTFvN3JVSkVES1VhRFY4L2hFSjNUVks3R3ZxSENvSkl1dlBPbW9NeTk2?=
 =?utf-8?B?cWJCeEUyOTR1S3VVM21iOUFNSUtCb3E5K1FobjZTc20vUDhKRWRENm1YRHFZ?=
 =?utf-8?B?a0Y3enB5WU9FTGtvNjY1UnBqaVVkbnRZLzkyNHBVNkpoVW5zQWVzUk5sSVky?=
 =?utf-8?B?V1VFK3drWm9EZFlVei92QkJiVXNITFdtblpYcTBWbHdtRWloaFU1K0FoWTJI?=
 =?utf-8?B?bmUwOGI3bkR0OU0rWUtENnllbC9JaFgyMWo1Q2UrZk1mU084bGhWbEcvNGs0?=
 =?utf-8?B?V2VHbXVGaW1oUzJ6YU9YMmVYdTBBNDRyVzNxMWR6ZlZkZDRzSWx6S0NySEpQ?=
 =?utf-8?B?L09KM3JnV0c1N2k3RlJaYmczdjRuL0NiczRXeUVzR3hzQWQxNmlnUEtOY28v?=
 =?utf-8?B?VVV6TmYzVVliWHZOZk9GVHlWdzZZNHg5aU9wbCtaWEZidUFsSTZUclJ0S3Uv?=
 =?utf-8?B?OGt1aUNNQ0NVT3lBRXdkdXExcGZRNnNZQStuVzZ2SmtBWHExMnNEb0poRHU4?=
 =?utf-8?B?QmRsTC9jVWVsYmkwekdXUHhWU016RGtpUnlScjNDMTkybysrMEJnbS94MGJC?=
 =?utf-8?B?QTBjYTdja1RYMW1rQitla2dJdzREQS9rekNwV1R4WnFlaXFDZ1hxdUZ2MlF6?=
 =?utf-8?B?RHdSZGV4TDQrOGh3NDNzSlRnMXFXdUlJMjJUdDA3TW0xK3FBV0JKNlJUbXBJ?=
 =?utf-8?B?dEx2MzN6TkpZUy9lS05taDREZUdzKzVFc2FzaDNBZFNGbkRGSUNZclh3aSty?=
 =?utf-8?B?NStmb3lHalhjWjFXNGtyNTl2TTN3QXBROUpvcHNDaDBsb2dzNzZLditLZWNL?=
 =?utf-8?B?a1dib0Q3bnV3TWUwZjdDR2loekhMcjBWQXcxeU00eEZNNkIyWTBpTE1yeDRk?=
 =?utf-8?B?ZVNiaCsxbm9ubjZNMEh4dDUrSVFuRXN5dWQyMmRzaUpVNm9McXNsYVQ2TFdv?=
 =?utf-8?B?dzJMT044eGpXR1ZlWnUvb0dTT0RJN3FTR09oR3JrRWo0SThmZDlWdUNNdWt2?=
 =?utf-8?B?RWpJeWtkQUhsd2prcEdVU0xDdEEzR3BNT2dxd0VoSE90S0xqY1k3VTZRSDR1?=
 =?utf-8?B?VlRzdWgvZm93NkpEMHdlV21talIzYTdxZWhLR3QvTHc4cjh1MlBjOGZZdjNS?=
 =?utf-8?B?NXF4TzRsUGJQQldkUE1MMTA3SGhvdkF6RXJ5WWJ5MUpFYXZPc1RIVFZ4Sk5O?=
 =?utf-8?B?UkZISng3M3QzSk5aaUxIOHhPS1ZsSnRjUnRHc25PaU9OTkM3ZkpjbGdjenoz?=
 =?utf-8?B?VGlUOC9zMzZ2bFlJd0taRUwwU3Z2OFVIa21KQS8zUjlZQi9lQkRvTTR0QlY3?=
 =?utf-8?B?eFhtZUk0S0h3dmhSVTF2UXQzaFh6bWRzdktlOFpwRUZpMVZMaS9MdUVJQ2Zv?=
 =?utf-8?B?ZzBiOUpCeTJsVlVlb3NSQnlGZjJ5N3VseTVDK2JVYVM1VytFT01ReUsxdThu?=
 =?utf-8?B?NWR4cVBQUlRCaWtiZklLSkZDQ1owSUhJcGx1YVh3NWg1b3AwL0YzUCtDdHoy?=
 =?utf-8?B?RUU2dlRxNXJjSlNNYVcxd0ZLWU9zUkFHYkVqeUdtUzZwNkFGTGFSOU1ZR3lU?=
 =?utf-8?B?MXV4Y2IzOEZrNVBrRTZKVUg0R2dGcTVndUpuVzZPTktxck9reFQ0VjBiV0Jz?=
 =?utf-8?B?a1NYQm9la0crdHVnKy9DZXFRWnRWb0JGUitLenZyNWNNR0o3TWlaMTFPazlQ?=
 =?utf-8?B?TEh3YzdMdUt2cTVzakxXL1BSRjNTcXZNRlZqaEVqcXJVczRPUFhEQzBFYXcr?=
 =?utf-8?B?T3Y2WFV2ZjVQbHM3clcyazlwbEJWRmcwY2h1Q01Ecm0zYThKeEJSR2g3WlZx?=
 =?utf-8?B?dGNCK1lOV1hMd1ozMXM4MDNXRWZ0UVdIQ0d1L1FlSDJoMlBYTGpKWmpQWm52?=
 =?utf-8?B?VEp5aVc2K2ZQb1c3UmVPQ1Z3elNiRDFkQTRyaDZHYlpWa0JHNmc2dlRxM2U4?=
 =?utf-8?B?cTh4ZFhoeENBbW96WEI3RU5GTzVrUjNMbUJjbFdNSmQ2emQzci9IZ3F1NXlz?=
 =?utf-8?B?dFJ4bjNSaGMvczFNMFBRR3oveWhaZk1Oc0FlNkkxemhPT0lyNFIzOXg3WWxq?=
 =?utf-8?B?aW1mdVJiZVE1bEpvR3FDWFdOczRuWklDZnRMVE1PZGJXTThzYmJQQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a976e618-a62c-427c-2a2c-08df4f7275f8
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:15:13.6776 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +jY3WQgY+soqOpRszO0ZckvtG/3pur6fGfxtME+xlsaLt96IMAaT7M6dppV8avX0FgFszWSyGd7eSTn4OvjK4g==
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
> Taking the eviction lock is actually just one step which we need to do
> in the critical section handling.
> 
> Rename the functions to reflect that, use the update parameters instead of the
> vm to save the GFP flags.
> 
> v2: rebased and reordered
> v3: fix rebase artefact, fix error handling in amdgpu_vm_pt_alloc
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> Reviewed-by: Natalie Vock <nat@pixelcluster.dev>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |  8 ++--
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h        |  1 -
>   .../gpu/drm/amd/amdgpu/amdgpu_vm_internal.h   | 43 ++++++++++++++-----
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c     | 40 ++++++++---------
>   4 files changed, 54 insertions(+), 38 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 29a66e39f3d60..7b9494375649f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -1170,11 +1170,9 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	params.override_pte = allow_override && adev->gmc.override_pte;
>   	INIT_LIST_HEAD(&params.tlb_flush_waitlist);
>   
> -	amdgpu_vm_eviction_lock(vm);
> -	if (vm->evicting) {
> -		r = -EBUSY;
> +	r = amdgpu_vm_begin_critical(&params);
> +	if (r)
>   		goto error_free;
> -	}
>   
>   	if (!unlocked && !dma_fence_is_signaled(vm->last_unlocked)) {
>   		struct dma_fence *tmp = dma_fence_get_stub();
> @@ -1258,7 +1256,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   
>   error_free:
>   	kfree(tlb_cb);
> -	amdgpu_vm_eviction_unlock(vm);
> +	amdgpu_vm_end_critical(&params);
>   	drm_dev_exit(idx);
>   	return r;
>   }
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> index 0f6634b749746..98cdd7e3475fb 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
> @@ -289,7 +289,6 @@ struct amdgpu_vm {
>   	 */
>   	struct mutex		eviction_lock;
>   	bool			evicting;
> -	unsigned int		saved_flags;
>   
>   	/* Memory statistics for this vm, protected by stats_lock */
>   	spinlock_t		stats_lock;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> index ca86eaac75235..8ebb0b033291e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> @@ -51,7 +51,7 @@ struct amdgpu_vm_update_params {
>   	struct amdgpu_device *adev;
>   
>   	/**
> -	 * @vm: optional amdgpu_vm we do this update for
> +	 * @vm: amdgpu_vm we do this update for
>   	 */
>   	struct amdgpu_vm *vm;
>   
> @@ -93,6 +93,11 @@ struct amdgpu_vm_update_params {
>   	 */
>   	bool override_pte;
>   
> +	/**
> +	 * @saved_flags: Saved flags for GFP reduction.
> +	 */
> +	unsigned int saved_flags;
> +
>   	/**
>   	 * @tlb_flush_waitlist: temporary storage for BOs until tlb_flush
>   	 */
> @@ -126,21 +131,37 @@ void amdgpu_vm_pt_free_list(struct amdgpu_device *adev,
>   			    struct amdgpu_vm_update_params *params);
>   int amdgpu_vm_pt_map_tables(struct amdgpu_device *adev, struct amdgpu_vm *vm);
>   
> -/*
> - * vm eviction_lock can be taken in MMU notifiers. Make sure no reclaim-FS
> - * happens while holding this lock anywhere to prevent deadlocks when
> - * an MMU notifier runs in reclaim-FS context.
> +/**
> + * amdgpu_vm_begin_critical - start the critical section of the update
> + * @p: The update parameters
> + *
> + * Serialize all updates, check parameters and make sure that memory allocations
> + * don't enter the reclaim path so that we don't deadlock with MMU notifiers.
> + *
> + * Returns:
> + *
> + * 0 on success or a negative error code on failure.
> + * Even on error amdgpu_vm_end_critical() must still be called to clean up!
>    */
> -static inline void amdgpu_vm_eviction_lock(struct amdgpu_vm *vm)
> +static inline int amdgpu_vm_begin_critical(struct amdgpu_vm_update_params *p)
>   {
> -	mutex_lock(&vm->eviction_lock);
> -	vm->saved_flags = memalloc_noreclaim_save();
> +	mutex_lock(&p->vm->eviction_lock);
> +	p->saved_flags = memalloc_noreclaim_save();
> +	if (p->vm->evicting)
> +		return -EBUSY;
> +	return 0;
>   }
>   
> -static inline void amdgpu_vm_eviction_unlock(struct amdgpu_vm *vm)
> +/**
> + * amdgpu_vm_end_critical - end the critical section of the update
> + * @p: The update parameters
> + *
> + * Restore the GFP flags and drop the lock.
> + */
> +static inline void amdgpu_vm_end_critical(struct amdgpu_vm_update_params *p)
>   {
> -	memalloc_noreclaim_restore(vm->saved_flags);
> -	mutex_unlock(&vm->eviction_lock);
> +	memalloc_noreclaim_restore(p->saved_flags);
> +	mutex_unlock(&p->vm->eviction_lock);
>   }
>   
>   #endif
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index 1cdf2b854f261..c03327f1242d3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -505,52 +505,51 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   /**
>    * amdgpu_vm_pt_alloc - Allocate a specific page table
>    *
> - * @adev: amdgpu_device pointer
> - * @vm: VM to allocate page tables for
> + * @p: see amdgpu_vm_update_params definition
>    * @cursor: Which page table to allocate
> - * @immediate: use an immediate update
>    *
>    * Make sure a specific page table or directory is allocated.
>    *
>    * Returns:
> - * 1 if page table needed to be allocated, 0 if page table was already
> - * allocated, negative errno if an error occurred.
> + *
> + * 0 on success or a negative error code on failure.
>    */
> -static int amdgpu_vm_pt_alloc(struct amdgpu_device *adev,
> -			      struct amdgpu_vm *vm,
> -			      struct amdgpu_vm_pt_cursor *cursor,
> -			      bool immediate)
> +static int amdgpu_vm_pt_alloc(struct amdgpu_vm_update_params *p,
> +			      struct amdgpu_vm_pt_cursor *cursor)
>   {
>   	struct amdgpu_vm_bo_base *entry = cursor->entry;
>   	struct amdgpu_bo *pt_bo;
>   	struct amdgpu_bo_vm *pt;
> -	int r;
> +	int r, r2;
>   
>   	if (entry->bo)
>   		return 0;
>   
> -	amdgpu_vm_eviction_unlock(vm);
> -	r = amdgpu_vm_pt_create(adev, vm, cursor->level, immediate, &pt,
> -				vm->root.bo->xcp_id);
> -	amdgpu_vm_eviction_lock(vm);
> +	amdgpu_vm_end_critical(p);
> +	r = amdgpu_vm_pt_create(p->adev, p->vm, cursor->level, p->immediate,
> +				&pt, p->vm->root.bo->xcp_id);
> +	r2 = amdgpu_vm_begin_critical(p);
>   	if (r)
>   		return r;
> +	if (r2)
> +		goto error_free_pt;
>   
>   	/* Keep a reference to the root directory to avoid
>   	 * freeing them up in the wrong order.
>   	 */
>   	pt_bo = &pt->bo;
>   	pt_bo->parent = amdgpu_bo_ref(cursor->parent->bo);
> -	amdgpu_vm_bo_base_init(entry, vm, pt_bo);
> -	r = amdgpu_vm_pt_clear(adev, vm, pt, immediate);
> +	amdgpu_vm_bo_base_init(entry, p->vm, pt_bo);
> +	r = amdgpu_vm_pt_clear(p->adev, p->vm, pt, p->immediate);
>   	if (r)
> -		goto error_free_pt;
> +		goto error_unpin;
>   
>   	return 0;
>   
> -error_free_pt:
> -	if (vm->is_npa)
> +error_unpin:
> +	if (p->vm->is_npa)
>   		amdgpu_bo_unpin(pt_bo);
> +error_free_pt:
>   	amdgpu_bo_unref(&pt_bo);
>   	return r;
>   }
> @@ -838,8 +837,7 @@ int amdgpu_vm_ptes_update(struct amdgpu_vm_update_params *params,
>   			/* make sure that the page tables covering the
>   			 * address range are actually allocated
>   			 */
> -			r = amdgpu_vm_pt_alloc(params->adev, params->vm,
> -					       &cursor, params->immediate);
> +			r = amdgpu_vm_pt_alloc(params, &cursor);
>   			if (r)
>   				return r;
>   		}


Tested with amdgpu DRM SVM, HIP test 99% passed.

Tested-by: Honglei Huang <honghuan@amd.com>




