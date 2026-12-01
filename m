Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEE4606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bbi7j+LM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D579F10E93E;
	Tue,  1 Dec 2026 06:15:52 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013037.outbound.protection.outlook.com
 [40.93.196.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A90210E93E
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 06:15:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r9wlSG3s6A6whSlBhE+jgVzSeIqMmET56BvbrN9tNEMNSuo43r0oAz/agD9Tep96qzlY1bWtjmQS8Fj1nEJvEsyH62DSFQGS5MxDiupeUV86CXkev3tzz/h1PDVRtWUogdjAG9FLFiNkgWvr3J/76t5is7lzdVND1WKu1lE+TmIAEyxq4kt5AwnVig3UIdTh2DhtueFLefDvdeSvYuZ3cpB8iOa/Wl7R83ocplBcK8lcev2iueZs66ZghRKr2z9FRwkEXQv5hGoc41w41DLyCmwCF8CUNNqQ4AIeXm0AJNJd/qnDMx7rkeixWQP11YZWA5vYcQ4/9j5NBUMo85HGVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pPUdcUd279HCce4dLBQP2XutHMQU3O5NuiougpD7z90=;
 b=Cee2gnGhB1C4mx5Z0P87infUhP60e/wa4EjCNX3afzdReROXGcqR1BnpwWjoN8Wmj9ExdWLXfIZGXLKJzw6U9EpNvNk7hHgXl/ATdJbS8/SY3B95yFEC1CH169Sz+SLCzeBbZiPzRBe2ETupZJFWM/B3rVaFrYIuekQJcIbiAHE+z1fNfdPPsyKysqK+cILbG0jcFmRJJw+tZ6a1wPfxSTmFjIUHzVfCD08Qs4v9aZuS/0CxSnPBSTOpUobIDiTknL0FGaEOvIcWgEHF/wjsd+bZPr8MFksumefqnYbtHhrL/mDOPihOOgexKVFvHOBX4HnjhqR4eQue2hVrQU7Wfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pPUdcUd279HCce4dLBQP2XutHMQU3O5NuiougpD7z90=;
 b=bbi7j+LMM6htD2OZFlL1QHQ3ybjIt1Zyf0KBIAX1o5Sj6sxRyNxELNoKM81p0MudiEsoXEHgHXAahTQzF7Ok0yz9xSwYkR/cpDGKVGOI4hZxAvXxb9ivZB4k2a3r+E6OzXTUnEqC5g9tURLPCzBpiGy4txwgU3E9xZ7BHFP64mo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by MN6PR12MB8471.namprd12.prod.outlook.com (2603:10b6:208:473::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 06:15:42 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:15:42 +0000
Message-ID: <e0b64713-dcc4-4786-b494-380dde2eb7fc@amd.com>
Date: Tue, 1 Dec 2026 14:15:34 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/9] drm/amdgpu: fix cleared PDE/PTE flag generation
To: christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org, natalie.vock@gmx.de,
 Alexander.Deucher@amd.com, Felix.Kuehling@amd.com, Philip.Yang@amd.com,
 timur.kristof@gmail.com, cascardo@igalia.com, tvrtko.ursulin@igalia.com
References: <20260928151041.1857-1-christian.koenig@amd.com>
 <20260928151041.1857-2-christian.koenig@amd.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <20260928151041.1857-2-christian.koenig@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0034.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::14) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|MN6PR12MB8471:EE_
X-MS-Office365-Filtering-Correlation-Id: 80c8fded-a7db-451a-4e49-08df4f728754
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|261102123227099003|56012099006|11063799006|10067099003|261021123027099003|261021121427099003|18002099003|261009223027099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: QyxngLeYMTJmRItWVl/bclSBIohkjzYPf9jiZqsYiLqOiM/+Ye9B/YuFQbtq3FvpCqrnVrZ8TUI5wsiXBvB5/Ay3S/OKNH/pSMFb5Icj+Ztyq0+ZoRwIsnB1x62cCDUOlgLjr8D+AEFh9fhnQJmEyMhpQsYHcRfOgjFd4JPZw6vyZvRQsZvXgC/IqGKtXFKllZ7K11I/ocIposZ79l2ssBKcac31LxHIX0D+CDH23fQq3LmtN2ILi3ENBE2htLKF2bAbnmgmzlbkn/q/VDJkgmxk9KMYaJrynGVuXkQPZUkuGm9b5gTi5uZUjJbJDNyxVXruZIe9DFPxoaa75gwo1zxGKrGJfkSg2KJTvxHePGPU0BfJj/MJdyv3/zqJbc93MZE2tGL3H+URoObRCXGwOxF52LmK6iuMYH24FngJEyUSis4TJL7UDJenE1WHTnuKtuB1MosoIK4Znol+QzFbAISVjBVbAahiSuLCX4iyff73ygPPzclvGwINqCHqRR6xzCEuuBisEk/JwXqbJFYfHVvn/ByayNeTGGzoAXhaZsfrB2J4mdg7hnCOJ0MmM86jcGzIQfiCeI96CNcaAA1BGNBj7W+E6EkRQG0EirBoRWG8An/CthcS0aM4ySUwwVl0BtpnVUl3n2c1TIxO1R2QJkq5x/T40YhcRuTZoxu08rY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261102123227099003)(56012099006)(11063799006)(10067099003)(261021123027099003)(261021121427099003)(18002099003)(261009223027099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a3JNeDF4WWxhdnNEU1FGSy9vN3l3V1h3b3hNOXpCL0VLRHZlK2c2UlQ2UDk5?=
 =?utf-8?B?OXd3R0FPeUNpemZDQ05JVmRJb1FnTUY2UU1ueHlpRHFpSmg4c1RZM0hMbkJG?=
 =?utf-8?B?WDFpelFpT1E3NEtnOGJrODFLOHp6dVE1WDVzcE4vcFh4OXNaT29OQm5leFlv?=
 =?utf-8?B?Y1lyL25yeDUzSytNbDY2Rm1sQ3VhazZlLzJRcWFya3pZZVlYbkNjZTdDNU5H?=
 =?utf-8?B?MlFnNFg3THNNODdzWG80UXFyZ0FEeHMrZG9mNXhvdWlYb2c1ZFFRTlpZVVlp?=
 =?utf-8?B?NVNWZU1WbzIzTnpjZVB0TTJ3b2FyT0hrUDBMdDJwaG5yM3BiZVl0ZTB3NXFF?=
 =?utf-8?B?V2ZERVpsZnhsZURIWFAvVnorZ0lnMThBRU8vUTB6cXJpNE9henZvQjl3MTll?=
 =?utf-8?B?R3N3SlFCSjluK0t3MllBTC8vV0l1bksvblVNdU1pWFZDYnNUOGRscU9HbTNz?=
 =?utf-8?B?ZlB3YTF5aWpULzdycHg2aUJzaWdMU25QeVFKek4wWXhuVlFoakdqdGozTDlV?=
 =?utf-8?B?R1QxaW1EZ1lRdkdkYjlGdWxlL3VDYSs3K1V3K1VvQS8vbVd3YjRFQU9Qb3Ji?=
 =?utf-8?B?K25nNFZNV3V2WjZaSDNnYzFwNldTUlM1QjZ4azFWcVZLdnovMHM0R1lkOU9i?=
 =?utf-8?B?dFAvMGRtNUpFc1M1OFhZeEJZMVhrZDZuM3Z6Z0d6eUtnNFFURmJEVjkrcUlF?=
 =?utf-8?B?MkZERkI0NE1Qa3dBUzhpVnl4RVpjQnNvaWtnd3VWUjI1WFF5TFBCUkZpYk41?=
 =?utf-8?B?blRsZHA5enNzS3FyZkNHQWJCRWVuaVU2bkU1VDVzUEVwNVpMZWdiZ0N5dlNn?=
 =?utf-8?B?QTJ1UlJMeXJOZ1NoZDZCSzIwSDc0SnNoa2lQQTMxT2lNNTYyb1dhUURWcDhX?=
 =?utf-8?B?YUlia3F4enRPbWMyUzZwNDRPOGF2SlljR3BoU2tyWnZNa1JsK0ZjUWN5akNW?=
 =?utf-8?B?eHRmZGprV3NIekJ5aysyVnhKTnRjUmwyRjNuZlA3VkNkR0NRRFIvY2FPNXYv?=
 =?utf-8?B?TElvRjFRclF5TDA3VUc0QTJKVEJtQmJ3dmlVaTNQNDl6RXBUSmNWNFk2NjYx?=
 =?utf-8?B?T3k2SEN0ZHZ6M2hPVjRETkZoUThhRDdNQkI5aDJoM2oyZ0paTzJmeUV2ejZO?=
 =?utf-8?B?cDZiWjFqYURzbXhEeTdTdGs2Z0RsSWhqS2d4dStrS2hnanZZclNnUWlpU0dJ?=
 =?utf-8?B?QmxEQ0xWaVZDMGlmcnB0M29XUHRxVUQ3V3pBb2lUNGNESzhBWnJCV0x1R0tD?=
 =?utf-8?B?N0Mra3FiWVNBajZqWnJ0RHdjM3RpR25Tb1N2QjZBcTEzaTBPSVdiVU9kdVMv?=
 =?utf-8?B?azl0VVZVSVpOdE16TVVtditETWtMaWRQbXN4Zk5qQUlXSkhBbVUxZVhpOEhp?=
 =?utf-8?B?Y2J1YnVSbFhPRFBVbjgvVVM2Y3E3Vy9sZVVNTlRCait3YW9WZk9ZSkNLcS9r?=
 =?utf-8?B?ZWhmK25HeWZkbzFGVkkvanEzQm82cDZ3NmVwQzh6Q0pRcDhqdzNnNjRJL0I4?=
 =?utf-8?B?UjhBMEovWVcxWXZsMTRoNVNKankwUjZBRmpoemJTMjFvcWl1Z0dxMG5YWFNz?=
 =?utf-8?B?cWx0WFJNRm40N3d4VmJvSkh4Mkt3K0RJYXdBTFd4UFJoMVVvRXV4Yjd4bmt6?=
 =?utf-8?B?T1VxYXFrd09UTk40ZDNGWU8rcEJNV1cxcU5CNU9qcEJlS1BsbTZSMnFINXJp?=
 =?utf-8?B?d0RENEdHODNtODNEVi96MG1Hbm9xRzA4bW9YSjE0N0JoVzhyWm1WZXJQd3E0?=
 =?utf-8?B?VEorWXpiNVliWndTdE1tU3lOYTJ1NWpKREg3VmZDa1h0WXpNNFpzMFBVUWtX?=
 =?utf-8?B?eHJnaW9NZlFHTVBNeGhlZ1hOYjBBSkpoQ3l2WDJVeXBxQU5VS0l6d3k0ZEV6?=
 =?utf-8?B?U1pxdnk5ckJPakwyQjhwdEhFbTRteE9qMTZYRW9LZVZ2SFVLWXloWlE1K01s?=
 =?utf-8?B?VEsxbzFGSzU3M1V4bThib0xpVXRZS2E1MGx5bXhraUU1cGpkSkNxYnh0OUxV?=
 =?utf-8?B?bi9mMGxSSFFoOW1rbDBwUlVMZTBzVWtsZGdDdXZhWmZqWXdmYy9jRlpNM0dN?=
 =?utf-8?B?dkVoSFRValVFVkc5WHFLNEl2OW1KbWdnRkFVODZTTHFpTXdieXYvak9rbjRR?=
 =?utf-8?B?ZVptc0xPWWEwMjVldHlYTzZtOTNrY25aTVdlanUrZ0t3Z1ZTSWRpUmZxalRl?=
 =?utf-8?B?TTZYaHUrU09iZGRjR01neEpGVmkyd3lMdkRhUFZoRzBWck8xRUlFb2E4SHQ2?=
 =?utf-8?B?Yy9ZRG9EVkVDdWkvcnlIUXQ3L0hEM0dRUEJnMDVycEl5QThUN0hTV1lRT1pq?=
 =?utf-8?B?aG9pYzFhRWRzTTJrYk9KclZseDVyZXJmekhNYk5pVmZtTVplVmM2dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80c8fded-a7db-451a-4e49-08df4f728754
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:15:42.7914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rXX4O9wUR8Y7UIOFVM+Ehgv8/KBYEFgJcZ0mI/kJFm0TeKhGS2oKNeDOTbtgzN7GPlgSTLew1hMM2l62iKDLLQ==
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
> That was broken since adding the NPA support.
> 
> Signed-off-by: Christian König <christian.koenig@amd.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c | 64 ++++++++++++-----------
>   1 file changed, 33 insertions(+), 31 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> index c03327f1242d3..e8f441e018839 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> @@ -346,6 +346,33 @@ static void amdgpu_vm_pt_next_dfs(struct amdgpu_device *adev,
>   	     amdgpu_vm_pt_continue_dfs((start), (entry));			\
>   	     (entry) = (cursor).entry, amdgpu_vm_pt_next_dfs((adev), &(cursor)))
>   
> +/* Return the flags used for cleared PDEs/PTES */
> +static uint64_t amdgpu_vm_pt_clear_flags(struct amdgpu_device *adev,
> +					struct amdgpu_vm *vm,
> +					unsigned int level)
> +{
> +	uint64_t flags;
> +
> +	if (adev->asic_type < CHIP_VEGA10)
> +		return 0;
> +
> +	if (level != AMDGPU_VM_PTB) {
> +		uint64_t value = 0;
> +
> +		flags = AMDGPU_PDE_PTE_FLAG(adev);
> +		if (vm->is_npa)
> +			flags |= adev->gmc.noretry_flags;
> +		amdgpu_gmc_get_vm_pde(adev, level, &value, &flags);
> +	} else if (vm->is_npa) {
> +		flags = adev->gmc.noretry_flags;
> +	} else {
> +		/* Workaround for fault priority problem on GMC9 */
> +		flags = AMDGPU_PTE_EXECUTABLE | adev->gmc.init_pte_flags;
> +	}
> +
> +	return flags;
> +}
> +
>   /**
>    * amdgpu_vm_pt_clear - initially clear the PDs/PTs
>    *
> @@ -366,10 +393,9 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	struct ttm_operation_ctx ctx = { true, false };
>   	struct amdgpu_vm_update_params params;
>   	struct amdgpu_bo *ancestor = &vmbo->bo;
> -	unsigned int entries;
>   	struct amdgpu_bo *bo = &vmbo->bo;
> -	uint64_t value = 0, flags = 0;
> -	uint64_t addr;
> +	unsigned int entries;
> +	uint64_t flags;
>   	int r, idx;
>   
>   	/* Figure out our place in the hierarchy */
> @@ -404,26 +430,8 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *vm,
>   	if (r)
>   		goto exit;
>   
> -	addr = 0;
> -
> -	if (adev->asic_type >= CHIP_VEGA10) {
> -		if (level != AMDGPU_VM_PTB) {
> -			if (vm->is_npa)
> -				flags = adev->gmc.noretry_flags;
> -			/* Handle leaf PDEs as PTEs */
> -			flags |= AMDGPU_PDE_PTE_FLAG(adev);
> -			amdgpu_gmc_get_vm_pde(adev, level,
> -					      &value, &flags);
> -		} else if (vm->is_npa) {
> -			flags = adev->gmc.noretry_flags;
> -		} else {
> -			/* Workaround for fault priority problem on GMC9 */
> -			flags = AMDGPU_PTE_EXECUTABLE | adev->gmc.init_pte_flags;
> -		}
> -	}
> -
> -	r = vm->update_funcs->update(&params, vmbo, addr, 0, entries,
> -				     value, flags);
> +	flags = amdgpu_vm_pt_clear_flags(adev, vm, level);
> +	r = vm->update_funcs->update(&params, vmbo, 0, 0, entries, 0, flags);
>   	if (r)
>   		goto exit;
>   
> @@ -712,15 +720,9 @@ static void amdgpu_vm_pte_update_flags(struct amdgpu_vm_update_params *params,
>   		flags |= AMDGPU_PDE_PTE_FLAG(params->adev);
>   		amdgpu_gmc_get_vm_pde(adev, level, &addr, &flags);
>   
> -	} else if (adev->asic_type >= CHIP_VEGA10 &&
> -		   !(flags & AMDGPU_PTE_VALID) &&
> +	} else if (!(flags & AMDGPU_PTE_VALID) &&
>   		   !(flags & AMDGPU_PTE_PRT_FLAG(params->adev))) {
> -
> -		/* Workaround for fault priority problem on GMC9 and GFX12,
> -		 * EXECUTABLE for GMC9 fault priority and init_pte_flags
> -		 * (e.g. AMDGPU_PTE_IS_PTE on GFX12)
> -		 */
> -		flags |= AMDGPU_PTE_EXECUTABLE | adev->gmc.init_pte_flags;
> +		flags |= amdgpu_vm_pt_clear_flags(adev, params->vm, level);
>   	}
>   
>   	/*

Tested-by: Honglei Huang <honghuan@amd.com>

